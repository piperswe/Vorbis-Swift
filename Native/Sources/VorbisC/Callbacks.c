#include "vorbis/vorbisfile.h"

// The host C compiler handles its aggregate-by-value calling convention.
extern int vswift_open_callbacks(void *, OggVorbis_File *, const char *, long, const ov_callbacks *);
extern int vswift_test_callbacks(void *, OggVorbis_File *, const char *, long, const ov_callbacks *);

int ov_open_callbacks(void *source, OggVorbis_File *file, const char *initial,
                      long bytes, ov_callbacks callbacks) {
    return vswift_open_callbacks(source, file, initial, bytes, &callbacks);
}
int ov_test_callbacks(void *source, OggVorbis_File *file, const char *initial,
                      long bytes, ov_callbacks callbacks) {
    return vswift_test_callbacks(source, file, initial, bytes, &callbacks);
}

// Fail at compile time if a consumer toolchain gives an upstream public
// record a different layout from the Swift kernel selected for this ABI.
#include "vorbis/vorbisenc.h"
#include <stdint.h>
#define CHECK_SIZE(type, wide, narrow) \
    _Static_assert(sizeof(type) == (sizeof(void *) == 8 ? (wide) : (narrow)), #type)
CHECK_SIZE(ogg_packet, 48, 32);
CHECK_SIZE(vorbis_info, 56, 32);
CHECK_SIZE(vorbis_comment, 32, 16);
CHECK_SIZE(vorbis_block, 192, 112);
CHECK_SIZE(vorbis_dsp_state, 144, 112);
CHECK_SIZE(ov_callbacks, 32, 16);
CHECK_SIZE(OggVorbis_File, 944, 720);
CHECK_SIZE(struct ovectl_ratemanage2_arg, 56, 40);
CHECK_SIZE(struct ovectl_ratemanage_arg, 64, 48);
