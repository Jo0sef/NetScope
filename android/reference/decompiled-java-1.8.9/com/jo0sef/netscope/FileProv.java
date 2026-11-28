package com.jo0sef.netscope;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.FileNotFoundException;
/* loaded from: classes.dex */
public class FileProv extends ContentProvider {
    static final String AUTH = "com.jo0sef.netscope.files";
    static final String NAME = "NetScope-update.apk";

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return "application/vnd.android.package-archive";
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static Uri uri() {
        return Uri.parse("content://com.jo0sef.netscope.files/NetScope-update.apk");
    }

    File file() throws FileNotFoundException {
        File file = new File(getContext().getCacheDir(), NAME);
        if (file.exists()) {
            return file;
        }
        throw new FileNotFoundException();
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String str) throws FileNotFoundException {
        return ParcelFileDescriptor.open(file(), 268435456);
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        try {
            File file = file();
            MatrixCursor matrixCursor = new MatrixCursor(new String[]{"_display_name", "_size"});
            matrixCursor.addRow(new Object[]{file.getName(), Long.valueOf(file.length())});
            return matrixCursor;
        } catch (Exception unused) {
            return null;
        }
    }
}
