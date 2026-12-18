//! iOS-only static archive wrapper. Keeping the Rust C ABI entry points reachable
//! here lets Android continue producing only its existing cdylib/rlib outputs.

#[no_mangle]
pub extern "C" fn md3music_ios_force_link() {
    // The C/Objective-C Flutter plugin calls this once at registration. black_box
    // keeps all FFI entry points referenced so they are present for Dart's
    // DynamicLibrary.process() lookup after the static archive is linked.
    std::hint::black_box(kugou_server::start_server as *const ());
    std::hint::black_box(kugou_server::stop_server as *const ());
    std::hint::black_box(kugou_server::is_server_running as *const ());
    std::hint::black_box(kugou_server::get_server_port as *const ());
    std::hint::black_box(kugou_server::spectrum_init as *const ());
    std::hint::black_box(kugou_server::spectrum_drop_state as *const ());
    std::hint::black_box(kugou_server::spectrum_reset as *const ());
    std::hint::black_box(kugou_server::spectrum_feed_pcm as *const ());
    std::hint::black_box(kugou_server::spectrum_poll_frame as *const ());
}
