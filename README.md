# bl-chat-plugin - TRSS-Yunzai 智能对话插件

<div align="center">

![Version](https://img.shields.io/badge/version-0.2.0-blue.svg)
![Node](https://img.shields.io/badge/node-%3E%3D18.0.0-brightgreen.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux-lightgrey.svg)

**为 TRSS-Yunzai + NapCatQQ 打造的 AI 对话插件**

支持 AI 对话 · 工具调用 · 图片理解 · 图片生成 · 表情包管理 · 记忆系统

[快速开始](#-快速开始) · [功能特性](#-功能特性) · [使用文档](#-使用文档) · [常见问题](#-常见问题)

</div>

---

## 📦 一键部署 (Windows)

**最简单的方式**：下载 [最新版本](../../releases/latest)，解压后双击 一键部署.bat

`ash
# 1. 下载 bl-chat-plugin-v0.2.0-release.zip
# 2. 解压到任意目录
# 3. 右键 "一键部署.bat" → "以管理员身份运行"
# 4. 按提示填写 API Keys
# 5. 双击 "快速启动.bat" 启动 Yunzai
`

**就这么简单！** 脚本会自动处理所有依赖、安装和配置。

---

## ✨ 功能特性

### 🤖 智能对话
- **多模型支持**: 兼容 OpenAI、Claude、Gemini 等主流 AI 模型
- **上下文记忆**: 记住对话历史，支持多轮对话
- **角色扮演**: 自定义 AI 角色和人设

### 🛠️ 工具调用
- **联网搜索**: 实时获取网络信息
- **代码执行**: 安全的代码沙箱环境
- **数据分析**: 图表生成和数据处理

### 🖼️ 多模态能力
- **图片理解**: 发送图片让 AI 分析内容
- **图片生成**: 文字描述生成 AI 绘画
- **图片编辑**: 智能修图和风格转换

### 😄 表情包管理
- **175+ 精选表情包**: 内置丰富的表情资源
- **智能匹配**: AI 自动选择合适的表情回复
- **自定义扩展**: 支持添加自己的表情包

### 🧠 记忆系统
- **长期记忆**: 记住重要信息和用户偏好
- **向量检索**: 基于语义的智能记忆召回
- **记忆管理**: 查看、编辑、删除记忆内容

---

## 🚀 快速开始

### 前置要求

- **Node.js**: >= 18.0.0 ([下载地址](https://nodejs.org/))
- **TRSS-Yunzai**: 已安装并运行 ([项目地址](https://gitee.com/TimeRainStarSky/Yunzai))
- **NapCatQQ**: 配置完成的 QQ 机器人
- **API Keys**: 至少需要一个 AI 服务商的 API Key

### 安装步骤

#### 方法一：一键部署 (推荐 Windows 用户)

1. 下载 [最新 Release](../../releases/latest)
2. 解压到任意目录
3. 右键 一键部署.bat → 以管理员身份运行
4. 按提示操作即可

#### 方法二：手动安装

`ash
# 1. 进入 Yunzai 插件目录
cd /path/to/Yunzai/plugins

# 2. 克隆项目
git clone https://github.com/你的用户名/bl-chat-plugin.git

# 3. 安装依赖
cd bl-chat-plugin
pnpm install

# 4. 配置 API Keys
cp config_default/message.yaml config/message.yaml
# 编辑 config/message.yaml 填写你的 API Keys

# 5. 重启 Yunzai
`

### 配置 API Keys

编辑 config/message.yaml：

`yaml
# 必需配置 (至少需要这两个)
chatAiConfig:
  chatApiKey: "你的API密钥"        # 主对话模型

toolsAiConfig:
  toolsAiApikey: "你的API密钥"     # 工具调用模型

# 可选配置 (建议配置以获得完整功能)
visionAiConfig:
  visionApiKey: "你的API密钥"      # 图片理解

imageEditAiConfig:
  imageEditApiKey: "你的API密钥"   # 图片生成

embeddingAiConfig:
  embeddingApiKey: "你的API密钥"   # 记忆系统
`

---

## 📖 使用文档

### 基础命令

`ash
#哈基米帮助           # 查看所有命令
@机器人 你的消息      # AI 对话 (需要 @ 机器人)
哈基米 你的消息       # 快捷对话 (无需 @)
`

### 图片相关

`ash
# 发送图片 + 文字让 AI 分析
[发送图片] 这是什么？

# 生成图片
哈基米画图 一只可爱的猫咪

# 编辑图片
[发送图片] 把这张图改成水彩画风格
`

### 记忆管理

`ash
#记住 明天要开会           # 让 AI 记住信息
#回忆 开会                 # 回忆相关记忆
#忘记 开会                 # 删除相关记忆
#所有记忆                  # 查看所有记忆
`

### 表情包

`ash
#表情包列表                # 查看所有表情包
#搜索表情 关键词           # 搜索表情包
#添加表情包                # 添加新表情包
`

---

## 🛠️ 配置说明

### 模型配置

支持多种 AI 服务商：

| 服务商 | 推荐模型 | 获取 API Key |
|--------|---------|-------------|
| OpenAI | gpt-4-turbo, gpt-3.5-turbo | [platform.openai.com](https://platform.openai.com/) |
| Claude | claude-3-opus, claude-3-sonnet | [console.anthropic.com](https://console.anthropic.com/) |
| Gemini | gemini-pro | [makersuite.google.com](https://makersuite.google.com/) |
| 国内服务商 | 各种兼容模型 | 参考服务商文档 |

### 高级配置

`yaml
# 对话设置
chatAiConfig:
  temperature: 0.7          # 创造性 (0-1)
  maxTokens: 2000          # 最大回复长度
  systemPrompt: "你是..."  # 自定义角色设定

# 工具开关
toolsConfig:
  enableSearch: true       # 启用联网搜索
  enableCodeExec: true     # 启用代码执行
  enableImageGen: true     # 启用图片生成

# 记忆设置
memoryConfig:
  maxMemories: 1000        # 最大记忆数量
  autoSave: true          # 自动保存记忆
`

---

## 🎯 使用场景

### 💬 日常聊天
- 闲聊、讲笑话、陪伴
- 知识问答、学习辅助
- 情感支持、心理疏导

### 📊 实用工具
- 实时新闻查询
- 天气预报、翻译
- 代码编写、调试

### 🎨 创意创作
- AI 绘画、头像生成
- 文案创作、文章改写
- 创意点子、头脑风暴

### 🤝 群聊互动
- 自动回复群消息
- 表情包斗图
- 群管理助手

---

## ⚙️ 常见问题

### Q: 部署后机器人没反应？

**A**: 检查以下几点：
1. 确认 API Keys 已正确填写
2. 运行 check-config.ps1 验证配置
3. 查看 Yunzai 日志：[Yunzai目录]\logs
4. 确保 NapCat 已连接成功

### Q: 提示 "API Key 无效"？

**A**: 
- 检查 API Key 是否正确复制（注意空格）
- 确认 API Key 有足够的额度
- 某些服务商需要绑定付款方式才能使用

### Q: 图片功能不可用？

**A**:
- 需要单独配置 isionApiKey 和 imageEditApiKey
- 确认你的模型支持图片功能（如 GPT-4 Vision）

### Q: 如何更新插件？

**A**:
`ash
cd [Yunzai目录]/plugins/bl-chat-plugin
git pull
pnpm install
# 重启 Yunzai
`

### Q: 内存占用太高？

**A**:
- 调整 maxMemories 减少记忆数量
- 定期清理 #清空记忆
- 限制单次回复长度 maxTokens

---

## 🔧 开发文档

### 项目结构

`
bl-chat-plugin/
├── apps/                    # 应用入口
├── model/                   # 数据模型
├── components/              # 核心组件
├── config/                  # 配置文件
├── config_default/          # 默认配置模板
├── database/                # 数据库文件
│   ├── emoji-packs.ndjson  # 表情包索引
│   └── emoji_files/        # 表情包文件
├── resources/               # 资源文件
└── utils/                   # 工具函数
`

### 二次开发

`javascript
// 添加自定义工具
import { Tool } from './components/Tool.js'

class MyCustomTool extends Tool {
  async execute(params) {
    // 你的工具逻辑
  }
}
`

### 贡献指南

欢迎提交 PR！贡献前请：
1. Fork 本项目
2. 创建特性分支：git checkout -b feature/AmazingFeature
3. 提交改动：git commit -m 'Add some AmazingFeature'
4. 推送分支：git push origin feature/AmazingFeature
5. 提交 Pull Request

---

## 📝 更新日志

### v0.2.0 (2026-08-27)
- ✨ 新增一键部署工具 (Windows)
- ✨ 新增快速启动脚本
- ✨ 新增配置检查工具
- 🐛 修复记忆系统偶发性错误
- 📦 内置 175+ 表情包资源
- 📖 完善部署文档

### v0.1.x
- 🎉 初始版本发布
- ✨ 基础对话功能
- ✨ 工具调用支持
- ✨ 图片理解和生成

[查看完整更新日志](CHANGELOG.md)

---

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

---

## 🙏 致谢

- [TRSS-Yunzai](https://gitee.com/TimeRainStarSky/Yunzai) - 强大的 QQ 机器人框架
- [NapCatQQ](https://github.com/NapNeko/NapCatQQ) - 现代化的 QQ 协议实现
- 所有贡献者和用户的支持 ❤️

---

## 💬 交流群

遇到问题或有建议？加入我们：

- QQ 群：[待补充]
- GitHub Issues: [提交问题](../../issues)
- GitHub Discussions: [参与讨论](../../discussions)

---

<div align="center">

**如果这个项目对你有帮助，请给一个 ⭐ Star！**

Made with ❤️ by [你的名字]

</div>
