package e.p;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.NoSuchElementException;
import java.util.RandomAccess;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: _Collections.kt */
/* JADX INFO: loaded from: classes.dex */
public class r extends q {
    public static <T> T m(List<? extends T> list, int i2) {
        e.t.d.i.f(list, "<this>");
        if (i2 < 0 || i2 > j.e(list)) {
            return null;
        }
        return list.get(i2);
    }

    public static final <T, A extends Appendable> A n(Iterable<? extends T> iterable, A a2, CharSequence charSequence, CharSequence charSequence2, CharSequence charSequence3, int i2, CharSequence charSequence4, e.t.c.l<? super T, ? extends CharSequence> lVar) throws IOException {
        e.t.d.i.f(iterable, "<this>");
        e.t.d.i.f(a2, "buffer");
        e.t.d.i.f(charSequence, "separator");
        e.t.d.i.f(charSequence2, "prefix");
        e.t.d.i.f(charSequence3, "postfix");
        e.t.d.i.f(charSequence4, "truncated");
        a2.append(charSequence2);
        int i3 = 0;
        for (T t : iterable) {
            i3++;
            if (i3 > 1) {
                a2.append(charSequence);
            }
            if (i2 >= 0 && i3 > i2) {
                break;
            }
            e.y.g.a(a2, t, lVar);
        }
        if (i2 >= 0 && i3 > i2) {
            a2.append(charSequence4);
        }
        a2.append(charSequence3);
        return a2;
    }

    public static final <T> String o(Iterable<? extends T> iterable, CharSequence charSequence, CharSequence charSequence2, CharSequence charSequence3, int i2, CharSequence charSequence4, e.t.c.l<? super T, ? extends CharSequence> lVar) {
        e.t.d.i.f(iterable, "<this>");
        e.t.d.i.f(charSequence, "separator");
        e.t.d.i.f(charSequence2, "prefix");
        e.t.d.i.f(charSequence3, "postfix");
        e.t.d.i.f(charSequence4, "truncated");
        String string = ((StringBuilder) n(iterable, new StringBuilder(), charSequence, charSequence2, charSequence3, i2, charSequence4, lVar)).toString();
        e.t.d.i.e(string, "joinTo(StringBuilder(), …ed, transform).toString()");
        return string;
    }

    public static /* synthetic */ String p(Iterable iterable, CharSequence charSequence, CharSequence charSequence2, CharSequence charSequence3, int i2, CharSequence charSequence4, e.t.c.l lVar, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            charSequence = ", ";
        }
        CharSequence charSequence5 = (i3 & 2) != 0 ? "" : charSequence2;
        CharSequence charSequence6 = (i3 & 4) == 0 ? charSequence3 : "";
        int i4 = (i3 & 8) != 0 ? -1 : i2;
        if ((i3 & 16) != 0) {
            charSequence4 = "...";
        }
        CharSequence charSequence7 = charSequence4;
        if ((i3 & 32) != 0) {
            lVar = null;
        }
        return o(iterable, charSequence, charSequence5, charSequence6, i4, charSequence7, lVar);
    }

    public static final <T> T q(List<? extends T> list) {
        e.t.d.i.f(list, "<this>");
        if (list.isEmpty()) {
            throw new NoSuchElementException("List is empty.");
        }
        return list.get(j.e(list));
    }

    public static <T> List<T> r(Collection<? extends T> collection, Iterable<? extends T> iterable) {
        e.t.d.i.f(collection, "<this>");
        e.t.d.i.f(iterable, "elements");
        if (!(iterable instanceof Collection)) {
            ArrayList arrayList = new ArrayList(collection);
            o.k(arrayList, iterable);
            return arrayList;
        }
        Collection collection2 = (Collection) iterable;
        ArrayList arrayList2 = new ArrayList(collection.size() + collection2.size());
        arrayList2.addAll(collection);
        arrayList2.addAll(collection2);
        return arrayList2;
    }

    public static <T> T s(Iterable<? extends T> iterable) {
        e.t.d.i.f(iterable, "<this>");
        if (iterable instanceof List) {
            return (T) t((List) iterable);
        }
        Iterator<? extends T> it = iterable.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException("Collection is empty.");
        }
        T next = it.next();
        if (it.hasNext()) {
            throw new IllegalArgumentException("Collection has more than one element.");
        }
        return next;
    }

    public static final <T> T t(List<? extends T> list) {
        e.t.d.i.f(list, "<this>");
        int size = list.size();
        if (size == 0) {
            throw new NoSuchElementException("List is empty.");
        }
        if (size == 1) {
            return list.get(0);
        }
        throw new IllegalArgumentException("List has more than one element.");
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static <T> List<T> u(Iterable<? extends T> iterable, Comparator<? super T> comparator) {
        e.t.d.i.f(iterable, "<this>");
        e.t.d.i.f(comparator, "comparator");
        if (!(iterable instanceof Collection)) {
            List<T> listY = y(iterable);
            n.j(listY, comparator);
            return listY;
        }
        Collection collection = (Collection) iterable;
        if (collection.size() <= 1) {
            return x(iterable);
        }
        Object[] array = collection.toArray(new Object[0]);
        e.t.d.i.d(array, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>");
        e.t.d.i.d(array, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.CollectionsKt___CollectionsKt.sortedWith>");
        e.b(array, comparator);
        return e.a(array);
    }

    public static <T> List<T> v(List<? extends T> list, int i2) {
        e.t.d.i.f(list, "<this>");
        if (!(i2 >= 0)) {
            throw new IllegalArgumentException(("Requested element count " + i2 + " is less than zero.").toString());
        }
        if (i2 == 0) {
            return j.d();
        }
        int size = list.size();
        if (i2 >= size) {
            return x(list);
        }
        if (i2 == 1) {
            return i.b(q(list));
        }
        ArrayList arrayList = new ArrayList(i2);
        if (list instanceof RandomAccess) {
            for (int i3 = size - i2; i3 < size; i3++) {
                arrayList.add(list.get(i3));
            }
        } else {
            ListIterator<? extends T> listIterator = list.listIterator(size - i2);
            while (listIterator.hasNext()) {
                arrayList.add(listIterator.next());
            }
        }
        return arrayList;
    }

    public static final <T, C extends Collection<? super T>> C w(Iterable<? extends T> iterable, C c2) {
        e.t.d.i.f(iterable, "<this>");
        e.t.d.i.f(c2, "destination");
        Iterator<? extends T> it = iterable.iterator();
        while (it.hasNext()) {
            c2.add(it.next());
        }
        return c2;
    }

    public static <T> List<T> x(Iterable<? extends T> iterable) {
        e.t.d.i.f(iterable, "<this>");
        if (!(iterable instanceof Collection)) {
            return j.g(y(iterable));
        }
        Collection collection = (Collection) iterable;
        int size = collection.size();
        if (size == 0) {
            return j.d();
        }
        if (size != 1) {
            return z(collection);
        }
        return i.b(iterable instanceof List ? ((List) iterable).get(0) : iterable.iterator().next());
    }

    public static final <T> List<T> y(Iterable<? extends T> iterable) {
        e.t.d.i.f(iterable, "<this>");
        return iterable instanceof Collection ? z((Collection) iterable) : (List) w(iterable, new ArrayList());
    }

    public static <T> List<T> z(Collection<? extends T> collection) {
        e.t.d.i.f(collection, "<this>");
        return new ArrayList(collection);
    }
}
