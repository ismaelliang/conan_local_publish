# 快速开始指南

## 🚀 一分钟快速体验

如果你想立即看到效果，只需运行：

```bash
./build_and_publish.sh
```

这个命令会自动完成所有步骤并运行演示程序。

## 📋 前置要求检查

运行以下命令检查环境：

```bash
# 检查 Conan
conan --version

# 检查 CMake
cmake --version

# 检查编译器
gcc --version

# 如果缺少任何工具，请参考主 README.md 的安装说明
```

## 🔧 分步体验

如果你想了解每个步骤：

### 1️⃣ 启动本地服务器
```bash
./scripts/start_conan_server.sh
```

### 2️⃣ 发布库项目
```bash
./build_and_publish.sh --only-a
```

### 3️⃣ 构建应用项目
```bash
./build_and_publish.sh --only-b
```

## ✅ 验证结果

成功运行后，你应该看到类似输出：

```
=== ProjectB Demo Using ProjectA Library ===
Library: ProjectA Library v1.0.0
5 + 3 = 8
5 * 3 = 15
Demo completed successfully!
```

## 🛠️ 常用操作

```bash
# 查看 Conan 远程仓库
conan remote list

# 查看已安装的包
conan list

# 停止服务器
./scripts/stop_conan_server.sh

# 清理重新构建
./build_and_publish.sh --clean
```

## 🆘 遇到问题？

1. **检查脚本权限**：`chmod +x *.sh scripts/*.sh`
2. **查看日志**：`tail -f /opt/conan_server/server.log`
3. **重置环境**：删除 `build/` 目录并重新运行
4. **参考完整文档**：查看 `README.md`

## 📚 下一步

- 修改 `ProjectA/src/A.cpp` 添加新功能
- 在 `ProjectB/src/main.cpp` 中使用新功能
- 学习如何发布不同版本的库
- 了解如何添加更多依赖项

开始探索 Conan 的强大功能吧！🎉