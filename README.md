# NVIDIA DGX Spark 学习资料（含 0 基础保姆级）

**在线阅读：** https://ywyai.github.io/dgx-spark-manufacturing-guide/

**仓库：** https://github.com/YwYAI/dgx-spark-manufacturing-guide

> GitHub Pages 在国内可能打不开。**Gitee Pages 已于 2024 年下线，不能再用来托管网站。**  
> 国内稳定访问请用 **阿里云 OSS + CDN**（见下方）。Gitee 仅适合做代码镜像。

## Gitee 代码镜像（已导入，但不是网站）

代码已同步到：https://gitee.com/wenyaoyang/dgx-spark-guide  

这只是仓库镜像，**不能**像 GitHub Pages 那样用 `*.gitee.io` 打开教程。服务菜单里也没有 Pages 入口（功能已下线）。

## 国内 CDN（阿里云 OSS，推荐）

本机准备好阿里云 AccessKey 后，一键上传：

1. 控制台创建 Bucket（公共读），开启静态页面：默认首页 `index.html`
2. 复制 `deploy/aliyun.env.example` → `deploy/aliyun.env`，填入密钥与 Bucket
3. 在仓库根目录执行：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/deploy-aliyun-oss.ps1
```

4. （推荐）CDN 控制台添加加速域名，源站选该 OSS Bucket；国内自定义域名需已 ICP 备案

密钥只放在本地 `deploy/aliyun.env`，已加入 `.gitignore`，不要提交到 Git。

## 你应该先打开哪个？

| 你是谁 | 打开这个 |
|--------|----------|
| **完全 0 基础 / 非专业** | [`zero-basis-full-guide.html`](zero-basis-full-guide.html) **← 从这里开始**，并打印一份 [`checklist-print.html`](checklist-print.html) |
| **经常出差、Spark 在办公室** | [`remote-ssh-travel-guide.html`](remote-ssh-travel-guide.html)（Tailscale + SSH，勿裸露公网 22 端口） |
| **要给同事/朋友开 SSH** | [`share-ssh-access-guide.html`](share-ssh-access-guide.html)（一人一账号一钥匙；多数人其实只需 WebUI） |
| 要做企业最常用的知识库问答 | [`rag-productivity-tutorial.html`](rag-productivity-tutorial.html) |
| 想查总览、软件清单 | [`index.html`](index.html) |
| 要正式上线（权限/监控） | [`enterprise.html`](enterprise.html)（先完成上面两份） |
| **IT / 管理员** | [`images/README.md`](images/README.md) — 拍 5 张真截图，教程会自动替换示意图 |

## 关于教程里的配图

教程中的界面图目前是**手绘 SVG 线框示意图**，图下方带紫色「示意图（非截图）」标签。
编写时没有实机可拍，用 AI 生成假界面会误导 0 基础读者去找不存在的按钮，因此选择了诚实的示意图。

**换成真截图很简单**：按 [`images/README.md`](images/README.md) 的清单拍 5 张 PNG 放进 `images/` 目录，
文件名对上即可。教程网页会自动用真图替换示意图，标签也变成绿色的「真实截图」，
**不需要改任何代码**，刷新浏览器就生效。这件事做一次，全公司受益。

## 怎么打开

在文件夹中**双击**对应的 `.html` 文件，用 Chrome / Edge 打开即可，不需要安装网站服务。

路径通常是：

`C:\Users\wenya\Projects\dgx-spark-manufacturing-guide\`

## 0 基础学习顺序（请照做）

1. **七天上手**：`zero-basis-full-guide.html`（复制命令、装聊天网页、问自己的文件）
2. **出差远程**（机器在办公室）：`remote-ssh-travel-guide.html`
3. **给同事开 SSH**（确实需要终端时）：`share-ssh-access-guide.html`
4. **知识库试点**：`rag-productivity-tutorial.html`（14 天计划、考题、给同事用）
5. **建立全貌**：`index.html`（可选查阅）
6. **企业上线**：`enterprise.html`（试点成功后再学）

## 文件一览

| 文件 | 说明 |
|------|------|
| `zero-basis-full-guide.html` | 保姆级总教程：生词表、逐步点击、界面图、验收、急救、彻底重来 |
| `remote-ssh-travel-guide.html` | **出差远程**：Tailscale + SSH 密钥、网页隧道、tmux、安全与急救 |
| `share-ssh-access-guide.html` | **给同事/朋友开 SSH**：独立账号、邀请/分享、公钥、权限与收回 |
| `checklist-print.html` | **A4 两页纸质检查表**，浏览器打开点「打印」即可，贴在机器旁逐天打勾 |
| `rag-productivity-tutorial.html` | 最高频生产力（内部知识库）保姆级专题 |
| `index.html` | 总览、硬件、软件、场景地图、128GB 内存粗算表 |
| `enterprise.html` | 企业级：ACL、网关、SLO、MLOps |
| `reliability-audit.html` | **可靠性核查报告**（哪些可信、哪些需降调、还缺什么） |
| `images/README.md` | 给 IT 的截图任务清单 |
| `README.md` | 本说明 |

## 官方参考

- https://build.nvidia.com/spark
- https://github.com/NVIDIA/dgx-spark-playbooks

资料日期：2026-08-05
