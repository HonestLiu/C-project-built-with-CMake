#include <assert.h>
#include "../inc/mylib.h"

int main() {
    // 测试加法
    assert(add(2, 3) == 5);
    assert(add(-1, 1) == 0);

    // 测试乘法
    assert(multiply(2, 3) == 6);
    assert(multiply(0, 5) == 0);

    return 0;
}