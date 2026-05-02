# MyCProject

轻量 C 语言 CMake 示例工程，包含：

- 一个静态库和可执行文件：构建 `myapp`（链接 `mylib`）。
- 示例第三方库：`third_party/hello`（静态库，示例链接）。
- VS Code 一键调试配置（LLDB），格式化配置，及 macOS / Valgrind 内存检测脚本。

**主要文件**
- CMake 顶层: [CMakeLists.txt](CMakeLists.txt)
- 程序入口: [src/main.c](src/main.c)
- 第三方示例: [third_party/hello/CMakeLists.txt](third_party/hello/CMakeLists.txt)
- clang-format 配置: [.clang-format](.clang-format)
- VS Code: [.vscode/launch.json](.vscode/launch.json), [.vscode/tasks.json](.vscode/tasks.json)
- Valgrind 脚本: [scripts/run-valgrind.sh](scripts/run-valgrind.sh)
- macOS leaks 脚本: [scripts/run-leaks.sh](scripts/run-leaks.sh)

## 要求

- CMake >= 3.10
- 一个 C 编译器（在 macOS 上为 clang）
- 可选：`valgrind`（Linux 或通过 Homebrew 在某些 macOS 版本可用）
- 在 macOS 上可以使用系统自带的 `leaks` 工具（随 Xcode Command Line Tools 提供）

## 快速上手

1. 生成并构建工程：

```bash
cmake -S . -B build
cmake --build build --config Debug
```

2. 运行可执行文件：

```bash
./build/myapp
```

3. 在 VS Code 中调试：

- 打开左侧运行视图，选择 “Debug myapp”，开始调试（`preLaunchTask` 会触发构建）。

## 内存检测

- 使用 Valgrind（如已安装）：

```bash
cmake --build build --target valgrind
# 或
chmod +x scripts/run-valgrind.sh
scripts/run-valgrind.sh
```

- 使用 macOS 自带 `leaks`（仅 macOS）：

```bash
cmake --build build --target leaks
# 或
chmod +x scripts/run-leaks.sh
scripts/run-leaks.sh
```

注：macOS 上 `valgrind` 支持有限，推荐使用 `leaks` 或 Instruments 做更深入的分析。

## 代码格式化

- 已添加 `.clang-format`，并在 VS Code 设置启用 `editor.formatOnSave`。在本地也可以手动运行：

```bash
clang-format -i $(find src inc third_party -name "*.c" -o -name "*.h")
```

## 第三方库

- `third_party/hello` 为示例静态库，CMake 会自动将其作为子目录加入构建；`src/main.c` 演示了如何调用第三方库函数 `hello_print()`。

## 其它

如果你希望我：
- 把 `scripts/*.sh` 设为可执行（我可以提交更改），
- 或把第三方库改成共享库并演示动态加载，
告诉我你的偏好，我会继续处理。
