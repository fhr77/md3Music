#ifndef MD3MUSIC_KUGOU_SERVER_FFI_H
#define MD3MUSIC_KUGOU_SERVER_FFI_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

int32_t start_server(int32_t port, const char *data_dir);
void stop_server(void);
int32_t is_server_running(void);
int32_t get_server_port(void);
void *spectrum_init(void);
void spectrum_drop_state(void *state);
void spectrum_reset(void *state);
void spectrum_feed_pcm(void *state, const uint8_t *pcm, size_t len,
                       int32_t encoding, int32_t sample_rate, int32_t channels);
bool spectrum_poll_frame(void *state, double *bands, float *features);
void md3music_ios_force_link(void);

#endif
