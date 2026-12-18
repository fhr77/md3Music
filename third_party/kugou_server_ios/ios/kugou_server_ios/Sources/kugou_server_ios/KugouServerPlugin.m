#import "./include/kugou_server_ios/KugouServerPlugin.h"

void md3music_kugou_server_force_link(void);

@implementation KugouServerPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  (void)registrar;
  // Dart FFI resolves Rust exports through DynamicLibrary.process().
  md3music_kugou_server_force_link();
}
@end
