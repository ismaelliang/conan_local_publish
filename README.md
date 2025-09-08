# Conan Local Server Demo

这个项目演示了如何使用本地 Conan 服务器来管理 C++ 库的依赖关系。项目包含：

- **ProjectA**: 一个 C++ 库项目，提供数学运算功能
- **ProjectB**: 一个应用程序，依赖并使用 ProjectA 库
- **本地 Conan 服务器**: 用于存储和分发 ProjectA 库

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
├── scripts/                 # 工具脚本
│   ├── start_conan_server.sh   # 启动 Conan 服务器
│   ├── stop_conan_server.sh    # 停止 Conan 服务器
│   └── setup_conan_remote.sh   # 配置 Conan 远程仓库
├── build_and_publish.sh    # 一键构建脚本
└── README.md               # 项目说明
```

## 前置要求

在开始之前，请确保系统中安装了以下工具：

```bash
# 安装 Conan
pip install conan

# 安装 Conan 服务器（可选，用于本地开发）
pip install conan_server

# 确保安装了 CMake 和 C++ 编译器
sudo apt-get install cmake build-essential  # Ubuntu/Debian
# 或
# brew install cmake                        # macOS
```

## 快速开始

### 方法一：一键构建（推荐）

运行一键构建脚本，它会自动完成所有步骤：

```bash
./build_and_publish.sh
```

这个脚本会：
1. 启动本地 Conan 服务器（如果未运行）
2. 配置 Conan 远程仓库
3. 构建并发布 ProjectA 到本地服务器
4. 构建 ProjectB 并运行演示

### 方法二：手动步骤

如果你想了解每个步骤的详细过程：

#### 1. 启动本地 Conan 服务器

```bash
./scripts/start_conan_server.sh
```

服务器将在 `http://localhost:9300` 启动。

#### 2. 配置 Conan 远程仓库

```bash
./scripts/setup_conan_remote.sh
```

或手动配置：

```bash
conan remote add local_server http://localhost:9300
```

#### 3. 构建并发布 ProjectA

```bash
cd ProjectA
conan create . --version=1.0.0
conan upload "liba/1.0.0" -r=local_server -c
cd ..
```

#### 4. 构建 ProjectB

```bash
cd ProjectB
conan install . --output-folder=build --build=missing -r=local_server
cmake -B build -S . -DCMAKE_TOOLCHAIN_FILE=build/conan_toolchain.cmake
cmake --build build
cd ..
```

#### 5. 运行 ProjectB

```bash
./ProjectB/build/bin/B
```

## 脚本选项

一键构建脚本支持多种选项：

```bash
# 完整构建和运行（默认）
./build_and_publish.sh

# 只构建和发布 ProjectA
./build_and_publish.sh --only-a

# 只构建 ProjectB（假设 A 已发布）
./build_and_publish.sh --only-b

# 构建但不运行 ProjectB
./build_and_publish.sh --no-run

# 清理构建产物后重新构建
./build_and_publish.sh --clean

# 跳过服务器启动检查
./build_and_publish.sh --skip-server

# 显示帮助信息
./build_and_publish.sh --help
```

## ProjectA 库功能

ProjectA 提供以下功能：

```cpp
#include "A.hpp"

int result1 = add(2, 3);           // 加法运算
int result2 = multiply(4, 5);      // 乘法运算
const char* name = get_library_name(); // 获取库名称
```

## 服务器管理

### 启动服务器
```bash
./scripts/start_conan_server.sh
```

### 停止服务器
```bash
./scripts/stop_conan_server.sh
```

### 查看服务器状态
```bash
curl http://localhost:9300/v1/ping
```

### 查看服务器日志
```bash
tail -f /opt/conan_server/server.log
```

## 故障排除

### 常见问题

1. **端口被占用**
   ```bash
   # 检查端口使用情况
   netstat -tuln | grep :9300
   
   # 停止现有服务器
   ./scripts/stop_conan_server.sh
   ```

2. **权限问题**
   ```bash
   # 确保脚本有执行权限
   chmod +x scripts/*.sh
   chmod +x build_and_publish.sh
   ```

3. **Conan 找不到包**
   ```bash
   # 检查远程仓库配置
   conan remote list
   
   # 重新配置远程仓库
   ./scripts/setup_conan_remote.sh
   ```

4. **编译错误**
   ```bash
   # 检查编译器和 CMake 版本
   gcc --version
   cmake --version
   
   # 清理构建缓存
   ./build_and_publish.sh --clean
   ```

### 日志位置

- Conan 服务器日志：`/opt/conan_server/server.log`
- 服务器 PID 文件：`/opt/conan_server/server.pid`
- 构建日志：在各自的 `build/` 目录中

## 开发工作流

### 修改 ProjectA 后重新发布

```bash
cd ProjectA
# 修改代码...
conan create . --version=1.0.1  # 使用新版本号
conan upload "liba/1.0.1" -r=local_server -c
cd ..
```

### 更新 ProjectB 使用新版本

```bash
# 编辑 ProjectB/conanfile.txt
# 将 liba/1.0.0 改为 liba/1.0.1

cd ProjectB
rm -rf build  # 清理旧构建
conan install . --output-folder=build --build=missing -r=local_server
cmake -B build -S . -DCMAKE_TOOLCHAIN_FILE=build/conan_toolchain.cmake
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
