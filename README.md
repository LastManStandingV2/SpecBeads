# SpecBeads

<p align="center">
  <img src="images/bridge.jpg" alt="SpecBeads" width="100%"/>
</p>

<p align="center">
  <strong>Connecting specification-driven development with agent memory</strong>
</p>

<p align="center">
  <a href="https://github.com/github/spec-kit"><img src="https://img.shields.io/badge/Spec%20Kit-GitHub-blue?style=flat-square&logo=github" alt="Spec Kit"/></a>
  <a href="https://github.com/steveyegge/beads"><img src="https://img.shields.io/badge/Beads-steveyegge-orange?style=flat-square&logo=git" alt="Beads"/></a>
  <img src="https://img.shields.io/badge/Status-Experimental-yellow?style=flat-square" alt="Experimental"/>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT License"/></a>
</p>

<p align="center">
  <a href="https://github.com/github/spec-kit"><img src="images/specify.webp" alt="Spec Kit" height="60"/></a>
  &nbsp;&nbsp;&nbsp;&nbsp;⟷&nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://github.com/steveyegge/beads"><img src="images/beads.jpg" alt="Beads" height="60"/></a>
</p>

---

## 🧪 This is an Experiment

This is an **experimental project** exploring how two incredible open-source tools can work together. The concepts here could be applied to **any AI agent** that supports [GitHub Spec Kit](https://github.com/github/spec-kit) — not just Claude Code.

---

## 🙏 Standing on the Shoulders of Giants

<table>
<tr>
<td width="50%" valign="top">

### 🌱 [GitHub Spec Kit](https://github.com/github/spec-kit)
*The Brain — Planning & Principles*

- 📋 **Spec-first** — Focus on *what* and *why* before *how*
- ⚖️ **Constitution management** — Define project principles once
- 🔄 **Multi-step refinement** — Not one-shot code generation
- 🤖 **Agent agnostic** — Works with 15+ AI agents
- 🚀 **90+ releases** — Active development by GitHub

</td>
<td width="50%" valign="top">

### 🔗 [Beads](https://github.com/steveyegge/beads) by Steve Yegge
*The Memory — Execution & Tracking*

- 🧠 **Agent memory** — No more forgotten context between sessions
- 🔗 **4 dependency types** — blocks, related, parent-child, discovered-from
- ⚡ **Ready work detection** — `bd ready` finds unblocked tasks
- 📦 **Git-distributed** — No server needed, syncs via git
- 🛡️ **Multi-agent safe** — Hash-based IDs prevent merge conflicts

</td>
</tr>
</table>

---

## What is SpecBeads?

SpecBeads is a **thin orchestration layer** that connects these two tools:

- **Spec Kit** provides the *planning* — specs, plans, tasks, and constitutional principles
- **Beads** provides the *execution* — issue tracking, dependencies, and agent memory
- **SpecBeads** provides *bidirectional sync* — keeping both in harmony

```mermaid
flowchart LR
    subgraph SPECKIT["🌱 SPEC KIT"]
        direction TB
        SPEC["spec.md"]
        PLAN["plan.md"]
        TASKS["tasks.md"]
    end

    subgraph BRIDGE["🌉 SPECBEADS"]
        direction TB
        SYNC["Bidirectional Sync"]
        MAP[".beads-mapping.json"]
        CONST["constitution.md"]
    end

    subgraph BEADS["🔗 BEADS"]
        direction TB
        ISSUES["issues.jsonl"]
        READY["bd ready"]
        CLOSE["bd close"]
    end

    TASKS <-->|"/speckit.taskstobeads"| SYNC
    SYNC <--> MAP
    MAP <-->|"Task ↔ Issue IDs"| ISSUES
    CONST -->|"Enforces principles"| IMPL
    READY --> IMPL["/speckit.implementwithbeads"]
    IMPL --> CLOSE
    CLOSE -->|"Status sync"| SYNC

    style BRIDGE fill:#2d4a22,stroke:#4ade80,stroke-width:2px
    style SPECKIT fill:#1e3a5f,stroke:#60a5fa,stroke-width:2px
    style BEADS fill:#5c2d1a,stroke:#fb923c,stroke-width:2px
```

> **🔄 Bidirectional Sync**: Create issues from tasks, OR sync completed Beads issues back to update tasks.md. Run `/speckit.taskstobeads` anytime to reconcile both directions.

---

## Why Build This?

| Gap | SpecBeads Solution |
|-----|-----------------|
| **Spec Kit lacks execution tracking** | `taskstobeads` converts tasks → Beads issues |
| **Beads lacks specification context** | `implementwithbeads` loads spec/plan/constitution |
| **Neither enforces project principles** | Constitutional compliance checks after each task |
| **Disconnected planning and execution** | `taskstobeads` provides bidirectional task ↔ issue sync |

---

## Prerequisites

### 1. Claude Code (or your preferred AI agent)

```bash
npm install -g @anthropic-ai/claude-code
```
*Or use any [supported agent](https://github.com/github/spec-kit#-supported-ai-agents)*

### 2. GitHub Spec Kit

```bash
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
specify init . --ai claude
```

### 3. Beads

```bash
curl -fsSL https://raw.githubusercontent.com/steveyegge/beads/main/scripts/install.sh | bash
bd init
```

---

## Installation

Copy **all three components** to your project:

### 1. Slash Commands
```bash
cp -r .claude/commands/* /your/project/.claude/commands/
```

### 2. Bash Scripts (Required!)
The commands depend on these automation scripts:
```bash
cp -r .specify/scripts/bash/* /your/project/.specify/scripts/bash/
```

**Scripts included:**
- `check-prerequisites.sh` — Validates feature directory and tasks.md
- `startup-checks.sh` — Verifies Beads is installed and initialized
- `config-loader.sh` — Loads automation preferences
- `check-constitutional-compliance.sh` — Post-implementation compliance checks
- `detect-already-implemented.sh` — Smart detection of existing implementations
- `common.sh` — Shared utilities

### 3. Constitution Template (Optional)
```bash
cp .specify/memory/constitution.md /your/project/.specify/memory/
```

**Restart your AI agent** to load the new commands.

---

## Quick Start

```bash
# 1. Create specification (Spec Kit)
/speckit.specify "Add user authentication"

# 2. Generate plan (Spec Kit)
/speckit.plan

# 3. Break into tasks (Spec Kit)
/speckit.tasks

# 4. Convert to Beads issues (SpecBeads!)
/speckit.taskstobeads

# 5. Implement with compliance (SpecBeads!)
/speckit.implementwithbeads
```

---

## Commands

| Command | Description |
|---------|-------------|
| `/speckit.taskstobeads` | Convert tasks.md ↔ Beads issues (bidirectional) |
| `/speckit.implementwithbeads` | Implement next ready task with constitutional compliance |

---

## Project Structure

```
your-project/
├── .specify/
│   ├── memory/
│   │   └── constitution.md          # Project principles
│   └── scripts/bash/                 # SpecBeads automation scripts
│       ├── check-prerequisites.sh
│       ├── startup-checks.sh
│       ├── config-loader.sh
│       ├── check-constitutional-compliance.sh
│       ├── detect-already-implemented.sh
│       └── common.sh
├── .claude/commands/
│   ├── speckit.taskstobeads.md       # Tasks ↔ Beads sync
│   └── speckit.implementwithbeads.md # Implement with compliance
├── .beads/
│   └── issues.jsonl                  # Beads database
└── specs/[feature]/
    ├── spec.md
    ├── plan.md
    ├── tasks.md
    └── .beads-mapping.json           # Task ↔ Issue mapping
```

---

## License

MIT License — see [LICENSE](LICENSE)

---

<p align="center">
  <strong>Specification-first. Memory-enabled. Constitution-governed.</strong>
</p>

<p align="center">
  <sub>Built with appreciation for <a href="https://github.com/github/spec-kit">Spec Kit</a> and <a href="https://github.com/steveyegge/beads">Beads</a></sub>
</p>
