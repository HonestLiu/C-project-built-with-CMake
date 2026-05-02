#include <stdio.h>

#include "hello.h"
#include "mylib.h"

int main() {
    printf("=== CMake C Project Template ===\n");

    // 调用自定义库函数
    int a = 10, b = 20;
    printf("%d + %d = %d\n", a, b, add(a, b));
    printf("%d * %d = %d\n", a, b, multiply(a, b));

    // 调用 third_party 提供的示例函数
    hello_print();

    return 0;
}
