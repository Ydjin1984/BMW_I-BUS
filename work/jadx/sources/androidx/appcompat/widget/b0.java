package androidx.appcompat.widget;

import android.view.textclassifier.TextClassificationManager;
import android.view.textclassifier.TextClassifier;
import android.widget.TextView;

/* JADX INFO: compiled from: AppCompatTextClassifierHelper.java */
/* JADX INFO: loaded from: classes.dex */
final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private TextView f586a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private TextClassifier f587b;

    b0(TextView textView) {
        this.f586a = (TextView) b.g.k.h.f(textView);
    }

    public TextClassifier a() {
        TextClassifier textClassifier = this.f587b;
        if (textClassifier != null) {
            return textClassifier;
        }
        TextClassificationManager textClassificationManager = (TextClassificationManager) this.f586a.getContext().getSystemService(TextClassificationManager.class);
        return textClassificationManager != null ? textClassificationManager.getTextClassifier() : TextClassifier.NO_OP;
    }

    public void b(TextClassifier textClassifier) {
        this.f587b = textClassifier;
    }
}
