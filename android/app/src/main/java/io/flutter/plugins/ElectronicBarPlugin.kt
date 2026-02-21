package io.flutter.plugins

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import androidx.annotation.NonNull
import com.bluetrum.abpartool.ParTool

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import com.example.flutter_harmony_starter.utils.getRawImageData
import java.io.File

/** ElectronicBarPlugin */
class ElectronicBarPlugin: FlutterPlugin, MethodCallHandler {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private lateinit var channel : MethodChannel

  override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(flutterPluginBinding.binaryMessenger, "flutter_harmony_starter_plugin")
    channel.setMethodCallHandler(this)
  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    if (call.method == "getPlatformVersion") {
      result.success("Android ${android.os.Build.VERSION.RELEASE}")
    } else {
      result.notImplemented()
    }
  }

  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }

  fun transformImageToPar(imageUrl: String): ByteArray? {
    val imageFile = File(imageUrl)
    val imageData = imageFile.readBytes()
    val bitmap = BitmapFactory.decodeByteArray(imageData, 0, imageData.size)
    val rawImageData = bitmap.getRawImageData()
    val parData =
      ParTool.rawToPar(rawImageData, bitmap.width, bitmap.height, false, false, false)
    return parData
  }
}
