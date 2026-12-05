package org.acra.config;

import com.faendir.kotlin.autodsl.DslInspect;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.util.List;
import org.acra.ReportField;
import org.acra.data.StringFormat;
import org.acra.file.Directory;

/* JADX INFO: compiled from: CoreConfigurationDsl.kt */
/* JADX INFO: loaded from: classes.dex */
@DslInspect
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final /* synthetic */ e.w.f<Object>[] f7739a = {e.t.d.t.c(new e.t.d.l(g.class, "sharedPreferencesName", "getSharedPreferencesName()Ljava/lang/String;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "includeDropBoxSystemTags", "getIncludeDropBoxSystemTags()Ljava/lang/Boolean;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "additionalDropBoxTags", "getAdditionalDropBoxTags()Ljava/util/List;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "dropboxCollectionMinutes", "getDropboxCollectionMinutes()Ljava/lang/Integer;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "logcatArguments", "getLogcatArguments()Ljava/util/List;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "reportContent", "getReportContent()Ljava/util/List;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "deleteUnapprovedReportsOnApplicationStart", "getDeleteUnapprovedReportsOnApplicationStart()Ljava/lang/Boolean;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "alsoReportToAndroidFramework", "getAlsoReportToAndroidFramework()Ljava/lang/Boolean;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "additionalSharedPreferences", "getAdditionalSharedPreferences()Ljava/util/List;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "logcatFilterByPid", "getLogcatFilterByPid()Ljava/lang/Boolean;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "logcatReadNonBlocking", "getLogcatReadNonBlocking()Ljava/lang/Boolean;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "sendReportsInDevMode", "getSendReportsInDevMode()Ljava/lang/Boolean;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "excludeMatchingSharedPreferencesKeys", "getExcludeMatchingSharedPreferencesKeys()Ljava/util/List;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "excludeMatchingSettingsKeys", "getExcludeMatchingSettingsKeys()Ljava/util/List;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "buildConfigClass", "getBuildConfigClass()Ljava/lang/Class;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "applicationLogFile", "getApplicationLogFile()Ljava/lang/String;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "applicationLogFileLines", "getApplicationLogFileLines()Ljava/lang/Integer;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "applicationLogFileDir", "getApplicationLogFileDir()Lorg/acra/file/Directory;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "retryPolicyClass", "getRetryPolicyClass()Ljava/lang/Class;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "stopServicesOnCrash", "getStopServicesOnCrash()Ljava/lang/Boolean;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "attachmentUris", "getAttachmentUris()Ljava/util/List;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "attachmentUriProvider", "getAttachmentUriProvider()Ljava/lang/Class;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "reportSendSuccessToast", "getReportSendSuccessToast()Ljava/lang/String;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "reportSendFailureToast", "getReportSendFailureToast()Ljava/lang/String;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "reportFormat", "getReportFormat()Lorg/acra/data/StringFormat;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "parallel", "getParallel()Ljava/lang/Boolean;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "pluginLoader", "getPluginLoader()Lorg/acra/plugins/PluginLoader;", 0)), e.t.d.t.c(new e.t.d.l(g.class, "pluginConfigurations", "getPluginConfigurations()Ljava/util/List;", 0))};
    private final e.u.c A;
    private final e.u.c B;
    private final e.u.c C;
    private final e.u.c D;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7740b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final e.u.c f7741c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final e.u.c f7742d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final e.u.c f7743e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final e.u.c f7744f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final e.u.c f7745g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final e.u.c f7746h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final e.u.c f7747i;
    private final e.u.c j;
    private final e.u.c k;
    private final e.u.c l;
    private final e.u.c m;
    private final e.u.c n;
    private final e.u.c o;
    private final e.u.c p;
    private final e.u.c q;
    private final e.u.c r;
    private final e.u.c s;
    private final e.u.c t;
    private final e.u.c u;
    private final e.u.c v;
    private final e.u.c w;
    private final e.u.c x;
    private final e.u.c y;
    private final e.u.c z;

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class a extends e.u.b<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7748b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(Object obj, g gVar) {
            super(obj);
            this.f7748b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Boolean bool, Boolean bool2) {
            e.t.d.i.f(fVar, "property");
            this.f7748b.f7740b &= -513;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class a0 extends e.u.b<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7749b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a0(Object obj, g gVar) {
            super(obj);
            this.f7749b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Boolean bool, Boolean bool2) {
            e.t.d.i.f(fVar, "property");
            this.f7749b.f7740b &= -129;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class b extends e.u.b<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7750b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(Object obj, g gVar) {
            super(obj);
            this.f7750b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Boolean bool, Boolean bool2) {
            e.t.d.i.f(fVar, "property");
            this.f7750b.f7740b &= -1025;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class b0 extends e.u.b<List<? extends String>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7751b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b0(Object obj, g gVar) {
            super(obj);
            this.f7751b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, List<? extends String> list, List<? extends String> list2) {
            e.t.d.i.f(fVar, "property");
            this.f7751b.f7740b &= -257;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class c extends e.u.b<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7752b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public c(Object obj, g gVar) {
            super(obj);
            this.f7752b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Boolean bool, Boolean bool2) {
            e.t.d.i.f(fVar, "property");
            this.f7752b.f7740b &= -2049;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class d extends e.u.b<List<? extends String>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7753b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public d(Object obj, g gVar) {
            super(obj);
            this.f7753b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, List<? extends String> list, List<? extends String> list2) {
            e.t.d.i.f(fVar, "property");
            this.f7753b.f7740b &= -4097;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class e extends e.u.b<List<? extends String>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7754b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public e(Object obj, g gVar) {
            super(obj);
            this.f7754b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, List<? extends String> list, List<? extends String> list2) {
            e.t.d.i.f(fVar, "property");
            this.f7754b.f7740b &= -8193;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class f extends e.u.b<Class<?>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7755b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public f(Object obj, g gVar) {
            super(obj);
            this.f7755b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Class<?> cls, Class<?> cls2) {
            e.t.d.i.f(fVar, "property");
            this.f7755b.f7740b &= -16385;
        }
    }

    /* JADX INFO: renamed from: org.acra.config.g$g, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Delegates.kt */
    public static final class C0197g extends e.u.b<String> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7756b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C0197g(Object obj, g gVar) {
            super(obj);
            this.f7756b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, String str, String str2) {
            e.t.d.i.f(fVar, "property");
            this.f7756b.f7740b &= -32769;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class h extends e.u.b<Integer> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7757b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public h(Object obj, g gVar) {
            super(obj);
            this.f7757b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Integer num, Integer num2) {
            e.t.d.i.f(fVar, "property");
            this.f7757b.f7740b &= -65537;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class i extends e.u.b<Directory> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7758b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public i(Object obj, g gVar) {
            super(obj);
            this.f7758b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Directory directory, Directory directory2) {
            e.t.d.i.f(fVar, "property");
            this.f7758b.f7740b &= -131073;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class j extends e.u.b<Class<? extends org.acra.config.n>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7759b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public j(Object obj, g gVar) {
            super(obj);
            this.f7759b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Class<? extends org.acra.config.n> cls, Class<? extends org.acra.config.n> cls2) {
            e.t.d.i.f(fVar, "property");
            this.f7759b.f7740b &= -262145;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class k extends e.u.b<String> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7760b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public k(Object obj, g gVar) {
            super(obj);
            this.f7760b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, String str, String str2) {
            e.t.d.i.f(fVar, "property");
            this.f7760b.f7740b &= -2;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class l extends e.u.b<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7761b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public l(Object obj, g gVar) {
            super(obj);
            this.f7761b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Boolean bool, Boolean bool2) {
            e.t.d.i.f(fVar, "property");
            this.f7761b.f7740b &= -524289;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class m extends e.u.b<List<? extends String>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7762b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public m(Object obj, g gVar) {
            super(obj);
            this.f7762b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, List<? extends String> list, List<? extends String> list2) {
            e.t.d.i.f(fVar, "property");
            this.f7762b.f7740b &= -1048577;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class n extends e.u.b<Class<? extends org.acra.attachment.a>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7763b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public n(Object obj, g gVar) {
            super(obj);
            this.f7763b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Class<? extends org.acra.attachment.a> cls, Class<? extends org.acra.attachment.a> cls2) {
            e.t.d.i.f(fVar, "property");
            this.f7763b.f7740b &= -2097153;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class o extends e.u.b<String> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7764b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public o(Object obj, g gVar) {
            super(obj);
            this.f7764b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, String str, String str2) {
            e.t.d.i.f(fVar, "property");
            this.f7764b.f7740b &= -4194305;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class p extends e.u.b<String> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7765b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public p(Object obj, g gVar) {
            super(obj);
            this.f7765b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, String str, String str2) {
            e.t.d.i.f(fVar, "property");
            this.f7765b.f7740b &= -8388609;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class q extends e.u.b<StringFormat> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7766b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public q(Object obj, g gVar) {
            super(obj);
            this.f7766b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, StringFormat stringFormat, StringFormat stringFormat2) {
            e.t.d.i.f(fVar, "property");
            this.f7766b.f7740b &= -16777217;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class r extends e.u.b<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7767b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public r(Object obj, g gVar) {
            super(obj);
            this.f7767b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Boolean bool, Boolean bool2) {
            e.t.d.i.f(fVar, "property");
            this.f7767b.f7740b &= -33554433;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class s extends e.u.b<org.acra.plugins.c> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7768b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public s(Object obj, g gVar) {
            super(obj);
            this.f7768b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, org.acra.plugins.c cVar, org.acra.plugins.c cVar2) {
            e.t.d.i.f(fVar, "property");
            this.f7768b.f7740b &= -67108865;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class t extends e.u.b<List<? extends org.acra.config.c>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7769b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public t(Object obj, g gVar) {
            super(obj);
            this.f7769b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, List<? extends org.acra.config.c> list, List<? extends org.acra.config.c> list2) {
            e.t.d.i.f(fVar, "property");
            this.f7769b.f7740b &= -134217729;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class u extends e.u.b<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7770b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public u(Object obj, g gVar) {
            super(obj);
            this.f7770b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Boolean bool, Boolean bool2) {
            e.t.d.i.f(fVar, "property");
            this.f7770b.f7740b &= -3;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class v extends e.u.b<List<? extends String>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7771b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public v(Object obj, g gVar) {
            super(obj);
            this.f7771b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, List<? extends String> list, List<? extends String> list2) {
            e.t.d.i.f(fVar, "property");
            this.f7771b.f7740b &= -5;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class w extends e.u.b<Integer> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7772b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public w(Object obj, g gVar) {
            super(obj);
            this.f7772b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Integer num, Integer num2) {
            e.t.d.i.f(fVar, "property");
            this.f7772b.f7740b &= -9;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class x extends e.u.b<List<? extends String>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7773b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public x(Object obj, g gVar) {
            super(obj);
            this.f7773b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, List<? extends String> list, List<? extends String> list2) {
            e.t.d.i.f(fVar, "property");
            this.f7773b.f7740b &= -17;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class y extends e.u.b<List<? extends ReportField>> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7774b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public y(Object obj, g gVar) {
            super(obj);
            this.f7774b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, List<? extends ReportField> list, List<? extends ReportField> list2) {
            e.t.d.i.f(fVar, "property");
            this.f7774b.f7740b &= -33;
        }
    }

    /* JADX INFO: compiled from: Delegates.kt */
    public static final class z extends e.u.b<Boolean> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f7775b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public z(Object obj, g gVar) {
            super(obj);
            this.f7775b = gVar;
        }

        @Override // e.u.b
        protected void c(e.w.f<?> fVar, Boolean bool, Boolean bool2) {
            e.t.d.i.f(fVar, "property");
            this.f7775b.f7740b &= -65;
        }
    }

    public g() {
        e.u.a aVar = e.u.a.f7297a;
        this.f7741c = new k(null, this);
        this.f7742d = new u(null, this);
        this.f7743e = new v(null, this);
        this.f7744f = new w(null, this);
        this.f7745g = new x(null, this);
        this.f7746h = new y(null, this);
        this.f7747i = new z(null, this);
        this.j = new a0(null, this);
        this.k = new b0(null, this);
        this.l = new a(null, this);
        this.m = new b(null, this);
        this.n = new c(null, this);
        this.o = new d(null, this);
        this.p = new e(null, this);
        this.q = new f(null, this);
        this.r = new C0197g(null, this);
        this.s = new h(null, this);
        this.t = new i(null, this);
        this.u = new j(null, this);
        this.v = new l(null, this);
        this.w = new m(null, this);
        this.x = new n(null, this);
        this.y = new o(null, this);
        this.z = new p(null, this);
        this.A = new q(null, this);
        this.B = new r(null, this);
        this.C = new s(null, this);
        this.D = new t(null, this);
    }

    public final String A() {
        return (String) this.y.b(this, f7739a[22]);
    }

    public final Class<? extends org.acra.config.n> B() {
        return (Class) this.u.b(this, f7739a[18]);
    }

    public final Boolean C() {
        return (Boolean) this.n.b(this, f7739a[11]);
    }

    public final String D() {
        return (String) this.f7741c.b(this, f7739a[0]);
    }

    public final Boolean E() {
        return (Boolean) this.v.b(this, f7739a[19]);
    }

    public final void F(Class<?> cls) {
        this.q.a(this, f7739a[14], cls);
    }

    public final void G(List<? extends org.acra.config.c> list) {
        this.D.a(this, f7739a[27], list);
    }

    public final void H(StringFormat stringFormat) {
        this.A.a(this, f7739a[24], stringFormat);
    }

    public final g I(Class<?> cls) {
        F(cls);
        return this;
    }

    public final g J(org.acra.config.c... cVarArr) {
        e.t.d.i.f(cVarArr, "pluginConfigurations");
        G(e.p.f.i(cVarArr));
        return this;
    }

    public final g K(StringFormat stringFormat) {
        e.t.d.i.f(stringFormat, "reportFormat");
        H(stringFormat);
        return this;
    }

    public final org.acra.config.f c() throws IllegalAccessException, NoSuchMethodException, InstantiationException, InvocationTargetException {
        Class cls = Boolean.TYPE;
        Class cls2 = Integer.TYPE;
        Constructor constructor = org.acra.config.f.class.getConstructor(String.class, cls, List.class, cls2, List.class, List.class, cls, cls, List.class, cls, cls, cls, List.class, List.class, Class.class, String.class, cls2, Directory.class, Class.class, cls, List.class, Class.class, String.class, String.class, StringFormat.class, cls, org.acra.plugins.c.class, List.class, cls2, e.t.d.g.class);
        Object[] objArr = new Object[30];
        objArr[0] = D();
        Boolean boolQ = q();
        objArr[1] = Boolean.valueOf(boolQ != null ? boolQ.booleanValue() : false);
        objArr[2] = d();
        Integer numN = n();
        objArr[3] = Integer.valueOf(numN != null ? numN.intValue() : 0);
        objArr[4] = r();
        objArr[5] = x();
        Boolean boolM = m();
        objArr[6] = Boolean.valueOf(boolM != null ? boolM.booleanValue() : false);
        Boolean boolF = f();
        objArr[7] = Boolean.valueOf(boolF != null ? boolF.booleanValue() : false);
        objArr[8] = e();
        Boolean boolS = s();
        objArr[9] = Boolean.valueOf(boolS != null ? boolS.booleanValue() : false);
        Boolean boolT = t();
        objArr[10] = Boolean.valueOf(boolT != null ? boolT.booleanValue() : false);
        Boolean boolC = C();
        objArr[11] = Boolean.valueOf(boolC != null ? boolC.booleanValue() : false);
        objArr[12] = p();
        objArr[13] = o();
        objArr[14] = l();
        objArr[15] = g();
        Integer numI = i();
        objArr[16] = Integer.valueOf(numI != null ? numI.intValue() : 0);
        objArr[17] = h();
        objArr[18] = B();
        Boolean boolE = E();
        objArr[19] = Boolean.valueOf(boolE != null ? boolE.booleanValue() : false);
        objArr[20] = k();
        objArr[21] = j();
        objArr[22] = A();
        objArr[23] = z();
        objArr[24] = y();
        Boolean boolU = u();
        objArr[25] = Boolean.valueOf(boolU != null ? boolU.booleanValue() : false);
        objArr[26] = w();
        objArr[27] = v();
        objArr[28] = Integer.valueOf(this.f7740b);
        objArr[29] = null;
        Object objNewInstance = constructor.newInstance(objArr);
        e.t.d.i.e(objNewInstance, "CoreConfiguration::class…_defaultsBitField0, null)");
        return (org.acra.config.f) objNewInstance;
    }

    public final List<String> d() {
        return (List) this.f7743e.b(this, f7739a[2]);
    }

    public final List<String> e() {
        return (List) this.k.b(this, f7739a[8]);
    }

    public final Boolean f() {
        return (Boolean) this.j.b(this, f7739a[7]);
    }

    public final String g() {
        return (String) this.r.b(this, f7739a[15]);
    }

    public final Directory h() {
        return (Directory) this.t.b(this, f7739a[17]);
    }

    public final Integer i() {
        return (Integer) this.s.b(this, f7739a[16]);
    }

    public final Class<? extends org.acra.attachment.a> j() {
        return (Class) this.x.b(this, f7739a[21]);
    }

    public final List<String> k() {
        return (List) this.w.b(this, f7739a[20]);
    }

    public final Class<?> l() {
        return (Class) this.q.b(this, f7739a[14]);
    }

    public final Boolean m() {
        return (Boolean) this.f7747i.b(this, f7739a[6]);
    }

    public final Integer n() {
        return (Integer) this.f7744f.b(this, f7739a[3]);
    }

    public final List<String> o() {
        return (List) this.p.b(this, f7739a[13]);
    }

    public final List<String> p() {
        return (List) this.o.b(this, f7739a[12]);
    }

    public final Boolean q() {
        return (Boolean) this.f7742d.b(this, f7739a[1]);
    }

    public final List<String> r() {
        return (List) this.f7745g.b(this, f7739a[4]);
    }

    public final Boolean s() {
        return (Boolean) this.l.b(this, f7739a[9]);
    }

    public final Boolean t() {
        return (Boolean) this.m.b(this, f7739a[10]);
    }

    public final Boolean u() {
        return (Boolean) this.B.b(this, f7739a[25]);
    }

    public final List<org.acra.config.c> v() {
        return (List) this.D.b(this, f7739a[27]);
    }

    public final org.acra.plugins.c w() {
        return (org.acra.plugins.c) this.C.b(this, f7739a[26]);
    }

    public final List<ReportField> x() {
        return (List) this.f7746h.b(this, f7739a[5]);
    }

    public final StringFormat y() {
        return (StringFormat) this.A.b(this, f7739a[24]);
    }

    public final String z() {
        return (String) this.z.b(this, f7739a[23]);
    }
}
