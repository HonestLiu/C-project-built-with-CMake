cmake_minimum_required(VERSION 3.10)
project(MyCProject C)

# C 标准
set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)

# ======================
# 开启调试模式（GDB 可用）
# ======================
set(CMAKE_BUILD_TYPE Debug)
set(CMAKE_C_FLAGS_DEBUG "${CMAKE_C_FLAGS_DEBUG} -g -O0")

# 头文件路径
include_directories(inc)

# 如果有第三方目录，作为子工程引入
add_subdirectory(third_party)

# 编译库（方便测试链接）
add_library(mylib STATIC
    src/mylib.c
)

# 主程序
add_executable(myapp src/main.c)
target_link_libraries(myapp mylib)

# 如果第三方库提供了 `hello`，链接它
if(TARGET hello)
    message(STATUS "Linking with third_party hello library")
    target_link_libraries(myapp hello)
endif()

# Valgrind 运行目标（如果系统上安装了 valgrind）
find_program(VALGRIND_EXECUTABLE valgrind)
if(VALGRIND_EXECUTABLE)
    add_custom_target(valgrind
        COMMAND ${VALGRIND_EXECUTABLE} --leak-check=full --error-exitcode=1 $<TARGET_FILE:myapp>
        DEPENDS myapp
        WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
    )
else()
    message(STATUS "Valgrind not found; 'valgrind' target will be unavailable")
endif()

# macOS 原生内存检测工具 `leaks` 支持
if(APPLE)
    find_program(LEAKS_EXECUTABLE leaks)
    if(LEAKS_EXECUTABLE)
        add_custom_target(leaks
            COMMAND ${LEAKS_EXECUTABLE} --atExit -- $<TARGET_FILE:myapp>
            DEPENDS myapp
            WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
        )
    else()
        message(STATUS "macOS 'leaks' tool not found; 'leaks' target will be unavailable")
    endif()
endif()

# ======================
# 开启 CTest 自动测试
# ======================
enable_testing()
add_subdirectory(tests)