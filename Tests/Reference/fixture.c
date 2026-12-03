// Build with the pinned Xiph libraries. The deterministic PCM generator uses
// only integer operations followed by an exact power-of-two scale.
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ogg/ogg.h>
#include <vorbis/vorbisenc.h>
#include <vorbis/vorbisfile.h>

static void require(int condition) { if (!condition) { perror("reference fixture"); exit(1); } }
static void pages(ogg_stream_state *os, FILE *file, int force) {
    ogg_page page;
    while (force ? ogg_stream_flush(os,&page) : ogg_stream_pageout(os,&page)) {
        require(fwrite(page.header,1,page.header_len,file) == (size_t)page.header_len);
        require(fwrite(page.body,1,page.body_len,file) == (size_t)page.body_len);
    }
}
static void packet(FILE *trace, ogg_packet *p, ogg_stream_state *os) {
    uint32_t length = p->bytes;
    require(fwrite(&length,4,1,trace) == 1);
    require(fwrite(&p->granulepos,8,1,trace) == 1);
    require(fwrite(&p->packetno,8,1,trace) == 1);
    fputc(!!p->b_o_s,trace); fputc(!!p->e_o_s,trace);
    require(fwrite(p->packet,1,length,trace) == length);
    require(ogg_stream_packetin(os,p) == 0);
}
static float sample(int frame, int ch) {
    uint32_t x = (uint32_t)frame * (ch + 1);
    int value = (int)((x * 193) & 16383) - 8192;
    if (frame >= 2048 && frame < 4096) value = (frame % 257 == 0) ? 30000 - ch * 1400 : 0;
    return (float)value / 32768.f;
}
static void encode(const char *name, int channels, int rate, int frames, int managed, int coupling) {
    char path[128]; snprintf(path,sizeof(path),"%s.packets",name); FILE *trace = fopen(path,"wb");
    snprintf(path,sizeof(path),"%s.ogg",name); FILE *file = fopen(path,"wb"); require(trace && file);
    vorbis_info vi; vorbis_comment vc; vorbis_dsp_state vd; vorbis_block vb;
    ogg_stream_state os; ogg_packet head[3], audio;
    vorbis_info_init(&vi);
    if (managed) require(!vorbis_encode_setup_managed(&vi,channels,rate,160000,128000,96000));
    else require(!vorbis_encode_setup_vbr(&vi,channels,rate,0.4f));
    if (coupling >= 0) require(!vorbis_encode_ctl(&vi,OV_ECTL_COUPLING_SET,&coupling));
    require(!vorbis_encode_setup_init(&vi)); vorbis_comment_init(&vc);
    vorbis_comment_add(&vc,"ARTIST=one"); vorbis_comment_add(&vc,"ARTIST=two");
    require(!vorbis_analysis_init(&vd,&vi)); require(!vorbis_block_init(&vd,&vb));
    require(!ogg_stream_init(&os,12345678)); require(!vorbis_analysis_headerout(&vd,&vc,head,head+1,head+2));
    for (int i=0;i<3;i++) packet(trace,head+i,&os); pages(&os,file,1);
    int at=0, chunk=0; const int schedule[]={1,97,512,31,1024};
    do {
        int n = schedule[chunk++ % 5]; if(n > frames-at) n = frames-at;
        if (n) {
            float **buf=vorbis_analysis_buffer(&vd,n);
            for(int c=0;c<channels;c++) for(int i=0;i<n;i++) buf[c][i]=sample(at+i,c);
        }
        require(!vorbis_analysis_wrote(&vd,n));
        while(vorbis_analysis_blockout(&vd,&vb)==1) {
            require(!vorbis_analysis(&vb,NULL)); require(!vorbis_bitrate_addblock(&vb));
            while(vorbis_bitrate_flushpacket(&vd,&audio)==1) { packet(trace,&audio,&os); pages(&os,file,0); }
        }
        at+=n; if(!n) break;
    } while(1);
    fclose(trace); fclose(file); vorbis_block_clear(&vb); vorbis_dsp_clear(&vd);
    vorbis_comment_clear(&vc); vorbis_info_clear(&vi); ogg_stream_clear(&os);
}
static void decode(const char *name) {
    char path[128]; snprintf(path,sizeof(path),"%s.ogg",name);
    OggVorbis_File vf; require(!ov_fopen(path,&vf));
    snprintf(path,sizeof(path),"%s.f32",name); FILE *out=fopen(path,"wb"); require(out!=NULL);
    float **planes; int link; long n;
    while((n=ov_read_float(&vf,&planes,1024,&link))>0) {
        int channels=ov_info(&vf,link)->channels;
        for (int i=0;i<n;i++) for(int c=0;c<channels;c++) require(fwrite(&planes[c][i],4,1,out)==1);
    }
    require(n==0); fclose(out); ov_clear(&vf);
}
int main(int argc,char **argv) {
    if(argc==2) { decode(argv[1]); return 0; }
    encode("stereo",2,44100,8193,0,1); decode("stereo");
    encode("managed",2,48000,8193,1,-1); decode("managed");
    encode("surround",6,48000,6145,0,1); decode("surround");
    encode("uncoupled",2,32000,1025,0,0); decode("uncoupled");
    encode("short",1,16000,7,0,-1); decode("short");
    encode("empty",1,22050,0,0,-1); decode("empty");
    return 0;
}
