# Conan Local Directory Demo

这个项目演示了如何使用本地目录方式来管理 C++ 库的依赖关系。项目包含：

- **ProjectA**: 一个 C++ 库项目，提供数学运算功能
- **ProjectB**: 一个应用程序，依赖并使用 ProjectA 库
- **本地缓存目录**: 用于存储和管理 ProjectA 库包

## 项目结构

```
new_lib/
├── ProjectA/                 # 库项目
│   ├── include/A.hpp        # 头文件
│   ├── src/A.cpp           # 源文件
│   ├── CMakeLists.txt      # CMake 配置
│   ├── cmake/              # CMake 模块
│   └── conanfile.py        # Conan 包配置
├── ProjectB/                # 应用项目
│   ├── src/main.cpp        # 主程序
│   ├── CMakeLists.txt      # CMake 配置
│   └── conanfile.txt       # Conan 依赖配置
├── scripts/                 # 工具脚本（服务器方式，已弃用）
│   ├── start_conan_server.sh   # 启动 Conan 服务器
│   ├── stop_conan_server.sh    # 停止 Conan 服务器
│   └── setup_conan_remote.sh   # 配置 Conan 远程仓库
├── build_and_publish.sh    # 一键构建脚本（服务器方式，已弃用）
├── build_local.sh          # 本地目录方式一键构建脚本 ⭐
├── manual_steps.sh         # 手动步骤演示脚本
└── README.md               # 项目说明
```

## 前置要求

在开始之前，请确保系统中安装了以下工具：

```bash
# 安装 Conan
pip install conan

# 确保安装了 CMake 和 C++ 编译器
sudo apt-get install cmake build-essential  # Ubuntu/Debian
# 或
# brew install cmake                        # macOS
```

## 快速开始

### 方法一：一键构建（推荐）

运行本地目录一键构建脚本：

```bash
./build_local.sh
```

这个脚本会：
1. 构建并缓存 ProjectA 到 Conan 本地缓存
2. 构建 ProjectB 并运行演示
3. 显示缓存信息

### 方法二：查看手动步骤

如果你想了解具体步骤：

```bash
./manual_steps.sh
```

### 方法三：完全手动操作

如果你想了解每个步骤的详细过程：

#### 1. 构建并缓存 ProjectA

```bash
cd ProjectA
conan create .
cd ..
```

#### 2. 构建 ProjectB

```bash
cd ProjectB
rm -rf build  # 清理旧构建
conan install . --output-folder=build --build=missing
cmake -B build -S . -DCMAKE_TOOLCHAIN_FILE=build/conan_toolchain.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build build
cd ..
```

#### 3. 运行 ProjectB

```bash
./ProjectB/build/bin/B
```

## 脚本选项

本地目录构建脚本支持多种选项：

```bash
# 完整构建和运行（默认）
./build_local.sh

# 只构建和缓存 ProjectA
./build_local.sh --only-a

# 只构建 ProjectB（假设 A 已缓存）
./build_local.sh --only-b

# 构建但不运行 ProjectB
./build_local.sh --no-run

# 清理缓存后重新构建
./build_local.sh --clean

# 只清理缓存
./build_local.sh --clean-only

# 显示缓存信息
./build_local.sh --info

# 显示帮助信息
./build_local.sh --help
```

## ProjectA 库功能

ProjectA 提供以下功能：

```cpp
#include "A.hpp"

int result1 = add(2, 3);           // 加法运算
int result2 = multiply(4, 5);      // 乘法运算
const char* name = get_library_name(); // 获取库名称
```

## 缓存管理

### 查看缓存信息
```bash
./build_local.sh --info
```

### 清理缓存
```bash
./build_local.sh --clean-only
```

### 查看Conan包列表
```bash
conan list
conan list "liba/*"
```

### 手动清理
```bash
rm -rf ~/.conan-cache
```

## 故障排除

### 常见问题

1. **权限问题**
   ```bash
   # 确保脚本有执行权限
   chmod +x *.sh
   
   # 确保缓存目录权限（通常不需要）
   chmod 755 ~/.conan-cache
   ```

2. **Conan 找不到包**
   ```bash
   # 检查缓存内容
   ./build_local.sh --info
   
   # 查看Conan包列表
   conan list "liba/*"
   
   # 重新构建ProjectA
   ./build_local.sh --only-a
   ```

3. **编译错误**
   ```bash
   # 检查编译器和 CMake 版本
   gcc --version
   cmake --version
   
   # 清理重新构建
   ./build_local.sh --clean
   ```

4. **缓存目录问题**
   ```bash
   # 手动创建缓存目录
   mkdir -p ~/.conan-cache
   chmod 755 ~/.conan-cache
   ```

### 日志位置

- 本地缓存目录：`~/.conan-cache`
- Conan 包缓存：`~/.conan2/p/`
- 构建日志：在各自的 `build/` 目录中

## 开发工作流

### 修改 ProjectA 后重新发布

```bash
cd ProjectA
# 修改代码...
conan create . --version=1.0.1  # 使用新版本号
cd ..
```

### 更新 ProjectB 使用新版本

```bash
# 编辑 ProjectB/conanfile.txt
# 将 liba/1.0.0 改为 liba/1.0.1

cd ProjectB
rm -rf build  # 清理旧构建
conan install . --output-folder=build --build=missing
cmake -B build -S . -DCMAKE_TOOLCHAIN_FILE=build/conan_toolchain.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build build
./build/bin/B
cd ..
```

## 扩展

### 添加更多依赖

在 `ProjectB/conanfile.txt` 中添加：

```ini
[requires]
liba/1.0.0
boost/1.82.0    # 添加 Boost 库
openssl/1.1.1   # 添加 OpenSSL 库

[generators]
CMakeDeps
CMakeToolchain
```

### 创建新的库项目

1. 复制 `ProjectA` 目录结构
2. 修改 `conanfile.py` 中的包名和版本
3. 更新 `CMakeLists.txt` 中的项目名
4. 实现你的库功能

## 贡献

欢迎提交 Issue 和 Pull Request 来改进这个演示项目！

## 许可证

MIT License - 详见 LICENSE 文件
