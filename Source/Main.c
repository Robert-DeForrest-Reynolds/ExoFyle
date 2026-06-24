#include <stdio.h>
#include "raylib.h"

#ifndef _VERSION
#error "_VERSION must be defined at build time (use -D_VERSION=...)"
#endif


const char VERSION[] = _VERSION;


int main(){
    printf("ExoFyle - %s\n~ Love, life, and meaning. ~", VERSION);
}