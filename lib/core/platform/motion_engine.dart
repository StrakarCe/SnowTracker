class Vector3Value {
  const Vector3Value(this.x, this.y, this.z);

  final double x;
  final double y;
  final double z;
}

class MotionSample {
  MotionSample({
    required DateTime timestampUtc,
    required this.accelerationXYZ,
    required this.rotationRateXYZ,
    required this.accuracy,
    required this.source,
    this.attitude,
    this.gravityXYZ,
    this.userAccelerationXYZ,
  }) : timestampUtc = timestampUtc.toUtc();

  final DateTime timestampUtc;
  final Vector3Value accelerationXYZ;
  final Vector3Value rotationRateXYZ;
  final Vector3Value? attitude;
  final Vector3Value? gravityXYZ;
  final Vector3Value? userAccelerationXYZ;
  final String accuracy;
  final String source;
}

abstract interface class MotionEngine {
  Stream<MotionSample> watchMotion();
}
