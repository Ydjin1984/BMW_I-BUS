package i.b.j;

import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: JsonHelp.java */
/* JADX INFO: loaded from: classes.dex */
public class i {
    public static String a(Map<String, Object> map, String str) {
        return (String) map.get(str);
    }

    public static List<String> b(Map<String, Object> map, String str) {
        return (List) map.get(str);
    }
}
