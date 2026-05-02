# Top-level third_party CMake file: add any subfolders that provide libraries

if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/hello/CMakeLists.txt")
    add_subdirectory(hello)
endif()
