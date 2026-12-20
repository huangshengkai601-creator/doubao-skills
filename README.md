# 豆包技能包 · 错题本 + 孩子的画变绘本

两个开箱即用的「豆包工作」技能。装上之后不用教它怎么用：拖素材 + 一句话，出成品。

---

## 一句话安装

把下面这句发给你自己的豆包（工作模式），复制即可，不用改：

> 帮我下载 https://github.com/huangshengkai601-creator/doubao-skills/raw/main/doubao-skills.zip ，解压后把里面所有带 SKILL.md 的技能文件夹装进技能库，装完告诉我这两个技能叫什么、怎么触发。

也可以更省事，把仓库地址丢给它：

> 帮我把 GitHub 上的 https://github.com/huangshengkai601-creator/doubao-skills 装进技能库，里面有 doubao-skills.zip，解压后把带 SKILL.md 的文件夹放进 skills 目录。

装完立刻生效，不用重启。技能库目录通常长这样：

```
%LOCALAPPDATA%\Doubao\User Data\Default\.doubao\agent_mode\workspace\.user_skills\
├── cuoti-factory\
└── kids-picture-book\
```

---

## 技能一：错题本工厂 `cuoti-factory`

拖 1–8 张孩子试卷或作业的错题照片进去，说一句 **「做个错题本」**。

它自己会做完这些：

1. 逐张读图，只挑出做错的题（红叉、红圈、扣分、订正痕迹）
2. 逐题写出：题干、孩子当时的答案、正确答案、错因（一句话说清错在哪个动作）
3. 按知识点归类、算占比，排出「最该补的三个地方」
4. 每道题自动配 1–2 道同知识点、同难度的同类练习
5. 调本机 Edge 无头打印，生成 A4 打印版 PDF

PDF 结构：

| 页 | 内容 |
| --- | --- |
| 封面 | 孩子姓名·年级·科目、共几道错题、最该补的三个地方 |
| 诊断页 | 知识点占比表 + 错因速览 + 一句可执行建议 |
| 错题卡 | 一题一页：题目、原答（标红划线）、正确答案、卡在哪儿、同类练习（留白可当场重做） |
| 原题对照 | 每 2 张照片一页，考前翻一遍 |
| 打卡表 | 第 1/2/4/7/14/30 天，遮住答案重做，打勾签字 |

---

## 技能二：孩子的画变绘本 `kids-picture-book`

拖 3–8 张孩子的涂鸦、水彩、蜡笔画进去，说一句 **「把这几张画做成绘本」**。

它自己会做完这些：

1. 逐张读画：认主角、认场景、找出几张画里反复出现的形象
2. 只用画里真实存在的东西编故事，不硬塞城堡和公主
3. 一页一张画、一句话（≤22 字），五岁以下加拟声词
4. 排成一本真绘本 PDF：封面（书名 + 「朵朵 画 · 5 岁」）→ 内页 → 尾页献词

尺寸可切：方形 210×210（默认，最像绘本）/ A5 148×210（好打印）/ 横版 210×148（投屏讲）。
画一律完整显示，**绝不裁切**孩子的作品。

---

## 环境要求

- Windows（技能调用本机 Edge 或 Chrome 的无头打印，Windows 自带 Edge 即可）
- Python 3（不需要装任何第三方库，排版全部走浏览器原生渲染）

所有图片只在本地读取，不上传、不改名、不覆盖原文件。

---

## 手动安装

下载 `doubao-skills.zip`，解压后把 `cuoti-factory`、`kids-picture-book` 两个文件夹复制进技能库目录即可：

```
%LOCALAPPDATA%\Doubao\User Data\Default\.doubao\agent_mode\workspace\.user_skills\
```

---

## 目录结构

```
doubao-skills.zip
├── cuoti-factory/
│   ├── SKILL.md
│   └── scripts/build_book.py
└── kids-picture-book/
    ├── SKILL.md
    └── scripts/build_picture_book.py
```

每个技能都是自包含的：一个 `SKILL.md` 说明怎么用，一个 Python 脚本负责把 JSON 排成 HTML 再打印成 PDF。

## License

MIT
