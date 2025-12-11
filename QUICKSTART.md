# SpecBeads Quick Start

Get started with SpecBeads in 5 minutes.

## Prerequisites

Before using SpecBeads, you need:

1. **Claude Code** (or another AI agent supporting Spec Kit)
   ```bash
   npm install -g @anthropic-ai/claude-code
   ```

2. **GitHub Spec Kit** installed in your project
   ```bash
   uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
   specify init . --ai claude
   ```

3. **Beads** for issue tracking
   ```bash
   curl -fsSL https://raw.githubusercontent.com/steveyegge/beads/main/scripts/install.sh | bash
   bd init
   ```

## Install SpecBeads

```bash
# Clone SpecBeads
git clone https://github.com/your-username/SpecBeads.git

# Run install script
cd SpecBeads
./install.sh /path/to/your/project

# Restart your AI agent to load commands
```

**Or manually copy files:**

```bash
# Copy commands
cp -r .claude/commands/* /your/project/.claude/commands/

# Copy automation scripts
cp -r .specify/scripts/bash/* /your/project/.specify/scripts/bash/

# Copy constitution template (optional)
cp .specify/memory/constitution-template.md /your/project/.specify/memory/constitution.md
```

## What SpecBeads Adds

SpecBeads provides **2 additional commands** that extend Spec Kit:

| Command | Description |
|---------|-------------|
| `/speckit.taskstobeads` | Convert tasks.md ↔ Beads issues (bidirectional sync) |
| `/speckit.implementwithbeads` | Implement next ready task with constitutional compliance |

> **Note**: Core Spec Kit commands (`/speckit.specify`, `/speckit.plan`, `/speckit.tasks`, etc.) come from Spec Kit itself. SpecBeads only adds the Beads integration layer.

## Your First Feature with SpecBeads

### 1. Create Spec & Plan (Spec Kit)

```bash
/speckit.specify "Add user authentication with OAuth2"
/speckit.plan
/speckit.tasks
```

### 2. Convert to Beads Issues (SpecBeads)

```bash
/speckit.taskstobeads
```

This will:
- Parse your `tasks.md`
- Create Beads issues with dependencies
- Store mapping in `.beads-mapping.json`

### 3. Implement Tasks (SpecBeads)

```bash
/speckit.implementwithbeads
```

This will:
- Auto-select the next ready task (no blockers)
- Load spec, plan, and constitution context
- Implement with TDD/SOLID compliance checks
- Update Beads status and tasks.md

## Workflow Comparison

| Simple Features | Complex Features (with Beads) |
|-----------------|-------------------------------|
| `/speckit.specify` | `/speckit.specify` |
| `/speckit.plan` | `/speckit.plan` |
| `/speckit.tasks` | `/speckit.tasks` |
| `/speckit.implement` | `/speckit.taskstobeads` |
| | `/speckit.implementwithbeads` (repeat) |

**Use Beads workflow when:**
- Feature has 5+ tasks
- Multiple developers/agents work in parallel
- You need dependency tracking
- You want constitutional compliance enforcement

## Tips

1. **Always run `/speckit.taskstobeads` before implementing** with Beads
2. **Check ready tasks** with `bd ready`
3. **Constitutional compliance** is automatic — violations are reported after each task
4. **Reconcile progress** by running `/speckit.taskstobeads` again

## Troubleshooting

**Commands not found?**
```bash
ls .claude/commands/speckit.*.md  # Should see 2 files
```

**Beads not installed?**
```bash
bd --version  # Should show version
```

**No ready tasks?**
```bash
bd list --status=open  # See all open issues
bd blocked             # See blocked issues
```

---

**Ready to build?** Start with `/speckit.specify "Your feature"`, then use `/speckit.taskstobeads` when you have tasks.
