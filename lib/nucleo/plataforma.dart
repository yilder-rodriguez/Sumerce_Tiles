import 'package:flutter/foundation.dart';

/// En un computador se juega con el teclado. En la web tambien lo reconoce.
bool get esComputador {
  return switch (defaultTargetPlatform) {
    TargetPlatform.linux ||
    TargetPlatform.macOS ||
    TargetPlatform.windows =>
      true,
    _ => false,
  };
}
