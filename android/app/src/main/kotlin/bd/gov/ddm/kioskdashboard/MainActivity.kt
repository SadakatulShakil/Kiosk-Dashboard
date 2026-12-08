package bd.gov.ddm.kioskdashboard

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.RenderMode

// Default RenderMode.surface composites PlatformViews (e.g. the WebView)
// via a separate GPU buffer copy (SurfaceProducer/ImageReader) that this
// device's Adreno/ColorOS driver can't allocate (gralloc "format 56"
// failures in logcat), leaving the WebView blank. RenderMode.texture
// avoids that copy path.
class MainActivity : FlutterActivity() {
    override fun getRenderMode(): RenderMode {
        return RenderMode.texture
    }
}
