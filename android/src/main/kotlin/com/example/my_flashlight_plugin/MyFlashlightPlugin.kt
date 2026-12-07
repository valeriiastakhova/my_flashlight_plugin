package com.example.my_flashlight_plugin

import android.content.Context
import android.content.pm.PackageManager
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraManager
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

class MyFlashlightPlugin : FlutterPlugin, MethodCallHandler {
    private lateinit var channel: MethodChannel
    private lateinit var context: Context
    private var isTorchOn: Boolean = false

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "my_flashlight_plugin")
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        if (call.method == "toggle") {
            toggleFlashlight(result)
        } else {
            result.notImplemented()
        }
    }

    private fun toggleFlashlight(result: Result) {
        val hasFlash = context.packageManager.hasSystemFeature(
            PackageManager.FEATURE_CAMERA_FLASH
        )
        if (!hasFlash) {
            result.error(
                "NO_FLASH",
                "На цьому пристрої відсутній апаратний спалах.",
                null
            )
            return
        }

        try {
            val cameraManager =
                context.getSystemService(Context.CAMERA_SERVICE) as CameraManager
            val cameraId = cameraManager.cameraIdList.firstOrNull { id ->
                cameraManager.getCameraCharacteristics(id)
                    .get(CameraCharacteristics.FLASH_INFO_AVAILABLE) == true
            }

            if (cameraId == null) {
                result.error(
                    "NO_FLASH_CAMERA",
                    "Не знайдено камеру зі спалахом.",
                    null
                )
                return
            }

            isTorchOn = !isTorchOn
            cameraManager.setTorchMode(cameraId, isTorchOn)
            result.success(isTorchOn)
        } catch (e: Exception) {
            isTorchOn = false
            result.error(
                "FLASHLIGHT_ERROR",
                "Помилка керування ліхтариком: ${e.localizedMessage}",
                null
            )
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}
