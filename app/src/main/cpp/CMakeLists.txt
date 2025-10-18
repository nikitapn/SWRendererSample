cmake_minimum_required(VERSION 3.22.1)

project("swrenderersample")

# Set SDL path - use PROJECT_SOURCE_DIR which points to app/src/main/cpp
get_filename_component(APP_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../../.." ABSOLUTE)
get_filename_component(PROJECT_ROOT "${APP_DIR}/.." ABSOLUTE)
set(SDL_DIR "${PROJECT_ROOT}/external/SDL")

message(STATUS "SDL_DIR: ${SDL_DIR}")

# Add SDL3 as a subdirectory
add_subdirectory(${SDL_DIR} ${CMAKE_CURRENT_BINARY_DIR}/SDL3)

# Create your native library
add_library(${CMAKE_PROJECT_NAME} SHARED
        native-lib.cpp)

# Find required libraries
find_library(log-lib log)
find_library(android-lib android)

# Link SDL3 and other libraries
target_link_libraries(${CMAKE_PROJECT_NAME}
        SDL3::SDL3
        ${log-lib}
        ${android-lib})

# Include SDL3 headers
target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE
        ${SDL_DIR}/include)
