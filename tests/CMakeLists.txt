add_executable(test_math test_math.c)
target_link_libraries(test_math mylib)

# 注册测试
add_test(NAME TestMath COMMAND test_math)