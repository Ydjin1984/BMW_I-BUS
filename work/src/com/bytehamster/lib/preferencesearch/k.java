package com.bytehamster.lib.preferencesearch;

/* JADX INFO: compiled from: HistoryItem.java */
/* JADX INFO: loaded from: classes.dex */
class k extends l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f4264a;

    k(String str) {
        this.f4264a = str;
    }

    @Override // com.bytehamster.lib.preferencesearch.l
    public int a() {
        return 1;
    }

    String b() {
        return this.f4264a;
    }

    public boolean equals(Object obj) {
        if (obj instanceof k) {
            return ((k) obj).f4264a.equals(this.f4264a);
        }
        return false;
    }
}
