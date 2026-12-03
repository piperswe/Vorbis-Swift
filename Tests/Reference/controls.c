// Exercise the modern and legacy variably typed encoder controls through a
// normal C client's header. Compare the entire transcript with Xiph.
#include <vorbis/vorbisenc.h>
#include <vorbis/vorbisfile.h>
#include <stdio.h>
#include <stdlib.h>
#define ok(call) do { int rc = (call); if (rc) { fprintf(stderr,"%s: %d\n", #call, rc); exit(1); } } while (0)
int main(int argc, char **argv) {
    if (argc != 2) return 1;
    vorbis_info vi;
    vorbis_info_init(&vi);
    ok(vorbis_encode_setup_managed(&vi,2,48000,160000,128000,96000));
    struct ovectl_ratemanage_arg legacy;
    ok(vorbis_encode_ctl(&vi,OV_ECTL_RATEMANAGE_GET,&legacy));
    printf("legacy %d %ld %ld %.8f\n",legacy.management_active,legacy.bitrate_hard_min,
           legacy.bitrate_hard_max,legacy.bitrate_hard_window);
    ok(vorbis_encode_ctl(&vi,OV_ECTL_RATEMANAGE_AVG,&legacy));
    ok(vorbis_encode_ctl(&vi,OV_ECTL_RATEMANAGE_HARD,&legacy));
    ok(vorbis_encode_ctl(&vi,OV_ECTL_RATEMANAGE_SET,&legacy));
    struct ovectl_ratemanage2_arg manager;
    ok(vorbis_encode_ctl(&vi,OV_ECTL_RATEMANAGE2_GET,&manager));
    manager.bitrate_limit_reservoir_bias = .35;
    ok(vorbis_encode_ctl(&vi,OV_ECTL_RATEMANAGE2_SET,&manager));
    int coupling=1;
    ok(vorbis_encode_ctl(&vi,OV_ECTL_COUPLING_SET,&coupling));
    ok(vorbis_encode_ctl(&vi,OV_ECTL_COUPLING_GET,&coupling));
    double impulse=-5, lowpass=12;
    ok(vorbis_encode_ctl(&vi,OV_ECTL_IBLOCK_SET,&impulse));
    ok(vorbis_encode_ctl(&vi,OV_ECTL_LOWPASS_SET,&lowpass));
    ok(vorbis_encode_ctl(&vi,OV_ECTL_IBLOCK_GET,&impulse));
    ok(vorbis_encode_ctl(&vi,OV_ECTL_LOWPASS_GET,&lowpass));
    ok(vorbis_encode_setup_init(&vi));
    printf("setup %d %.2f %.2f %d %d %d\n",coupling,impulse,lowpass,
           vorbis_info_blocksize(&vi,0),vorbis_info_blocksize(&vi,1),
           vorbis_encode_ctl(&vi,OV_ECTL_IBLOCK_SET,&impulse));
    vorbis_info_clear(&vi);
    vorbis_comment vc;
    vorbis_comment_init(&vc);
    vorbis_comment_add(&vc,"artist=one"); vorbis_comment_add_tag(&vc,"ARTIST","two");
    printf("tags %d %s\n",vorbis_comment_query_count(&vc,"ArTiSt"),vorbis_comment_query(&vc,"artist",1));
    ogg_packet packet;
    ok(vorbis_commentheader_out(&vc,&packet));
    printf("comment packet %ld\n",packet.bytes);
    free(packet.packet);
    vorbis_comment_clear(&vc);
    OggVorbis_File vf;
    ok(ov_fopen(argv[1],&vf));
    printf("file %ld %ld %ld %lld %.8f\n",ov_streams(&vf),ov_bitrate(&vf,0),ov_serialnumber(&vf,0),
           (long long)ov_raw_total(&vf,-1),ov_time_total(&vf,-1));
    ok(ov_raw_seek_lap(&vf,50)); ok(ov_pcm_seek_page_lap(&vf,300));
    ok(ov_pcm_seek_lap(&vf,500)); ok(ov_time_seek_page_lap(&vf,.05)); ok(ov_time_seek_lap(&vf,.03));
    printf("seek %lld %lld %.8f\n",(long long)ov_raw_tell(&vf),(long long)ov_pcm_tell(&vf),ov_time_tell(&vf));
    ok(ov_halfrate(&vf,1));
    printf("half rate %d\n",ov_halfrate_p(&vf));
    return ov_clear(&vf);
}
