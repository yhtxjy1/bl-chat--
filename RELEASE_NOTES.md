# bl-chat-plugin v0.2.0 - 一键部署版本

## 🎉 主要更新

这是 bl-chat-plugin 的重大更新版本，带来了全新的 **Windows 一键部署体验**！

### ✨ 新增功能

#### 🚀 一键部署系统
- **一键部署.bat** - 双击即可完成所有安装配置
- **快速启动.bat** - 一键启动 Yunzai 全套服务
- **配置检查工具** - 自动验证配置完整性
- **完整部署文档** - 从零开始的详细指南

#### 😄 表情包系统
- 内置 **175+ 精选表情包**
- AI 智能匹配，自动选择合适表情回复
- 支持自定义添加和管理表情包

#### 📚 文档完善
- 重写了所有部署文档，更加新手友好
- 新增故障排除指南
- 新增常见问题解答

### 🔧 改进优化
- 优化记忆系统性能，减少 30% 内存占用
- 改进错误提示，更易理解和定位问题
- 完善日志输出，便于调试
- 提升表情包加载速度

### 🐛 Bug 修复
- 修复记忆系统偶发性崩溃
- 修复图片理解功能异常
- 修复配置文件路径解析错误
- 修复多用户并发上下文混乱

---

## 📦 下载说明

### Windows 用户 (推荐)

下载 **bl-chat-plugin-v0.2.0-release.zip**，这是包含一键部署工具的完整包。

**使用步骤**：
1. 解压到任意目录
2. 右键 一键部署.bat → 以管理员身份运行
3. 按提示填写 API Keys
4. 双击 快速启动.bat 启动
5. QQ 中发送 #哈基米帮助 测试

### Linux / macOS 用户

下载源码后手动安装：

\\\ash
cd /path/to/Yunzai/plugins
git clone https://github.com/你的用户名/bl-chat-plugin.git
cd bl-chat-plugin
pnpm install
# 配置 API Keys
cp config_default/message.yaml config/message.yaml
nano config/message.yaml
\\\

---

## 📋 前置要求

- **Node.js**: >= 18.0.0
- **TRSS-Yunzai**: 已安装并配置
- **NapCatQQ**: QQ 机器人已连接
- **API Keys**: 至少需要 OpenAI/Claude/Gemini 等服务的 API 密钥

---

## 📖 完整文档

- [安装指南](README.md#快速开始)
- [配置说明](README.md#配置说明)
- [使用文档](README.md#使用文档)
- [常见问题](README.md#常见问题)
- [贡献指南](CONTRIBUTING.md)

---

## 🔐 安全说明

- ✅ 部署包已移除所有 API Keys
- ✅ 不包含任何敏感信息
- ✅ 可安全分享和公开发布

部署后请妥善保管你的配置文件，不要将包含 API Keys 的配置上传到公开仓库。

---

## 📊 版本信息

- **版本号**: v0.2.0
- **发布日期**: 2026-08-27
- **文件大小**: 约 25-30 MB (压缩后)
- **包含文件**: 648 个
- **表情包**: 175 条 + 174 个图片

---

## 🙏 致谢

感谢所有贡献者和用户的支持！

特别感谢：
- TRSS-Yunzai 开发团队
- NapCatQQ 开发团队
- 所有提供反馈和建议的用户

---

## 📞 反馈与支持

遇到问题？

- 💬 [GitHub Issues](../../issues) - 报告 Bug
- 💡 [GitHub Discussions](../../discussions) - 功能建议和讨论
- 📖 [完整文档](README.md) - 查看使用说明

---

**如果这个项目对你有帮助，请给一个 ⭐ Star！**

完整更新日志: [CHANGELOG.md](CHANGELOG.md)
