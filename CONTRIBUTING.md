# 贡献指南

感谢你考虑为 bl-chat-plugin 做出贡献！🎉

## 如何贡献

### 报告 Bug

如果你发现了 Bug，请：

1. 检查 [Issues](../../issues) 确认问题是否已被报告
2. 如果没有，创建新 Issue，包含：
   - 清晰的标题和描述
   - 复现步骤
   - 预期行为和实际行为
   - 环境信息（Node.js 版本、操作系统等）
   - 相关日志或截图

### 提出新功能

如果你有新功能建议：

1. 先在 [Discussions](../../discussions) 中讨论想法
2. 获得认可后创建 Feature Request Issue
3. 详细描述功能的用途和实现方案

### 提交代码

#### 开发流程

1. **Fork 项目**
   `ash
   # 在 GitHub 上点击 Fork
   `

2. **克隆到本地**
   `ash
   git clone https://github.com/你的用户名/bl-chat-plugin.git
   cd bl-chat-plugin
   `

3. **创建特性分支**
   `ash
   git checkout -b feature/amazing-feature
   # 或
   git checkout -b fix/bug-description
   `

4. **安装依赖**
   `ash
   pnpm install
   `

5. **进行开发**
   - 遵循项目代码风格
   - 编写清晰的提交信息
   - 添加必要的注释和文档

6. **测试你的更改**
   `ash
   # 在实际环境中测试
   # 确保没有破坏现有功能
   `

7. **提交更改**
   `ash
   git add .
   git commit -m "feat: 添加了某某功能"
   # 或
   git commit -m "fix: 修复了某某问题"
   `

8. **推送到 GitHub**
   `ash
   git push origin feature/amazing-feature
   `

9. **创建 Pull Request**
   - 在 GitHub 上创建 PR
   - 填写详细的 PR 描述
   - 关联相关的 Issue

#### 提交信息规范

使用语义化的提交信息：

- eat: 新功能
- ix: Bug 修复
- docs: 文档更新
- style: 代码格式调整
- efactor: 重构代码
- 	est: 测试相关
- chore: 构建或辅助工具变动

示例：
`
feat: 添加图片批量处理功能

- 支持一次处理多张图片
- 添加进度显示
- 优化内存占用

Closes #123
`

#### 代码规范

- 使用 ES6+ 语法
- 保持代码简洁易读
- 添加必要的注释
- 遵循现有项目结构
- 避免引入不必要的依赖

#### 文档规范

如果你的更改影响到用户使用：

- 更新 README.md
- 更新相关的文档文件
- 在 CHANGELOG.md 中记录变更

### Pull Request 检查清单

提交 PR 前请确认：

- [ ] 代码已在本地测试通过
- [ ] 提交信息清晰且符合规范
- [ ] 已更新相关文档
- [ ] 没有引入新的 Warning 或 Error
- [ ] PR 描述清楚说明了更改内容
- [ ] 已关联相关 Issue

## 开发环境设置

### 前置要求

- Node.js >= 18.0.0
- pnpm >= 8.0.0
- TRSS-Yunzai（用于测试）

### 项目结构

`
bl-chat-plugin/
├── apps/              # 应用入口和命令处理
├── model/             # 数据模型定义
├── components/        # 核心组件（AI、工具、记忆等）
├── config/            # 用户配置（不提交）
├── config_default/    # 默认配置模板
├── database/          # 数据存储
├── resources/         # 静态资源
└── utils/             # 工具函数
`

### 调试技巧

1. **查看日志**
   `ash
   # Yunzai 日志位置
   tail -f [Yunzai目录]/logs/[日期].log
   `

2. **开启详细日志**
   `yaml
   # config/message.yaml
   debug: true
   `

3. **使用调试工具**
   `javascript
   console.log('[DEBUG]', 变量)
   `

## 行为准则

### 我们的承诺

为了营造开放和友好的环境，我们承诺：

- 使用友好和包容的语言
- 尊重不同的观点和经验
- 接受建设性的批评
- 关注对社区最有利的事情
- 对其他社区成员表示同理心

### 不可接受的行为

- 使用性化的语言或图像
- 人身攻击或政治攻击
- 公开或私下的骚扰
- 未经许可发布他人的私人信息
- 其他不道德或不专业的行为

## 社区

- **QQ 群**: [待补充]
- **GitHub Issues**: 报告问题和建议
- **GitHub Discussions**: 讨论想法和交流

## 许可证

提交贡献即表示你同意将你的代码以 MIT 许可证发布。

---

**再次感谢你的贡献！** ❤️

有问题？随时在 Issues 或 Discussions 中提问。
