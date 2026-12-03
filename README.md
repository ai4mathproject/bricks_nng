# Natural Number Game · Lean 积木工作室

[English](README.en.md) · [在线游戏](https://ai4mathproject.github.io/bricks_nng/) · [Lean4Bricks 引擎](https://github.com/ai4mathproject/lean4bricks)

自然数游戏共 **84 关**，包括上游 9 个世界的 79 关和原创「证明工坊」5 关。可以拼积木，也可以逐行或整段编写 Lean 证明。工坊和部分原题通关后可展开「解法对照」，或点「另试一解」保留自己的证明重新尝试。每次修改后，浏览器都会自动用 Lean 检查证明。本仓库维护题目、提示、可用积木和课程翻译。

| 世界 | 教程 | 加法 | 乘法 | 幂 | 蕴含 | 高级加法 | 不等式 | 高级乘法 | 算法 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 关卡数 | 8 | 5 | 9 | 10 | 11 | 6 | 11 | 10 | 9 |

## 本地试玩

构建需要 Node.js 24 或更新版本，以及安装好的 elan。Lake 会按 `lean-toolchain` 使用对应版本的 Lean。在线试玩只需浏览器。

```sh
npm ci
npm start
```

打开 [本地游戏](http://127.0.0.1:4176/)。第一次构建会下载并校验 Wasm 编译器和核心库；随后会复用已有资源。若需要另一端口，可执行 `PORT=4200 npm start`。

## 修改课程

1. 在 [Game/Levels](Game/Levels) 中选择关卡。每关都是一个 Lean 文件。例如，[教程第 2 关](Game/Levels/Tutorial/L02rw.lean) 的 `challenge%` 写着待证命题和参考证明 `rw [h]`。`blocks` 决定能用哪些积木，`hints` 指定提示的时机和位置，`solutions` 编写通关后的解法对照，`tacticExamples` 编写策略执行前后的目标。课程测试用浏览器同款 Lean 核验展示的每条证法和每个示例。
2. 新增关卡时，将它导入所属的[世界](Game/Worlds)，并加入该世界的 `levels`。整个课程和世界先修关系从 [Game/Course.lean](Game/Course.lean) 汇总。修改已有题目时保留关卡 ID，以便玩家继续使用旧网址和草稿。
3. [Game/Library.lean](Game/Library.lean) 声明定理、定义、首次出现的位置和各关的可用清单。[Game/Readings.lean](Game/Readings.lean) 编写数学概念讲解。[Game/Environment.lean](Game/Environment.lean) 组织各关的 Lean 环境，也可以用 `Env.theoremFrom` 在后续关卡中引用前一关的参考证明。原作的译文与校订文本保存在[翻译目录](i18n/courses/)。
4. `npm run course:build` 用 Lean 生成网页所需的课程数据。下面两项检查会自动先导出课程。第一项核对顺序、积木和译本，第二项在各关的真实环境里用浏览器同款 Wasm 核验全部参考解、反例和归纳示例。

```sh
npm test
npm run test:wasm
```

中文版默认显示修订后的讲解、提示和参考资料。可在关卡讲义中对照原作译文。英文沿用原文，其他语言采用原作翻译，缺译处显示英文。费马大定理一关是剧情彩蛋，完成后只记录剧情进度。

## 静态构建

```sh
npm run build
```

这会将固定版本的引擎、Wasm 资源和本仓库的课程合并为 `dist/`。把生成目录的内容部署到静态站点。线上站点应使用 HTTPS。构建包含 GitHub Pages 的跨源隔离兼容脚本；能配置响应头的主机可直接提供 `Cross-Origin-Opener-Policy: same-origin` 与 `Cross-Origin-Embedder-Policy: require-corp`。课程运行时无需远程 Lean 服务器。

## 来源与许可

关卡按 Kevin Buzzard、Jon Eugster 等作者的 [NNG4](https://github.com/leanprover-community/NNG4/tree/6dfc8b9a46b1e6d7bf928b0e1c8fe86d9f377e37) 正式清单改编。课程代码沿用工作室的 [GPL-3.0](LICENSE)；上游材料保留 [Apache-2.0](course/LICENSE-NNG4) 及[来源与致谢](course/CREDITS.md)。
