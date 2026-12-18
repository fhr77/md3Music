#include <stdint.h>

// The Rust wrapper references every C ABI export in the server crate. Keeping
// this call in Flutter plugin registration ensures those symbols reach Runner.
extern void md3music_ios_force_link(void);

void md3music_kugou_server_force_link(void) {
  md3music_ios_force_link();
}
