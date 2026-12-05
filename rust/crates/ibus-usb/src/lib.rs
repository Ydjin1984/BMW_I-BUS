//! USB-OTG доступ к адаптеру Resler V7 на Android — через JNI к `android.hardware.usb`.
//!
//! Оригинальное приложение ходит на адаптер библиотекой usb-serial-for-android.
//! Здесь тот же путь, но без Java-кода в APK: `UsbManager`, `UsbDeviceConnection`
//! и `UsbEndpoint` вызываются прямо через JNI, а последовательность
//! инициализации CH340 взята из декомпилированного драйвера
//! (`work/src2/com/e39/ak/e39ibus/app/d3/b/c.java:137-169` и `:367-391`) —
//! см. `docs/resler-interface.md`, раздел 1.4.
//!
//! На не-Android платформах модуль превращается в заглушку, чтобы весь
//! workspace собирался без NDK.
//!
//! ## Что именно делается при открытии
//!
//! | Шаг | Запрос | Значение |
//! |---|---|---|
//! | 1 | `0x40 0xA1` | `wValue=0xC29C`, `wIndex=0xB2B9` (инициализация) |
//! | 2 | `0xC0 0x95` | `wValue=0x0706`, читать 2 байта (статус) |
//! | 3 | `0x40 0x9A` | `0x2727 = 0` (handshake off) |
//! | 4 | `0x40 0x9A` | `0x1312 = 45698`, `0x0F2C = 8` (делитель 9600) |
//! | 5 | `0x40 0x9A` | `0x2518 = 195` (LCR: 8N1) |
//! | 6 | `0x40 0x9A` | `0x1312 = 25731`, `0x0F2C = 7` (9600 из `u(9600)`) |
//! | 7 | `0x40 0x9A` | `0x2518 = 219` (LCR: 8E1 — чётность включена) |
//! | 8 | `0x40 0xA4` | `wValue = 0xFFFF` (DTR=0, RTS=0) |
//! | 9 | `0x40 0x9A` | `0x2727 = 257` при RTS/CTS, иначе `0` |
//!
//! Дальше обмен идёт bulk-эндпоинтами интерфейса 0: IN — `getDirection()==128`,
//! OUT — `getDirection()==0`, тип `2` (bulk).

use std::io;

/// Порт USB-OTG: байты в адаптер и обратно.
pub trait Port: Send {
    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize>;
    fn write(&mut self, buf: &[u8]) -> io::Result<usize>;
    fn flush(&mut self) -> io::Result<()>;
}

/// Найденное устройство.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct DeviceInfo {
    pub name: String,
    pub vid: u16,
    pub pid: u16,
}

impl DeviceInfo {
    /// Строка для списка портов в интерфейсе.
    pub fn label(&self) -> String {
        format!("USB-OTG: {} ({:04X}:{:04X})", self.name, self.vid, self.pid)
    }
}

/// Resler V7: QinHeng CH340.
pub const V7_VID: u16 = 0x1A86;
pub const V7_PID: u16 = 0x7523;

/// Признак «это модуль V7».
pub fn is_v7(vid: u16, pid: u16) -> bool {
    vid == V7_VID && pid == V7_PID
}

/// Поддерживается ли полноценная работа с адаптером на этой платформе.
pub const SUPPORTED: bool = cfg!(target_os = "android");

/// Список устройств, к которым можно подключиться.
pub fn devices() -> Vec<DeviceInfo> {
    #[cfg(target_os = "android")]
    {
        imp::devices().unwrap_or_default()
    }
    #[cfg(not(target_os = "android"))]
    {
        Vec::new()
    }
}

/// Открыть адаптер (первое подходящее устройство) и настроить линию.
///
/// `perm_timeout_ms` — сколько ждать ответа на запрос разрешения USB.
pub fn open(perm_timeout_ms: i32) -> Result<Box<dyn Port>, String> {
    #[cfg(target_os = "android")]
    {
        imp::open(perm_timeout_ms).map(|p| Box::new(p) as Box<dyn Port>)
    }
    #[cfg(not(target_os = "android"))]
    {
        let _ = perm_timeout_ms;
        Err("USB-OTG есть только в Android-сборке".to_string())
    }
}

#[cfg(target_os = "android")]
mod imp {
    use super::{DeviceInfo, Port};
    use jni::objects::{GlobalRef, JObject, JValue};
    use jni::{JNIEnv, JavaVM};
    use std::io;
    use std::thread::sleep;
    use std::time::{Duration, Instant};

    /// Сколько байт читаем за один bulk-запрос.
    const BULK_MAX: usize = 512;

