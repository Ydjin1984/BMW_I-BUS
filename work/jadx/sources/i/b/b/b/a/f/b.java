package i.b.b.b.a.f;

import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: JSONParser.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private LinkedList f7566a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private d f7567b = new d(null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private e f7568c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f7569d = 0;

    private List a(a aVar) {
        if (aVar == null) {
            return new i.b.b.b.a.a();
        }
        List listA = aVar.a();
        return listA == null ? new i.b.b.b.a.a() : listA;
    }

    private Map b(a aVar) {
        if (aVar == null) {
            return new i.b.b.b.a.c();
        }
        Map mapB = aVar.b();
        return mapB == null ? new i.b.b.b.a.c() : mapB;
    }

    private void d() throws c, IOException {
        e eVarD = this.f7567b.d();
        this.f7568c = eVarD;
        if (eVarD == null) {
            this.f7568c = new e(-1, null);
        }
    }

    private int g(LinkedList linkedList) {
        if (linkedList.size() == 0) {
            return -1;
        }
        return ((Integer) linkedList.getFirst()).intValue();
    }

    public int c() {
        return this.f7567b.a();
    }

    public Object e(Reader reader, a aVar) throws c, IOException {
        i(reader);
        LinkedList linkedList = new LinkedList();
        LinkedList linkedList2 = new LinkedList();
        do {
            try {
                d();
                int i2 = this.f7569d;
                if (i2 == -1) {
                    throw new c(c(), 1, this.f7568c);
                }
                if (i2 == 0) {
                    int i3 = this.f7568c.f7582a;
                    if (i3 == 0) {
                        this.f7569d = 1;
                        linkedList.addFirst(new Integer(this.f7569d));
                        linkedList2.addFirst(this.f7568c.f7583b);
                    } else if (i3 == 1) {
                        this.f7569d = 2;
                        linkedList.addFirst(new Integer(this.f7569d));
                        linkedList2.addFirst(b(aVar));
                    } else if (i3 != 3) {
                        this.f7569d = -1;
                    } else {
                        this.f7569d = 3;
                        linkedList.addFirst(new Integer(this.f7569d));
                        linkedList2.addFirst(a(aVar));
                    }
                } else {
                    if (i2 == 1) {
                        if (this.f7568c.f7582a == -1) {
                            return linkedList2.removeFirst();
                        }
                        throw new c(c(), 1, this.f7568c);
                    }
                    if (i2 == 2) {
                        e eVar = this.f7568c;
                        int i4 = eVar.f7582a;
                        if (i4 == 0) {
                            Object obj = eVar.f7583b;
                            if (obj instanceof String) {
                                linkedList2.addFirst((String) obj);
                                this.f7569d = 4;
                                linkedList.addFirst(new Integer(this.f7569d));
                            } else {
                                this.f7569d = -1;
                            }
                        } else if (i4 != 2) {
                            if (i4 != 5) {
                                this.f7569d = -1;
                            }
                        } else if (linkedList2.size() > 1) {
                            linkedList.removeFirst();
                            linkedList2.removeFirst();
                            this.f7569d = g(linkedList);
                        } else {
                            this.f7569d = 1;
                        }
                    } else if (i2 == 3) {
                        int i5 = this.f7568c.f7582a;
                        if (i5 == 0) {
                            ((List) linkedList2.getFirst()).add(this.f7568c.f7583b);
                        } else if (i5 == 1) {
                            List list = (List) linkedList2.getFirst();
                            Map mapB = b(aVar);
                            list.add(mapB);
                            this.f7569d = 2;
                            linkedList.addFirst(new Integer(this.f7569d));
                            linkedList2.addFirst(mapB);
                        } else if (i5 == 3) {
                            List list2 = (List) linkedList2.getFirst();
                            List listA = a(aVar);
                            list2.add(listA);
                            this.f7569d = 3;
                            linkedList.addFirst(new Integer(this.f7569d));
                            linkedList2.addFirst(listA);
                        } else if (i5 != 4) {
                            if (i5 != 5) {
                                this.f7569d = -1;
                            }
                        } else if (linkedList2.size() > 1) {
                            linkedList.removeFirst();
                            linkedList2.removeFirst();
                            this.f7569d = g(linkedList);
                        } else {
                            this.f7569d = 1;
                        }
                    } else if (i2 == 4) {
                        int i6 = this.f7568c.f7582a;
                        if (i6 == 0) {
                            linkedList.removeFirst();
                            ((Map) linkedList2.getFirst()).put((String) linkedList2.removeFirst(), this.f7568c.f7583b);
                            this.f7569d = g(linkedList);
                        } else if (i6 == 1) {
                            linkedList.removeFirst();
                            String str = (String) linkedList2.removeFirst();
                            Map map = (Map) linkedList2.getFirst();
                            Map mapB2 = b(aVar);
                            map.put(str, mapB2);
                            this.f7569d = 2;
                            linkedList.addFirst(new Integer(this.f7569d));
                            linkedList2.addFirst(mapB2);
                        } else if (i6 == 3) {
                            linkedList.removeFirst();
                            String str2 = (String) linkedList2.removeFirst();
                            Map map2 = (Map) linkedList2.getFirst();
                            List listA2 = a(aVar);
                            map2.put(str2, listA2);
                            this.f7569d = 3;
                            linkedList.addFirst(new Integer(this.f7569d));
                            linkedList2.addFirst(listA2);
                        } else if (i6 != 6) {
                            this.f7569d = -1;
                        }
                    }
                }
                if (this.f7569d == -1) {
                    throw new c(c(), 1, this.f7568c);
                }
            } catch (IOException e2) {
                throw e2;
            }
        } while (this.f7568c.f7582a != -1);
        throw new c(c(), 1, this.f7568c);
    }

    public Object f(String str, a aVar) throws c {
        try {
            return e(new StringReader(str), aVar);
        } catch (IOException e2) {
            throw new c(-1, 2, e2);
        }
    }

    public void h() {
        this.f7568c = null;
        this.f7569d = 0;
        this.f7566a = null;
    }

    public void i(Reader reader) {
        this.f7567b.e(reader);
        h();
    }
}
