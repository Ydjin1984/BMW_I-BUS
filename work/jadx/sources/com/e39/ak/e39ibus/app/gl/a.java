package com.e39.ak.e39ibus.app.gl;

import android.opengl.GLES20;
import java.nio.Buffer;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;

/* JADX INFO: compiled from: GLParams.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static float[] f5150a = {-1.0f, 1.0f, -1.0f, -1.0f, 1.0f, -1.0f, 1.0f, 1.0f};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static float[] f5151b = {1.0f, 1.0f, 1.0f, -1.0f, -1.0f, -1.0f, -1.0f, 1.0f};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static float[] f5152c = {0.0f, 0.0f, 0.0f, 1.0f, 1.0f, 1.0f, 1.0f, 0.0f};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f5153d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ShortBuffer f5155f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f5158i;
    private int j;
    private int k;
    private FloatBuffer l;
    private FloatBuffer m;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f5154e = 8;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private short[] f5156g = {0, 1, 2, 0, 2, 3};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f5157h = false;

    public a(int i2) {
        this.k = i2;
        ByteBuffer byteBufferAllocateDirect = ByteBuffer.allocateDirect(f5150a.length * 4);
        byteBufferAllocateDirect.order(ByteOrder.nativeOrder());
        FloatBuffer floatBufferAsFloatBuffer = byteBufferAllocateDirect.asFloatBuffer();
        this.m = floatBufferAsFloatBuffer;
        floatBufferAsFloatBuffer.put(f5150a);
        this.m.position(0);
        ByteBuffer byteBufferAllocateDirect2 = ByteBuffer.allocateDirect(this.f5156g.length * 2);
        byteBufferAllocateDirect2.order(ByteOrder.nativeOrder());
        ShortBuffer shortBufferAsShortBuffer = byteBufferAllocateDirect2.asShortBuffer();
        this.f5155f = shortBufferAsShortBuffer;
        shortBufferAsShortBuffer.put(this.f5156g);
        this.f5155f.position(0);
        ByteBuffer byteBufferAllocateDirect3 = ByteBuffer.allocateDirect(f5152c.length * 4);
        byteBufferAllocateDirect3.order(ByteOrder.nativeOrder());
        FloatBuffer floatBufferAsFloatBuffer2 = byteBufferAllocateDirect3.asFloatBuffer();
        this.l = floatBufferAsFloatBuffer2;
        floatBufferAsFloatBuffer2.put(f5152c);
        this.l.position(0);
        int iB = b(35633, "attribute vec4 vPosition;attribute vec2 inputTextureCoordinate;varying vec2 textureCoordinate;void main(){gl_Position = vPosition;textureCoordinate = inputTextureCoordinate;}");
        int iB2 = b(35632, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;varying vec2 textureCoordinate;\nuniform samplerExternalOES s_texture;\nvoid main() {  gl_FragColor = texture2D( s_texture, textureCoordinate );\n}");
        int iGlCreateProgram = GLES20.glCreateProgram();
        this.f5153d = iGlCreateProgram;
        GLES20.glAttachShader(iGlCreateProgram, iB);
        GLES20.glAttachShader(iGlCreateProgram, iB2);
        GLES20.glLinkProgram(iGlCreateProgram);
    }

    private int b(int i2, String str) {
        int iGlCreateShader = GLES20.glCreateShader(i2);
        GLES20.glShaderSource(iGlCreateShader, str);
        GLES20.glCompileShader(iGlCreateShader);
        return iGlCreateShader;
    }

    public void a() {
        GLES20.glUseProgram(this.f5153d);
        GLES20.glActiveTexture(33984);
        GLES20.glBindTexture(36197, this.k);
        int iGlGetAttribLocation = GLES20.glGetAttribLocation(this.f5153d, "vPosition");
        this.f5158i = iGlGetAttribLocation;
        GLES20.glEnableVertexAttribArray(iGlGetAttribLocation);
        GLES20.glVertexAttribPointer(this.f5158i, 2, 5126, false, 8, (Buffer) this.m);
        int iGlGetAttribLocation2 = GLES20.glGetAttribLocation(this.f5153d, "inputTextureCoordinate");
        this.j = iGlGetAttribLocation2;
        GLES20.glEnableVertexAttribArray(iGlGetAttribLocation2);
        GLES20.glVertexAttribPointer(this.j, 2, 5126, false, 8, (Buffer) this.l);
        GLES20.glDrawElements(4, this.f5156g.length, 5123, this.f5155f);
        GLES20.glDisableVertexAttribArray(this.f5158i);
        GLES20.glDisableVertexAttribArray(this.j);
    }

    public void c(boolean z) {
        this.f5157h = z;
        this.m.put(z ? f5151b : f5150a);
        this.m.position(0);
    }
}
