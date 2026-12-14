# AI Software Engineering Skill（普通人也能用 AI 搭自己的“软件工程”）

一套把**真实软件工程实战经验**提炼给编程 AI 执行的中文 Agent Skill，适用于 **Codex、Claude Code、Antigravity、Cursor、OpenCode** 等主流 AI 编程工具。

> 写代码 AI 肯定比你快，但**定架子、管需求、清旧债留退路、逼自测、隔开真数据**这些规矩，需要通过 Skill 固定下来。规矩立住了，剩下的脏活累活都可以交给 AI 干。

---

## 解决什么痛点？

很多非开发者或独立开发者用 AI 写软件，经常会撞上同一套死循环：
1. **前十分钟很爽，两周后被迫重来**：上来就让 AI 写代码，没定清用途与架构，想跨设备同步或加复杂功能时底座彻底撑不住；
2. **加到第五个功能开始修 A 坏 B**：AI 爱在旧代码上硬叠补丁、不删废代码，同一个功能留两套逻辑，最后连 AI 自己都改错文件；
3. **上下文改乱后死磕越改越歪**：没用 Git 留节点，坏了还和 AI 来回死磕十轮；
4. **AI 嘴上说“已经修好了”，一用就崩**：输个空值、连点两次、刷新一下页面就报错，甚至把老功能改坏；
5. **改代码手滑毁掉真数据**：平时折腾代码直接连着真库，或者没做安全自检就挂到公网。

本 Skill 把上述坑全部拆成 **AI 可直接执行的硬规程与文档模板**，你只需要说清业务想法与最终拍板，工程纪律由 AI 替你守住。

---

## 目录结构（渐进式披露，不撑爆上下文）

```text
skills/ai-software-engineering/
├── SKILL.md                             # 核心工程主规程（6 大阶段 + 防过度设计分级）
└── references/
    ├── architecture-and-data.md         # 架构选型清单、单一真相源、快修 vs 重构信号、跨层排坑
    ├── testing-and-safety.md            # 证据分层表、边界测试清单、真假数据隔离与公网上线自检
    └── templates.md                     # 开箱模板：DESIGN.md / REQUIREMENTS.md / CHECKLIST.md / ADR
```

### 核心包含 6 个工程环节
1. **按需分级与快慢车道，拒绝过度设计**：区分「L1 一次性脚本 / L2 长期自用软件（小修快车道 vs 大改完整流程）/ L3 公网商用软件」，不拿重流程折腾小改动。
2. **先定架子再动工**：你只需说清三句人话（给谁用、在哪用、主要干啥），AI 负责出技术选型与 A/B 选择题给你拍板，落盘 `docs/DESIGN.md` 再写第一行代码。
3. **需求清单驱动迭代**：维护 `docs/REQUIREMENTS.md`，新想法先记账写清验收标准，再单条开独立对话实现验收，不在聊天框里东一榔头西一棒槌。
4. **4 条防屎山红线 + 清旧代码 + Git 两轮回退**：撞到双轨双写、散弹修改、大泥球膨胀等量化红线即停手评审重构；改完顺手删废代码；AI 自动用 Git 存档，连续两轮修不好立即回退。
5. **独立测试环境 + 实测证据 + 双 AI 交叉挑刺**：一开始就由 AI 搭套放假数据的独立测试环境（目录或本地测试库），动真数据前先备份；按 `docs/CHECKLIST.md` 真跑主路径、异常边界、宽窄屏界面与老功能回归，大改动可选用第二模型或干净新会话做只读交叉 Review。
6. **把经验沉淀回项目规则**：踩过的新坑和稳定约定反写进项目 `AGENTS.md` / `CLAUDE.md`，新对话或换模型也能稳稳接续。

---

## 安装方式

### 方式一：一键克隆并复制到你的 AI 客户端技能目录

```bash
git clone https://github.com/anyaloom/ai-software-engineering-skill.git
cd ai-software-engineering-skill
```

按你使用的工具执行对应命令即可：

#### Codex
```bash
mkdir -p ~/.codex/skills
cp -R skills/ai-software-engineering ~/.codex/skills/
```

#### Claude Code（全局或仅当前项目）
```bash
# 全局生效
mkdir -p ~/.claude/skills
cp -R skills/ai-software-engineering ~/.claude/skills/

# 或仅在当前项目生效
mkdir -p .claude/skills
cp -R skills/ai-software-engineering .claude/skills/
```

#### Antigravity / Cursor / OpenCode 等支持通用 Skill 目录的客户端
将 `skills/ai-software-engineering` 文件夹整个复制到对应工具的 `skills/` 目录（或当前项目的 `.agents/skills/` / `.cursor/skills/`）中即可自动发现。

### 方式二：仅在单个项目里临时试用（零配置）
直接把 [`skills/ai-software-engineering/SKILL.md`](skills/ai-software-engineering/SKILL.md) 的内容放进你项目根目录的 `AGENTS.md` 或 `CLAUDE.md` 中即可生效。

---

## 装完后，开工第一句怎么跟 AI 说？

### 开一个全新软件项目
> “请先启用 `ai-software-engineering` 技能。我想做一个【写你的用途，例如：个人记账小工具】，目前只给我自己用，但以后希望手机和电脑都能同步看，账目数据不能丢。**先别写代码**，按规程先给我设计方案、列出需要我拍板的选择题，敲定后帮我初始化 `docs/DESIGN.md`、`docs/REQUIREMENTS.md` 和 `docs/CHECKLIST.md` 再开工。”

### 给已有项目加新功能或修 Bug
> “请遵循 `ai-software-engineering` 技能。先读一下 `docs/DESIGN.md` 和 `docs/REQUIREMENTS.md`。我想加一个新需求：【描述你想要的效果】，先帮我登记到需求清单里并确认验收标准，再在独立 Git 分支里用假数据完成开发和自测。”

---

## License

本项目采用 [MIT License](LICENSE)，欢迎自由使用、修改与分享。
