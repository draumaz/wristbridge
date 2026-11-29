# ML Kit (QR scanner) discovers its Firebase-style component registrars by class name from
# manifest metadata and creates them by reflection. R8 full mode keeps the class names but strips
# the unused-looking no-arg constructors, so registration silently fails and the scanner crashes
# with an NPE on a missing SharedPrefManager.
-keep class * implements com.google.firebase.components.ComponentRegistrar {
    public <init>();
}
