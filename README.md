# Natural Number Game · Lean 积木工作室

[English](README.en.md) · [在线游戏](https://ai4mathproject.github.io/bricks_nng/) · [Lean4Bricks 引擎](https://github.com/ai4mathproject/lean4bricks)

完整的自然数游戏课程，共 **9 个世界、79 关**。玩家可以用积木、逐行 Lean 或整块 Lean 编写证明；独立的 Lean4Bricks 引擎在浏览器中使用真实 Lean WebAssembly 自动核验。本仓库维护题目、提示、可用积木和课程翻译。

| 世界 | 教程 | 加法 | 乘法 | 幂 | 蕴含 | 高级加法 | 不等式 | 高级乘法 | 算法 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 关卡数 | 8 | 5 | 9 | 10 | 11 | 6 | 11 | 10 | 9 |

## 本地试玩

使用 Node.js 24 或更新版本。

```sh
npm ci
npm start
```

打开 [本地游戏](http://127.0.0.1:4176/)。第一次构建会下载并校验 Wasm 编译器和核心库；随后会复用已有资源。若需要另一端口，可执行 `PORT=4200 npm start`。

## 修改课程

1. 从 [course/levels.js](course/levels.js) 开始。教程世界直接在此定义，加法和乘法分别位于 [addition.js](course/addition.js) 和 [multiplication.js](course/multiplication.js)。后六个世界布置在 [nng-middle](course/nng-middle/) 和 [nng-late](course/nng-late/)。
2. 例如修改第 2 关时，找到 `tutorial-2` 的 `theoremHeader`、工具箱 `blocks`、提示 `hints` 以及正反样例 `fixtures`。保留已有的关卡 ID，便于旧链接和学习进度继续使用。
3. 原作的多语标题、介绍、参考提示和条目由 [翻译目录](i18n/courses/) 提供。按相应键更新翻译，Lean 变量和定理名保持原样。
4. 运行以下校验。第一项逐关检查清单、积木覆盖和九套翻译；第二项用真正的 Wasm 验证每关可拼出的参考证明和代码正反例。

```sh
npm test
npm run test:wasm
```

中文版中部分引导采用本项目的教学改写。英语是上游原文，德语、法语、意大利语、韩语、葡萄牙语（巴西）、俄语、乌克兰语和中文来自原作翻译。缺少的翻译按字段回退到英语。费马大定理关沿用上游剧情彩蛋，游戏会单独标记剧情完成。

## 静态构建

```sh
npm run build
```

这会将固定版本的引擎、Wasm 资源和本仓库的课程合并为 `dist/`。把生成目录的内容部署到静态站点。线上站点应使用 HTTPS。构建包含 GitHub Pages 的跨源隔离兼容脚本；能配置响应头的主机可直接提供 `Cross-Origin-Opener-Policy: same-origin` 与 `Cross-Origin-Embedder-Policy: require-corp`。课程运行时无需远程 Lean 服务器。

## 来源与许可

关卡按 Kevin Buzzard、Jon Eugster 等作者的 [NNG4](https://github.com/leanprover-community/NNG4/tree/6dfc8b9a46b1e6d7bf928b0e1c8fe86d9f377e37) 正式清单改编。课程代码沿用工作室的 [GPL-3.0](LICENSE)；上游材料保留 [Apache-2.0](course/LICENSE-NNG4) 及[来源与致谢](course/CREDITS.md)。
