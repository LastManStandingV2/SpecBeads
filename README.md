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

This bridge is an **experimental project** exploring how two incredible open-source tools can work together. The concepts here could be applied to **any AI agent** that supports [GitHub Spec Kit](https://github.com/github/spec-kit) — not just Claude Code. 

If you're using Cursor, Copilot, Windsurf, or any of the 15+ supported agents, these ideas can be adapted to your workflow.

---

## 🙏 Standing on the Shoulders of Giants

This project would not be possible without two **outstanding open-source projects**:

<table>
<tr>
<td width="50%" valign="top">

### 🌱 [GitHub Spec Kit](https://github.com/github/spec-kit)
*The Brain — Planning & Principles*

An **official GitHub project** that pioneered *Spec-Driven Development* — the idea that specifications should be executable, not just documentation.

**What makes it awesome:**
- 📋 **Spec-first** — Focus on *what* and *why* before *how*
- ⚖️ **Constitution management** — Define project principles once
- 🔄 **Multi-step refinement** — Not one-shot code generation
- 🤖 **Agent agnostic** — Works with 15+ AI agents
- 🚀 **90+ releases** — Active development by GitHub

</td>
<td width="50%" valign="top">

### 🔗 [Beads](https://github.com/steveyegge/beads) by Steve Yegge
*The Memory — Execution & Tracking*

A **game-changing memory system** for coding agents that solves the context amnesia problem once and for all.

**What makes it awesome:**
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
- **The Bridge** provides *bidirectional sync* — keeping both in harmony

```mermaid
flowchart LR
    subgraph SPECKIT["🌱 SPEC KIT"]
        direction TB
        SPEC["spec.md"]
        PLAN["plan.md"]
        TASKS["tasks.md"]
    end

    subgraph BRIDGE["🌉 BRIDGE"]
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

> **🔄 Bidirectional Sync**: The bridge maintains a two-way mapping. Create issues from tasks, OR sync completed Beads issues back to update tasks.md. Run `/speckit.taskstobeads` anytime to reconcile both directions.

---

## Why Build This Bridge?

| Gap | Bridge Solution |
|-----|-----------------|
| **Spec Kit lacks execution tracking** | `taskstobeads` converts tasks → Beads issues with dependency mapping |
| **Beads lacks specification context** | `implementwithbeads` loads spec/plan/constitution before implementing |
| **Neither enforces project principles** | Constitutional compliance checks run after each task |
| **No connection between planning and execution** | `.beads-mapping.json` maintains bidirectional task ↔ issue relationships |

---

## Prerequisites

### 1. Claude Code (or your preferred AI agent)

```bash
npm install -g @anthropic-ai/claude-code
```
*Or use any of the [15+ supported agents](https://github.com/github/spec-kit#-supported-ai-agents)*

### 2. GitHub Spec Kit

```bash
# Install specify CLI
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git

# Initialize in your project
specify init . --ai claude
```

### 3. Beads

```bash
# Quick install (macOS / Linux)
curl -fsSL https://raw.githubusercontent.com/steveyegge/beads/main/scripts/install.sh | bash

# Initialize in your project
bd init
```

---

## Installation

```bash
# Copy bridge commands to your project
cp .claude/commands/speckit.*.md /your/project/.claude/commands/

# Copy constitution template (optional)
cp .specify/memory/constitution.md /your/project/.specify/memory/
```

**Restart your AI agent** to load the new commands.

---

## Quick Start

```bash
# 1. Create specification (Spec Kit)
/speckit.specify "Add user authentication with OAuth2"

# 2. Generate plan (Spec Kit)
/speckit.plan

# 3. Break into tasks (Spec Kit)
/speckit.tasks

# 4. Convert to Beads issues (The Bridge!)
/speckit.taskstobeads

# 5. Implement with constitutional compliance (The Bridge!)
/speckit.implementwithbeads
```

---

## Available Commands

| Command | Description |
|---------|-------------|
| `/speckit.taskstobeads` | Convert tasks.md ↔ Beads issues (bidirectional sync) |
| `/speckit.implementwithbeads` | Implement next ready task with constitutional compliance |

---

## Project Structure

```
your-project/
├── .specify/
│   └── memory/
│       └── constitution.md      # Your project principles
├── .claude/commands/
│   ├── speckit.taskstobeads.md        # Bridge: tasks ↔ issues
│   └── speckit.implementwithbeads.md  # Bridge: implement with compliance
├── .beads/
│   └── issues.jsonl             # Beads database (git-tracked)
└── specs/
    └── [feature-name]/
        ├── spec.md              # From Spec Kit
        ├── plan.md              # From Spec Kit
        ├── tasks.md             # From Spec Kit
        └── .beads-mapping.json  # Bridge: task ↔ issue mapping
```

---

## Contributing

This is an experiment! If you have ideas for improving the bridge or want to adapt it for other AI agents, contributions are welcome.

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
