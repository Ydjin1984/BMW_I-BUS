package androidx.core.content.d;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Xml;
import java.io.IOException;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: ComplexColorCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Shader f1170a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final ColorStateList f1171b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f1172c;

    private f(Shader shader, ColorStateList colorStateList, int i2) {
        this.f1170a = shader;
        this.f1171b = colorStateList;
        this.f1172c = i2;
    }

    private static f a(Resources resources, int i2, Resources.Theme theme) throws XmlPullParserException, IOException {
        int next;
        XmlResourceParser xml = resources.getXml(i2);
        AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
        do {
            next = xml.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next != 2) {
            throw new XmlPullParserException("No start tag found");
        }
        String name = xml.getName();
        name.hashCode();
        if (name.equals("gradient")) {
            return d(h.b(resources, xml, attributeSetAsAttributeSet, theme));
        }
        if (name.equals("selector")) {
            return c(e.b(resources, xml, attributeSetAsAttributeSet, theme));
        }
        throw new XmlPullParserException(xml.getPositionDescription() + ": unsupported complex color tag " + name);
    }

    static f b(int i2) {
        return new f(null, null, i2);
    }

    static f c(ColorStateList colorStateList) {
        return new f(null, colorStateList, colorStateList.getDefaultColor());
    }

    static f d(Shader shader) {
        return new f(shader, null, 0);
    }

    public static f g(Resources resources, int i2, Resources.Theme theme) {
        try {
            return a(resources, i2, theme);
        } catch (Exception e2) {
            Log.e("ComplexColorCompat", "Failed to inflate ComplexColor.", e2);
            return null;
        }
    }

    public int e() {
        return this.f1172c;
    }

    public Shader f() {
        return this.f1170a;
    }

    public boolean h() {
        return this.f1170a != null;
    }

    public boolean i() {
        ColorStateList colorStateList;
        return this.f1170a == null && (colorStateList = this.f1171b) != null && colorStateList.isStateful();
    }

    public boolean j(int[] iArr) {
        if (i()) {
            ColorStateList colorStateList = this.f1171b;
            int colorForState = colorStateList.getColorForState(iArr, colorStateList.getDefaultColor());
            if (colorForState != this.f1172c) {
                this.f1172c = colorForState;
                return true;
            }
        }
        return false;
    }

    public void k(int i2) {
        this.f1172c = i2;
    }

    public boolean l() {
        return h() || this.f1172c != 0;
    }
}
