package br.edu.ifsul.method_channel_mvvm

import android.os.Bundle
import android.util.Log
import android.widget.Toast
import android.app.AlertDialog
import android.content.DialogInterface
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.method_channel"
    private val TAG = "MethodChannel"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Log.d(TAG, "MainActivity.onCreate()")
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        Log.d(TAG, "configureFlutterEngine() registering channel")

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                Log.d(TAG, "onMethodCall -> {call.method}")
                when (call.method) {
                    "ping" -> result.success("pong from Android")

                    "showToast" -> {
                        val message = call.argument<String>("message") ?: ""
                        runOnUiThread {
                            Toast.makeText(applicationContext, message, Toast.LENGTH_SHORT).show()
                        }
                        result.success(null)
                    }

                    "showAlert" -> {
                        val title = call.argument<String>("title") ?: ""
                        val message = call.argument<String>("message") ?: ""
                        val okText = call.argument<String>("okText") ?: "OK"
                        runOnUiThread {
                            AlertDialog.Builder(this@MainActivity)
                                .setTitle(title)
                                .setMessage(message)
                                .setPositiveButton(okText) { dialog: DialogInterface, _: Int ->
                                    dialog.dismiss()
                                }
                                .setCancelable(true)
                                .show()
                        }
                        result.success(null)
                    }

                    else -> result.notImplemented()
                }
            }
    }
}
