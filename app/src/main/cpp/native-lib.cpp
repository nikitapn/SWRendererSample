#include <SDL3/SDL.h>
#include <SDL3/SDL_main.h>
#include <android/log.h>

#define LOG_TAG "SDL-Sample"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

/**
 * SDL_main - Entry point for SDL application
 * This is called by SDLActivity after SDL is initialized
 */
extern "C" int SDL_main(int argc, char* argv[]) {
    LOGI("SDL_main starting...");
    
    // Get SDL version
    int version = SDL_GetVersion();
    int major = SDL_VERSIONNUM_MAJOR(version);
    int minor = SDL_VERSIONNUM_MINOR(version);
    int patch = SDL_VERSIONNUM_MICRO(version);
    
    LOGI("SDL Version: %d.%d.%d", major, minor, patch);
    
    // Initialize SDL subsystems
    if (!SDL_Init(SDL_INIT_VIDEO | SDL_INIT_EVENTS)) {
        LOGE("SDL_Init failed: %s", SDL_GetError());
        return 1;
    }
    
    LOGI("SDL initialized successfully");
    
    // Create a window
    SDL_Window* window = SDL_CreateWindow(
        "SW Renderer Sample",
        800, 600,
        SDL_WINDOW_RESIZABLE
    );
    
    if (!window) {
        LOGE("Failed to create window: %s", SDL_GetError());
        SDL_Quit();
        return 1;
    }
    
    LOGI("Window created successfully");
    
    // Create a renderer
    SDL_Renderer* renderer = SDL_CreateRenderer(window, "android_soft");
    if (!renderer) {
        LOGE("Failed to create renderer: %s", SDL_GetError());
        SDL_DestroyWindow(window);
        SDL_Quit();
        return 1;
    }
    
    LOGI("Renderer created successfully");
    
    // Main loop
    bool running = true;
    SDL_Event event;
    int frameCount = 0;
    
    while (running) {
        // Handle events
        while (SDL_PollEvent(&event)) {
            if (event.type == SDL_EVENT_QUIT) {
                running = false;
            }
        }
        
        // Clear screen with a color (cycle through colors)
        float hue = (frameCount % 360) / 360.0f;
        Uint8 r = (Uint8)(SDL_sinf(hue * 6.28f) * 127 + 128);
        Uint8 g = (Uint8)(SDL_sinf((hue + 0.33f) * 6.28f) * 127 + 128);
        Uint8 b = (Uint8)(SDL_sinf((hue + 0.66f) * 6.28f) * 127 + 128);
        
        SDL_SetRenderDrawColor(renderer, r, g, b, 255);
        SDL_RenderClear(renderer);
        
        // Draw a simple rectangle
        SDL_FRect rect = { 100, 100, 200, 200 };
        SDL_SetRenderDrawColor(renderer, 0, 255, 0, 255);
        SDL_RenderFillRect(renderer, &rect);
        
        // Present
        SDL_RenderPresent(renderer);
        
        frameCount++;
        
        // Limit frame rate
        SDL_Delay(16); // ~60 FPS
    }
    
    LOGI("Main loop exited, cleaning up...");
    
    // Cleanup
    SDL_DestroyRenderer(renderer);
    SDL_DestroyWindow(window);
    SDL_Quit();
    
    LOGI("SDL_main completed");
    return 0;
}
