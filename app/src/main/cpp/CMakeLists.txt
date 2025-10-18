cmake_minimum_required(VERSION 3.22.1)

project("swrenderersample")

#Enable compile_commands.json generation
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Set SDL path - use PROJECT_SOURCE_DIR which points to app/src/main/cpp
get_filename_component(APP_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../../.." ABSOLUTE)
get_filename_component(PROJECT_ROOT "${APP_DIR}/.." ABSOLUTE)
set(SDL_DIR "${PROJECT_ROOT}/external/SDL")

message(STATUS "SDL_DIR: ${SDL_DIR}")

# Add SDL3 as a subdirectory
add_subdirectory(${SDL_DIR} ${CMAKE_CURRENT_BINARY_DIR}/SDL3)

# Create your native library - MUST be named "main" for SDL to find it
# This creates libmain.so which SDL looks for by default
add_library(main SHARED
        native-lib.cpp)

# Find required libraries
find_library(log-lib log)
find_library(android-lib android)

# Link SDL3 and other libraries
target_link_libraries(main
        SDL3::SDL3-shared
        ${log-lib}
        ${android-lib})

# Include SDL3 headers
target_include_directories(main PRIVATE
        ${SDL_DIR}/include)
