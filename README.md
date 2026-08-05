# NVIDIA DGX Spark 学习资料（含 0 基础保姆级）

**在线阅读：** https://ywyai.github.io/dgx-spark-manufacturing-guide/

**仓库：** https://github.com/YwYAI/dgx-spark-manufacturing-guide

> GitHub Pages 在国内可能打不开。国内优先试 **Gitee Pages**（免费、步骤少），要更稳再上 **阿里云 OSS + CDN**。

## 国内访问：Gitee Pages（推荐先做）

比阿里云省事：不用买 OSS/CDN，国内一般能打开。注意三点：

1. Gitee 账号需**实名认证**才能开 Pages  
2. 免费版**每次推送后**要到网页点一次「更新」  
3. 仓库需可被访问（建议公开/开源）

本地一键推送（先在网页新建同名空仓库）：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/deploy-gitee-pages.ps1 -UserName 你的Gitee用户名
```

推送成功后打开：`https://gitee.com/你的用户名/dgx-spark-manufacturing-guide/pages`  
选分支 `main`、目录 `/`，点「启动」。站点形如：

`https://你的用户名.gitee.io/dgx-spark-manufacturing-guide/`

## 国内 CDN（阿里云 OSS，要更稳再用）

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
2. **知识库试点**：`rag-productivity-tutorial.html`（14 天计划、考题、给同事用）
3. **建立全貌**：`index.html`（可选查阅）
4. **企业上线**：`enterprise.html`（试点成功后再学）

## 文件一览

| 文件 | 说明 |
|------|------|
| `zero-basis-full-guide.html` | 保姆级总教程：生词表、逐步点击、界面图、验收、急救、彻底重来 |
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
