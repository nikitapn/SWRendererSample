package com.example.swrenderersample

import org.libsdl.app.SDLActivity

/**
 * Main Activity that extends SDLActivity.
 * SDL will handle the rendering surface and event processing.
 * 
 * SDLActivity automatically loads "libmain.so" which contains our SDL_main() function.
 */
class MainActivity : SDLActivity() {
    
    /**
     * SDLActivity will automatically load libmain.so and call SDL_main().
     * Implement your rendering loop in native-lib.cpp
     * 
     * Note: We don't need to manually load the library - SDLActivity does it for us!
     */
}