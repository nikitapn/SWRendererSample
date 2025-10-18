package com.example.swrenderersample

import org.libsdl.app.SDLActivity

/**
 * Main Activity that extends SDLActivity.
 * SDL will handle the rendering surface and event processing.
 * 
 * The native library name is defined here so SDL knows which library to load.
 */
class MainActivity : SDLActivity() {
    
    companion object {
        // This tells SDLActivity which native library to load
        init {
            System.loadLibrary("swrenderersample")
        }
    }
    
    /**
     * SDLActivity will call SDL_main() from the native library.
     * Implement your rendering loop in native-lib.cpp
     */
}