#include <stdio.h>
#include "raylib.h"

#ifndef _VERSION
#error "_VERSION must be defined at build time (use -D_VERSION=...)"
#endif


const char VERSION[] = _VERSION;

const int screen_width = 800;
const int screen_height = 600;


void Draw_Frame(){
    BeginDrawing();
    EndDrawing();
}


int main(){
    printf("ExoFyle - %s\n~ Love, life, and meaning. ~", VERSION);
    
    InitWindow(screen_width, screen_height, "ExoFyle - %s");

    SetTargetFPS(60);

    while (!WindowShouldClose()){
        Draw_Frame();
    }

    CloseWindow();

}