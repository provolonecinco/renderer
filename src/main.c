// learning c because I need a job 
#include <stdio.h>
#include <stdint.h>
#include <stdbool.h>

#include "tigr/tigr.h"

#define SCREEN_WIDTH 320
#define SCREEN_HEIGHT 240

int main(int argc, char** argv) {
    Tigr *framebuffer = tigrWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Hello", 0);

    bool programRun = true;
    while (programRun) {
        tigrClear(framebuffer, tigrRGB(0x00, 0x00, 0x00));
        tigrPlot(framebuffer, (SCREEN_WIDTH / 2), (SCREEN_HEIGHT / 2), tigrRGB(0xFF, 0xFF, 0xFF));
        tigrUpdate(framebuffer);

        if (tigrClosed(framebuffer)) programRun = false;
    };

    tigrFree(framebuffer);
    return 0;
}
