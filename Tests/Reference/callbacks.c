// A small downstream C client. Limit each read to 17 bytes and report every
// state change so a reference and port run can be compared directly.
#include <vorbis/vorbisfile.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
static int closes;
static size_t fragment(void *out, size_t size, size_t n, void *ctx) {
    return fread(out,size,n < 17 ? n : 17,ctx);
}
static int close_file(void *f) { closes++; return fclose(f); }
static void silence(float **pcm,long channels,long frames,void *ctx) {
    for(long c=0;c<channels;c++) for(long i=0;i<frames;i++) pcm[c][i]=0;
}
int main(int argc,char **argv) {
    if(argc!=2) return 1;
    OggVorbis_File vf; FILE *f=fopen(argv[1],"rb"); if(!f) return 1;
    ov_callbacks callbacks={fragment,NULL,close_file,NULL};
    int rc=ov_test_callbacks(f,&vf,NULL,0,callbacks);
    if(rc || ov_test_open(&vf)) return 1;
    int link=-1, current=-1; long frames=0; float **pcm;
    while(1) {
        long n=ov_read_float(&vf,&pcm,83,&link);
        if(n==0) break;
        if(n<0) { printf("status %ld after %ld frames\n",n,frames); if(n!=OV_HOLE) return 1; continue; }
        if(link!=current) { printf("link %d after %ld frames, channels %d\n",link,frames,ov_info(&vf,-1)->channels); current=link; }
        frames+=n;
    }
    ov_clear(&vf);
    printf("frames %ld closes %d\n",frames,closes);
    if(ov_fopen(argv[1],&vf)) return 1;
    char out[256]; long n=ov_read_filter(&vf,out,sizeof(out),0,2,1,&link,silence,NULL);
    if(n<=0) return 1;
    for(long i=0;i<n;i++) if(out[i])return 1;
    ov_clear(&vf);
    return closes!=1;
}
