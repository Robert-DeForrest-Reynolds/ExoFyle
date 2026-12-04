#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "raylib.h"

#ifndef _VERSION
#error "_VERSION must be defined at build time (use -D_VERSION=...)"
#endif


const char VERSION[] = _VERSION;
const char raw_title[] = "ExoFyle";
const char spaced_title[] = "ExoFyle ";

const int screen_width = 800;
const int screen_height = 600;


void Draw_UI_Box(int x, int y, int width, int height, int roundness){
    Rectangle rect = { x, y, width, height };
    DrawRectangleRoundedLines(rect, .2, 1, BLUE);
}


void Draw_FileSystem(){
    // Maybe should launch after pre-processing a config file
    // that contains the "Work" folder that ExoFyle "roots from".

    // Draw Bounding Box
    Draw_UI_Box(50, 50, 200, 200, 1);
}


void Draw_Frame(){
    BeginDrawing();
    Draw_FileSystem();
    EndDrawing();
}


char *Setup_Window_Title(){
    char *title = malloc(strlen(spaced_title) + strlen(VERSION) + 1);
    if (!title) return NULL;

    size_t pos = 0;
    memcpy(title + pos, spaced_title, strlen(spaced_title));
    pos += strlen(spaced_title);
    memcpy(title + pos, VERSION, strlen(VERSION));
    pos += strlen(VERSION);

    title[pos] = '\0';

    return title;
}


int main(){
    printf("%s - %s\n~ Love, life, and meaning. ~", raw_title, VERSION);

    char *title = Setup_Window_Title();
    if (!title) return 1;

    InitWindow(screen_width, screen_height, title);

    SetTargetFPS(60);

    while (!WindowShouldClose()){
        Draw_Frame();
    }

    CloseWindow();

}
