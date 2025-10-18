#include <jni.h>
#include <string>
#include <android/log.h>
#include "SDL3/SDL.h"

#define LOG_TAG "SDL-Sample"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)

extern "C" JNIEXPORT jstring JNICALL
Java_com_example_swrenderersample_MainActivity_stringFromJNI(
        JNIEnv* env,
        jobject /* this */) {
    
    // Get SDL version info (SDL3 API)
    int version = SDL_GetVersion();
    int major = SDL_VERSIONNUM_MAJOR(version);
    int minor = SDL_VERSIONNUM_MINOR(version);
    int patch = SDL_VERSIONNUM_MICRO(version);
    
    std::string sdlInfo = "SDL Version: " + 
                         std::to_string(major) + "." +
                         std::to_string(minor) + "." +
                         std::to_string(patch);
    
    LOGI("SDL info: %s", sdlInfo.c_str());
    
    return env->NewStringUTF(sdlInfo.c_str());
}

extern "C" JNIEXPORT jboolean JNICALL
Java_com_example_swrenderersample_MainActivity_initSDL(
        JNIEnv* env,
        jobject /* this */) {
    
    if (!SDL_Init(SDL_INIT_VIDEO | SDL_INIT_EVENTS)) {
        LOGI("SDL_Init failed: %s", SDL_GetError());
        return JNI_FALSE;
    }
    
    LOGI("SDL initialized successfully");
    return JNI_TRUE;
}

extern "C" JNIEXPORT void JNICALL
Java_com_example_swrenderersample_MainActivity_quitSDL(
        JNIEnv* env,
        jobject /* this */) {
    SDL_Quit();
    LOGI("SDL quit");
}