    /// Поддерживаемые адаптеры: VID/PID из `UsbService.java:775`, `d3/b/i.java`.
    const KNOWN: &[(u16, u16)] = &[
        (0x1A86, 0x7523), // CH340 — Resler V7
        (0x1A86, 0x5523), // CH341
        (0x10C4, 0xEA60), // CP2102
        (0x0403, 0x6001), // FT232R
    ];

    fn e<E: std::fmt::Display>(err: E) -> String {
        err.to_string()
    }

    fn vm() -> Result<JavaVM, String> {
        let ctx = ndk_context::android_context();
        let ptr = ctx.vm().cast::<jni::sys::JavaVM>();
        unsafe { JavaVM::from_raw(ptr) }.map_err(e)
    }

    /// Локальная ссылка на Activity (система хранит её как глобальную).
    fn activity<'a>(env: &mut JNIEnv<'a>) -> Result<JObject<'a>, String> {
        let ctx = ndk_context::android_context();
        let raw = ctx.context() as jni::sys::jobject;
        let obj = unsafe { JObject::from_raw(raw) };
        env.new_local_ref(&obj).map_err(e)
    }

    fn usb_manager<'a>(env: &mut JNIEnv<'a>) -> Result<JObject<'a>, String> {
        let ctx = activity(env)?;
        let name = env.new_string("usb").map_err(e)?;
        env.call_method(
            &ctx,
            "getSystemService",
            "(Ljava/lang/String;)Ljava/lang/Object;",
            &[JValue::Object(&name)],
        )
        .map_err(e)?
        .l()
        .map_err(e)
    }

    fn int_of(env: &mut JNIEnv, obj: &JObject, method: &str) -> Result<i32, String> {
        env.call_method(obj, method, "()I", &[])
            .map_err(e)?
            .i()
            .map_err(e)
    }

    /// Перебрать `UsbManager.getDeviceList()`.
    fn all_devices<'a>(env: &mut JNIEnv<'a>) -> Result<Vec<JObject<'a>>, String> {
        let mgr = usb_manager(env)?;
        let map = env
            .call_method(&mgr, "getDeviceList", "()Ljava/util/HashMap;", &[])
            .map_err(e)?
            .l()
            .map_err(e)?;
        let values = env
            .call_method(&map, "values", "()Ljava/util/Collection;", &[])
            .map_err(e)?
            .l()
            .map_err(e)?;
        let arr = env
            .call_method(&values, "toArray", "()[Ljava/lang/Object;", &[])
            .map_err(e)?
            .l()
            .map_err(e)?;
        let arr = unsafe { jni::objects::JObjectArray::from_raw(arr.into_raw()) };
        let len = env.get_array_length(&arr).map_err(e)?;
        let mut out = Vec::new();
        for i in 0..len {
            let item = env.get_object_array_element(&arr, i).map_err(e)?;
            out.push(item);
        }
        Ok(out)
    }

    /// Собрать список поддерживаемых устройств.
    pub fn devices() -> Result<Vec<DeviceInfo>, String> {
        let vm = vm()?;
        let mut env = vm.attach_current_thread().map_err(e)?;
        let list = all_devices(&mut env)?;
        let mut out = Vec::new();
        for dev in list {
            let vid = int_of(&mut env, &dev, "getVendorId")? as u16;
            let pid = int_of(&mut env, &dev, "getProductId")? as u16;
            if !KNOWN.contains(&(vid, pid)) {
                continue;
            }
            let name = env
                .call_method(&dev, "getProductName", "()Ljava/lang/String;", &[])
                .ok()
                .and_then(|v| v.l().ok())
                .and_then(|s| {
                    if s.is_null() {
                        None
                    } else {
                        env.get_string(&s.into()).ok().map(|x| x.to_string_lossy().into_owned())
                    }
                })
                .unwrap_or_else(|| "USB Serial".to_string());
            out.push(DeviceInfo { name, vid, pid });
        }
        Ok(out)
    }

    /// Попросить разрешение и дождаться его.
    fn ensure_permission<'a>(
        env: &mut JNIEnv<'a>,
        mgr: &JObject<'a>,
        dev: &JObject<'a>,
        timeout_ms: i32,
    ) -> Result<(), String> {
        let has = env
            .call_method(
                mgr,
                "hasPermission",
                "(Landroid/hardware/usb/UsbDevice;)Z",
                &[JValue::Object(dev)],
            )
            .map_err(e)?
            .z()
            .map_err(e)?;
        if has {
            return Ok(());
        }

        // PendingIntent нужен только чтобы система доставила результат;
        // сам факт разрешения проверяем опросом hasPermission.
        let action = env.new_string("com.ibus.re.USB_PERMISSION").map_err(e)?;
        let intent = env
            .new_object(
                "android/content/Intent",
                "(Ljava/lang/String;)V",
                &[JValue::Object(&action)],
            )
            .map_err(e)?;
        let ctx = activity(env)?;
        let pending = env
            .call_static_method(
                "android/app/PendingIntent",
                "getBroadcast",
                "(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;",
                &[
                    JValue::Object(&ctx),
                    JValue::Int(0),
                    JValue::Object(&intent),
                    JValue::Int(0x0200_0000), // FLAG_MUTABLE (Android 12+)
                ],
            )
            .map_err(e)?
            .l()
            .map_err(e)?;
        env.call_method(
            mgr,
            "requestPermission",
            "(Landroid/hardware/usb/UsbDevice;Landroid/app/PendingIntent;)V",
            &[JValue::Object(dev), JValue::Object(&pending)],
        )
        .map_err(e)?;

        let deadline = Instant::now() + Duration::from_millis(timeout_ms.max(1000) as u64);
        while Instant::now() < deadline {
            sleep(Duration::from_millis(120));
            let has = env
                .call_method(
                    mgr,
                    "hasPermission",
                    "(Landroid/hardware/usb/UsbDevice;)Z",
                    &[JValue::Object(dev)],
                )
                .map_err(e)?
                .z()
                .map_err(e)?;
            if has {
                return Ok(());
            }
        }
        Err("разрешение на USB-устройство не выдано".to_string())
    }

    /// Открытый адаптер.
    pub struct AndroidPort {
        conn: GlobalRef,
        iface: GlobalRef,
        ep_in: GlobalRef,
        ep_out: GlobalRef,
        pub vid: u16,
        pub pid: u16,
    }

    impl AndroidPort {
        /// Выполнить JNI-операцию, пока жив `JavaVM` (иначе `JNIEnv` не отдать).
        fn with_env<T>(f: impl FnOnce(&mut JNIEnv) -> io::Result<T>) -> io::Result<T> {
            let vm = vm().map_err(io_err)?;
            // attach_current_thread_permanently: поток шины живёт долго,
            // повторные attach/detach на каждый байт не нужны.
            let mut env = vm.attach_current_thread_permanently().map_err(io_err)?;
            f(&mut env)
        }

        /// `controlTransfer(requestType, request, value, index, buffer, len, timeout)`.
        fn control(
            env: &mut JNIEnv,
            conn: &JObject,
            request_type: i32,
            request: i32,
            value: i32,
            index: i32,
            data: &[u8],
        ) -> Result<i32, String> {
            let buf = env.byte_array_from_slice(data).map_err(e)?;
            env.call_method(
                conn,
                "controlTransfer",
                "(IIII[BII)I",
                &[
                    JValue::Int(request_type),
                    JValue::Int(request),
                    JValue::Int(value),
                    JValue::Int(index),
                    JValue::Object(&JObject::from(buf)),
                    JValue::Int(data.len() as i32),
                    JValue::Int(1000),
                ],
            )
            .map_err(e)?
            .i()
            .map_err(e)
        }

        /// Читать регистр `0x95` (2 байта) — как `O()` в драйвере CH34x.
        fn read_status(env: &mut JNIEnv, conn: &JObject) -> Result<i32, String> {
            let buf = env.new_byte_array(2).map_err(e)?;
            env.call_method(
                conn,
                "controlTransfer",
                "(IIII[BII)I",
                &[
                    JValue::Int(0xC0),
                    JValue::Int(0x95),
                    JValue::Int(0x0706),
                    JValue::Int(0),
                    JValue::Object(&JObject::from(buf)),
                    JValue::Int(2),
                    JValue::Int(1000),
                ],
            )
            .map_err(e)?
            .i()
            .map_err(e)
        }

        fn bulk_in(&mut self, buf: &mut [u8], _timeout_ms: i32) -> io::Result<usize> {
            let n = buf.len().min(BULK_MAX) as i32;
            let conn = self.conn.clone();
            let ep = self.ep_in.clone();
            let (got, mut tmp) = Self::with_env(move |env| {
                let arr = env.new_byte_array(n).map_err(io_err)?;
                let got = env
                    .call_method(
                        conn.as_obj(),
                        "bulkTransfer",
                        "(Landroid/hardware/usb/UsbEndpoint;[BII)I",
                        &[
                            JValue::Object(ep.as_obj()),
                            JValue::Object(&arr),
                            JValue::Int(0),
                            JValue::Int(n),
                        ],
                    )
                    .map_err(io_err)?
                    .i()
                    .map_err(io_err)?;
                if got <= 0 {
                    return Ok((0i32, Vec::new()));
                }
                let mut tmp = vec![0i8; got as usize];
                env.get_byte_array_region(&arr, 0, &mut tmp)
                    .map_err(io_err)?;
                Ok((got, tmp))
            })?;
            if got <= 0 {
                return Ok(0);
            }
            for (i, b) in tmp.iter_mut().enumerate().take(buf.len()) {
                buf[i] = *b as u8;
            }
            Ok(got as usize)
        }

        fn bulk_out(&mut self, buf: &[u8], _timeout_ms: i32) -> io::Result<usize> {
            let n = buf.len().min(BULK_MAX);
            let data = buf[..n].to_vec();
            let conn = self.conn.clone();
            let ep = self.ep_out.clone();
            let sent = Self::with_env(move |env| {
                let arr = env.byte_array_from_slice(&data).map_err(io_err)?;
                env.call_method(
                    conn.as_obj(),
                    "bulkTransfer",
                    "(Landroid/hardware/usb/UsbEndpoint;[BII)I",
                    &[
                        JValue::Object(ep.as_obj()),
                        JValue::Object(&arr),
                        JValue::Int(0),
                        JValue::Int(n as i32),
                    ],
                )
                .map_err(io_err)?
                .i()
                .map_err(io_err)
            })?;
            Ok(sent.max(0) as usize)
        }
    }

    fn io_err<E: std::fmt::Display>(err: E) -> io::Error {
        io::Error::new(io::ErrorKind::Other, err.to_string())
    }

    impl Port for AndroidPort {
        fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> {
            self.bulk_in(buf, 100)
        }

        fn write(&mut self, buf: &[u8]) -> io::Result<usize> {
            self.bulk_out(buf, 1000)
        }

        fn flush(&mut self) -> io::Result<()> {
            Ok(())
        }
    }

    impl Drop for AndroidPort {
        fn drop(&mut self) {
            if let Ok(vm) = vm() {
                if let Ok(mut env) = vm.attach_current_thread_permanently() {
                    let env: &mut JNIEnv = &mut env;
                    let _ = env.call_method(
                        self.conn.as_obj(),
                        "releaseInterface",
                        "(Landroid/hardware/usb/UsbInterface;)Z",
                        &[JValue::Object(self.iface.as_obj())],
                    );
                    let conn = self.conn.clone();
                    let _ = env.call_method(conn.as_obj(), "close", "()V", &[]);
                }
            }
        }
    }

    /// Открыть первое подходящее устройство и настроить линию 9600 8E1.
    pub fn open(perm_timeout_ms: i32) -> Result<AndroidPort, String> {
        let vm = vm()?;
        let mut env = vm.attach_current_thread_permanently().map_err(e)?;
        let env: &mut JNIEnv = &mut env;

        let mgr = usb_manager(env)?;
        let mut chosen: Option<(JObject, u16, u16)> = None;
        for dev in all_devices(env)? {
            let vid = int_of(env, &dev, "getVendorId")? as u16;
            let pid = int_of(env, &dev, "getProductId")? as u16;
            if KNOWN.contains(&(vid, pid)) {
                chosen = Some((dev, vid, pid));
                break;
            }
        }
        let (dev, vid, pid) = chosen.ok_or_else(|| {
            "адаптер не найден: подключите Resler V7 (1A86:7523) по USB-OTG".to_string()
        })?;

        ensure_permission(env, &mgr, &dev, perm_timeout_ms)?;

        let conn = env
            .call_method(
                &mgr,
                "openDevice",
                "(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;",
                &[JValue::Object(&dev)],
            )
            .map_err(e)?
            .l()
            .map_err(e)?;
        if conn.is_null() {
            return Err("openDevice вернул null (устройство занято?)".to_string());
        }

        let iface = env
            .call_method(&dev, "getInterface", "(I)Landroid/hardware/usb/UsbInterface;", &[JValue::Int(0)])
            .map_err(e)?
            .l()
            .map_err(e)?;
        let claimed = env
            .call_method(
                &conn,
                "claimInterface",
                "(Landroid/hardware/usb/UsbInterface;Z)Z",
                &[JValue::Object(&iface), JValue::Bool(1)],
            )
            .map_err(e)?
            .z()
            .map_err(e)?;
        if !claimed {
            return Err("не удалось захватить интерфейс USB-устройства".to_string());
        }

        let count = int_of(env, &iface, "getEndpointCount")?;
        let mut ep_in = None;
        let mut ep_out = None;
        for i in 0..count {
            let ep = env
                .call_method(
                    &iface,
                    "getEndpoint",
                    "(I)Landroid/hardware/usb/UsbEndpoint;",
                    &[JValue::Int(i)],
                )
                .map_err(e)?
                .l()
                .map_err(e)?;
            let ty = int_of(env, &ep, "getType")?;
            let dir = int_of(env, &ep, "getDirection")?;
            if ty == 2 && dir == 128 && ep_in.is_none() {
                ep_in = Some(ep);
            } else if ty == 2 && dir == 0 && ep_out.is_none() {
                ep_out = Some(ep);
            }
        }
        let (Some(ep_in), Some(ep_out)) = (ep_in, ep_out) else {
            return Err("у интерфейса нет bulk-эндпоинтов IN/OUT".to_string());
        };

        // Инициализация CH34x — точная копия `d3/b/c.java:137-169`.
        if vid == 0x1A86 {
            let step = |name: &str, ok: i32| -> Result<(), String> {
                if ok < 0 {
                    Err(format!("CH340: шаг инициализации «{name}» не удался"))
                } else {
                    Ok(())
                }
            };
            step("init #1", AndroidPort::control(env, &conn, 0x40, 0xA1, 0xC29C, 0xB2B9, &[])?)?;
            step("init #4", AndroidPort::read_status(env, &conn)?)?;
            step("init #5", AndroidPort::control(env, &conn, 0x40, 0x9A, 0x2727, 0, &[])?)?;
            step("init #6", AndroidPort::control(env, &conn, 0x40, 0x9A, 0x1312, 45698, &[])?)?;
            step("init #7", AndroidPort::control(env, &conn, 0x40, 0x9A, 0x0F2C, 8, &[])?)?;
            step("init #8", AndroidPort::control(env, &conn, 0x40, 0x9A, 0x2518, 195, &[])?)?;
            step("init #9", AndroidPort::read_status(env, &conn)?)?;
            step("init #10", AndroidPort::control(env, &conn, 0x40, 0x9A, 0x2727, 0, &[])?)?;
            // `u(9600)` → S(25731, 7)
            step("baud", {
                AndroidPort::control(env, &conn, 0x40, 0x9A, 0x1312, 25731, &[])?;
                AndroidPort::control(env, &conn, 0x40, 0x9A, 0x0F2C, 7, &[])?;
                AndroidPort::read_status(env, &conn)?;
                AndroidPort::control(env, &conn, 0x40, 0x9A, 0x2727, 0, &[])?
            })?;
            // `y(2)` → U(219): LCR 0xDB = 8 бит, 1 стоп, чётность включена (EVEN)
            step("parity", {
                AndroidPort::control(env, &conn, 0x40, 0x9A, 0x2518, 219, &[])?;
                AndroidPort::read_status(env, &conn)?;
                AndroidPort::control(env, &conn, 0x40, 0x9A, 0x2727, 0, &[])?
            })?;
            // DTR/RTS = 0 (как `x.b(false)`), затем RTS/CTS.
            step("dtr", AndroidPort::control(env, &conn, 0x40, 0xA4, 0xFFFF, 0, &[])?)?;
            step("rts/cts", {
                AndroidPort::read_status(env, &conn)?;
                AndroidPort::control(env, &conn, 0x40, 0x9A, 0x2727, 257, &[])?
            })?;
        }

        let iface_ref = env.new_global_ref(&iface).map_err(e)?;
        let conn_ref = env.new_global_ref(&conn).map_err(e)?;
        let in_ref = env.new_global_ref(&ep_in).map_err(e)?;
        let out_ref = env.new_global_ref(&ep_out).map_err(e)?;
        Ok(AndroidPort {
            conn: conn_ref,
            iface: iface_ref,
            ep_in: in_ref,
            ep_out: out_ref,
            vid,
            pid,
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn v7_ids_match_documented_values() {
        assert_eq!(V7_VID, 6790);
        assert_eq!(V7_PID, 29987);
        assert!(is_v7(0x1A86, 0x7523));
        assert!(!is_v7(0x10C4, 0xEA60));
    }

    #[test]
    fn label_contains_ids() {
        let d = DeviceInfo {
            name: "USB Serial".into(),
            vid: 0x1A86,
            pid: 0x7523,
        };
        assert!(d.label().contains("1A86:7523"));
        assert!(d.label().contains("USB-OTG"));
    }

    #[test]
    fn desktop_reports_no_otg() {
        if cfg!(not(target_os = "android")) {
            assert!(devices().is_empty());
            assert!(open(100).is_err());
        }
    }
}
