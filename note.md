## run podman with ptrace support

Assuming docker image is built as `asdf`

```
podman run --cap-add=SYS_PTRACE -it asdf /bin/bash
```

---

## gdb stacks

```
#0  sub_match (md=0x7fff5a3c4930, str=0x14f1b8dcede6 "\201.E01.251014.1080p.H264-F1RST.mp4", len=30, sfx=4)
    at compmatch.c:2374
#1  0x000014f1b8d8be3c in join_psfx (ot=0x14f1b8dce870, nt=0x14f1b8dcf0a0, orest=0x0, nrest=0x0, sfx=4) at compmatch.c:2493
#2  0x000014f1b8d8d427 in join_clines (o=0x14f1b8dce870, n=0x14f1b8dcf0a0) at compmatch.c:2952
#3  0x000014f1b8d8460a in add_match_data (alt=0,
    str=0x14f1b8dcf200 "글냁\203\274벃\254\\ 탵\203\274샽\270기탶\203\251-김샸\201첃\200샽\264\\ 갃\244냫\244.E01.251009.1080p.H264-F1RST.mp4",
    orig=0x55d6d12bcbd0 "글냁\203\274벃\254\\ 탵\203\274샽\270기탶\203\251-김샸\201첃\200샽\264\\ 갃\244냫\244.E01.251009.1080p.H264-F1RST.mp4", line=0x14f1b8dcf260, ipre=0x14f1b8dced70 "", ripre=0x0, isuf=0x14f1b8dced78 "", pre=0x0,
    prpre=0x14f1b8dceda8 "", ppre=0x14f1b8dced98 "", pline=0x14f1b8dce818, psuf=0x14f1b8dceda0 "", sline=0x0, suf=0x0,
    flags=1, exact=0) at compcore.c:2994
#4  0x000014f1b8d82a2a in addmatches (dat=0x7fff5a3c50d0, argv=0x55d6d12b0808) at compcore.c:2547
#5  0x000014f1b8d78a30 in bin_compadd (name=0x14f1b8d51ff8 "compadd", argv=0x14f1b8d4ad10, ops=0x7fff5a3c51f0, func=0)
    at complete.c:848
#6  0x000055d6a26b3b81 in execbuiltin (args=0x14f1b8d4ab18, assigns=0x0, bn=0x14f1b8d99720 <bintab>) at builtin.c:506
#7  0x000055d6a26e1efd in execcmd_exec (state=0x7fff5a3c9300, eparams=0x7fff5a3c59a0, input=0, output=0, how=18, last1=2,
    close_if_forked=-1) at exec.c:4260
#8  0x000055d6a26db22a in execpline2 (state=0x7fff5a3c9300, pcode=45955, how=18, input=0, output=0, last1=0) at exec.c:2020
#9  0x000055d6a26d99f9 in execpline (state=0x7fff5a3c9300, slcode=17410, how=18, last1=0) at exec.c:1745
#10 0x000055d6a26d8afe in execlist (state=0x7fff5a3c9300, dont_change_job=1, exiting=0) at exec.c:1498
#11 0x000055d6a27172fb in execif (state=0x7fff5a3c9300, do_exec=0) at loop.c:588
#12 0x000055d6a26e14ff in execcmd_exec (state=0x7fff5a3c9300, eparams=0x7fff5a3c6430, input=0, output=0, how=18, last1=2,
    close_if_forked=-1) at exec.c:4080
```

## Reproduce step

```
docker build -t asdf .

docker run -it asdf /bin/bash

(# within docker contianer)

cd /src
./configure
make -j
make install
cd /env
zsh
# type `rm E01`, press tab key twice.
```

## Symptom

process hang, cpu hit 100%, memory consumption start to increase.

strace on the process implies that it keep calling mmap (allocating memory), possibly some infinite loop.

## Where it hangs?

^X? to generate trace file:

```
       +_path_files:717> compadd -Qf -J -default- -M 'l:|=* r:|=*' -p '' -s '' -W '' -M 'r:|/=* r:|=*' -a tmp1
```

