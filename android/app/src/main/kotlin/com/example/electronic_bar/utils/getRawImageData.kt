package com.example.flutter_harmony_starter.utils

import android.graphics.Bitmap

fun Bitmap.getRawImageData(): ByteArray {
    val width = getWidth()
    val height = getHeight()

    // 提取像素数据到整型数组
    val pixels = IntArray(width * height)
    getPixels(pixels, 0, width, 0, 0, width, height)

    // 将像素数据转换为原始图像数据（ARGB格式）
    val rawImageData = ByteArray(width * height * 4) // 每个像素包含4个字节（ARGB）
    for (i in 0 until width * height) {
        val pixel = pixels[i]

        // 提取ARGB分量
        rawImageData[i * 4] = (pixel shr 24 and 0xFF).toByte() // Alpha
        rawImageData[i * 4 + 1] = (pixel shr 16 and 0xFF).toByte() // Red
        rawImageData[i * 4 + 2] = (pixel shr 8 and 0xFF).toByte() // Green
        rawImageData[i * 4 + 3] = (pixel and 0xFF).toByte() // Blue
    }
    return rawImageData
}