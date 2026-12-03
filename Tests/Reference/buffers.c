#include <math.h>
#include <stdlib.h>
#include <string.h>
#include <vorbis/codec.h>
#include <vorbis/vorbisenc.h>

#define require(condition) do { if (!(condition)) return __LINE__; } while (0)

int main(void) {
    const int frames = 2048;
    vorbis_info configuration, info;
    vorbis_comment tags, decoded_tags;
    vorbis_dsp_state encoder, decoder;
    vorbis_block block, decoded;
    ogg_packet headers[3], packet;

    vorbis_info_init(&configuration);
    vorbis_comment_init(&tags);
    vorbis_comment_add_tag(&tags, "TITLE", "Borrowed");
    char *title = vorbis_comment_query(&tags, "title", 0);
    require(title && title == tags.user_comments[0] + 6 && !strcmp(title, "Borrowed"));
    require(vorbis_comment_query_count(&tags, "Title") == 1 && !strcmp(title, "Borrowed"));
    require(vorbis_commentheader_out(&tags, &packet) == 0 && packet.packet && packet.bytes > 0);
    free(packet.packet);

    require(vorbis_encode_init_vbr(&configuration, 1, 44100, 0.4f) == 0);
    require(vorbis_analysis_init(&encoder, &configuration) == 0);
    require(vorbis_block_init(&encoder, &block) == 0);
    require(vorbis_analysis_headerout(&encoder, &tags, &headers[0], &headers[1], &headers[2]) == 0);
    require(encoder.vi == &configuration && block.vd == &encoder);
    require(vorbis_synthesis_idheader(&headers[0]) == 1);

    vorbis_info_init(&info);
    vorbis_comment_init(&decoded_tags);
    for (int i = 0; i < 3; ++i) {
        require(vorbis_synthesis_headerin(&info, &decoded_tags, &headers[i]) == 0);
    }
    require(info.channels == 1 && info.rate == 44100);
    require(vorbis_synthesis_init(&decoder, &info) == 0);
    require(vorbis_block_init(&decoder, &decoded) == 0);

    float **analysis = vorbis_analysis_buffer(&encoder, frames);
    require(analysis && analysis[0]);
    for (int i = 0; i < frames; ++i) analysis[0][i] = 0.3f * sinf(i * 0.1f);
    require(vorbis_analysis_wrote(&encoder, frames) == 0);
    require(vorbis_analysis_wrote(&encoder, 0) == 0);

    int received = 0;
    double energy = 0;
    while (vorbis_analysis_blockout(&encoder, &block) == 1) {
        require(vorbis_analysis(&block, NULL) == 0);
        require(vorbis_bitrate_addblock(&block) == 0);
        while (vorbis_bitrate_flushpacket(&encoder, &packet) == 1) {
            require(vorbis_synthesis(&decoded, &packet) == 0);
            require(vorbis_synthesis_blockin(&decoder, &decoded) == 0);
            float **samples;
            int n = vorbis_synthesis_pcmout(&decoder, &samples);
            require(n >= 0);
            if (n > 0) {
                require(samples && samples[0] && vorbis_synthesis_pcmout(&decoder, NULL) == n);
                for (int i = 0; i < n; ++i) energy += samples[0][i] * samples[0][i];
                require(vorbis_synthesis_read(&decoder, n) == 0);
                received += n;
            }
        }
    }
    require(received == frames && energy > 10);
    require(vorbis_block_clear(&decoded) == 0);
    vorbis_dsp_clear(&decoder);
    vorbis_comment_clear(&decoded_tags);
    vorbis_info_clear(&info);
    require(vorbis_block_clear(&block) == 0);
    vorbis_dsp_clear(&encoder);
    vorbis_comment_clear(&tags);
    vorbis_info_clear(&configuration);
    return 0;
}
