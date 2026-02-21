package com.example.flutter_harmony_starter

import AparApi
import android.graphics.BitmapFactory
import com.bluetrum.abpartool.ParTool
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import com.example.flutter_harmony_starter.utils.getRawImageData
import java.io.File

class AparApiImpl: AparApi {
    override fun transformImageToPar(imagePath: String): ByteArray? {
        val imageFile = File(imagePath)
        val imageData = imageFile.readBytes()
        val bitmap = BitmapFactory.decodeByteArray(imageData, 0, imageData.size)
        val rawImageData = bitmap.getRawImageData()
        val parData =
            ParTool.rawToPar(rawImageData, bitmap.width, bitmap.height, false, false, false)
        return parData
    }
}

class MainActivity: FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val api = AparApiImpl()
        AparApi.setUp(flutterEngine.dartExecutor.binaryMessenger, api)
    }
}
