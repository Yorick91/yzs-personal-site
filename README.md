# YZS Personal Site · GitHub Pages

这是 YZS 个人网站的 GitHub Pages 发布版本。

## 特点

- 保留原个人网站的中文内容、深色视觉风格、项目展示、经历时间线和联系方式。
- 使用原生 HTML、CSS 和 JavaScript，无构建步骤、无服务器依赖。
- 不依赖 Google Fonts 等外部字体资源，降低中国大陆网络环境下的加载失败风险。
- 与原来的 Vercel 项目分离，不修改原站文件和 Vercel 部署配置。

## 发布方式

将本目录中的全部文件放入一个公开仓库（例如 `你的用户名.github.io`），然后在仓库设置中选择 `Settings` → `Pages` → `Deploy from a branch`，选择 `main` 分支和 `/ (root)` 目录。推送到 `main` 分支后，GitHub Pages 会自动发布。

本目录也附带 `.github/workflows/pages.yml`，可用于 Actions 发布。首次使用时，在仓库 `Settings` → `Pages` 中将 Source 设置为 `GitHub Actions`。

## 本地预览

```powershell
python -m http.server 8080
```

然后访问 `http://localhost:8080/`。

## 与原站的关系

原站目录 `C:\Users\13945\yzs-personal-site` 的页面和 Vercel 配置保持不变。本目录只是用于 GitHub Pages 的独立副本。

## 一键发布

修改网站后，双击 publish-yzs.cmd 即可自动提交、推送并发布。

