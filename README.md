# 个人工作台 · Personal Workbench

一个**单文件、零依赖、本地优先**的浏览器工作台。打开一个 HTML 就能用，所有数据存在浏览器 localStorage，不联网、不收集、不上传。

适合作为浏览器主页 / 新标签页 / 独立桌面应用使用。

## 截图

> 暂未上传，欢迎自行启动后预览。
>
> 推荐运行方式：双击 `start-workbench.vbs` 以 Chrome App 模式打开（无地址栏，类原生窗口）。

## 功能

- **侧边栏导航**：默认内置 6 个 AI 工具分类（对话与写作 / 绘图 / 视频 / 音乐 / 编程 / 导航），可增删改、可拖拽排序
- **首页仪表盘**
  - 看板（待办 / 进行中 / 已完成）：本地任务管理，支持拖拽
  - 日历：月份切换、当日高亮
  - 时钟与日期
- **链接管理**
  - 自定义图标（emoji）或自动抓取站点 favicon
  - 浏览器书签 HTML 一键导入（Chrome → 书签管理器 → 导出书签）
  - JSON 导入 / 导出，方便迁移
- **实用工具**（独立页签）
  - 图片 ↔ Base64 互转
  - POST 请求测试器（轻量 Postman 替代）
- **主题**：自动跟随系统，亦可手动切换深 / 浅色
- **响应式**：桌面、平板、手机均可用
- **搜索**：顶部搜索栏可搜本地链接，亦可作为默认搜索引擎入口（默认 Google）

## 技术栈

- 纯 HTML + CSS + 原生 JavaScript（无构建、无打包、无框架）
- 单文件：`index.html`（约 1300 行，含全部样式与逻辑）
- 持久化：`localStorage`
- 图标：[Lucide](https://lucide.dev/) CDN
- 字体：Inter + Noto Sans SC（Google Fonts）

## 快速开始

```bash
git clone https://github.com/<your-account>/personal-workbench.git
cd personal-workbench
```

### 方式一：直接双击

双击 `index.html`，默认浏览器打开即可。

### 方式二：以独立窗口启动（Windows + Chrome）

双击 `start-workbench.vbs`，工作台会以 Chrome `--app` 模式打开，**没有地址栏和标签栏**，体验类似桌面应用。

> 想开机自启？按 `Win+R`，输入 `shell:startup`，回车，把 `start-workbench.vbs` 的快捷方式丢进打开的文件夹即可。

### 方式三：设为浏览器主页 / 新标签页

把克隆后的 `index.html` 完整路径（如 `file:///C:/.../personal-workbench/index.html`）填到浏览器的"启动页"或"主页"设置里。

## 数据安全

- **完全本地**：所有数据存在浏览器的 `localStorage`，不向任何服务器发送
- **唯一外部请求**：站点 favicon 通过 `https://www.google.com/s2/favicons` 获取（可关闭——给链接设置自定义 emoji 即可）
- **备份**：随时通过"管理 → 导出"下载完整 JSON

## 自定义

所有默认数据（分类、链接、设置）都在 `index.html` 顶部的 `default` 对象里，想修改默认内容直接改即可，无需重新构建。

## License

[MIT](LICENSE)
