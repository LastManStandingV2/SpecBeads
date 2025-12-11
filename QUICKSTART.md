# SpecBeads Quick Start

Get started with SpecBeads in 5 minutes.

## Prerequisites

Before using SpecBeads, you need:

1. **Claude Code** (or another AI agent supporting Spec Kit)
   - Download from: https://docs.claude.com/claude-code
   - Or install via npm: `npm install -g @anthropic-ai/claude-code`

2. **GitHub Spec Kit** installed in your project
   ```bash
   # Install uv if needed
   curl -LsSf https://astral.sh/uv/install.sh | sh

   # Install Spec Kit
   uv tool install specify-cli --from git+https://github.com/github/spec-kit.git

   # Initialize in your project
   cd /path/to/your/project
   specify init . --ai claude
   ```

3. **Beads** for issue tracking
   ```bash
   curl -fsSL https://raw.githubusercontent.com/steveyegge/beads/main/scripts/install.sh | bash

   # Initialize in your project
   cd /path/to/your/project
   bd init
   ```

## Install SpecBeads

```bash
# Clone SpecBeads repository
# Note: Replace with actual repository URL once published
git clone https://github.com/YOUR-USERNAME/SpecBeads.git
cd SpecBeads

# Run installation script
./install.sh /path/to/your/project

# Restart Claude Code to load the new commands
```

**Or manually copy files:**

```bash
# From the SpecBeads directory
cp .claude/commands/speckit.{taskstobeads,implementwithbeads}.md /your/project/.claude/commands/
cp -r .specify/scripts/bash/*.sh /your/project/.specify/scripts/bash/
cp .specify/memory/constitution-template.md /your/project/.specify/memory/constitution.md
```

**Verify installation:**
```bash
# Should see 2 SpecBeads command files
ls /your/project/.claude/commands/speckit.{taskstobeads,implementwithbeads}.md

# Should see bash automation scripts
ls /your/project/.specify/scripts/bash/*.sh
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

**Commands not found after installation?**
```bash
# Check if files were copied
ls .claude/commands/speckit.{taskstobeads,implementwithbeads}.md

# If missing, re-run installer
cd /path/to/SpecBeads
./install.sh /path/to/your/project

# IMPORTANT: Restart Claude Code to load commands
```

**Spec Kit not found?**
```bash
# Verify Spec Kit is installed
specify --version

# Initialize if needed
cd /path/to/your/project
specify init . --ai claude
```

**Beads not installed?**
```bash
# Check installation
bd --version

# Install if needed
curl -fsSL https://raw.githubusercontent.com/steveyegge/beads/main/scripts/install.sh | bash
bd init
```

**No ready tasks?**
```bash
bd list --status=open  # See all open issues
bd blocked             # See blocked issues
bd ready               # See tasks ready to implement
```

**Example: First successful run**
```bash
# After running /speckit.taskstobeads, you should see:
✅ Created 5 Beads issues
✅ Mapping saved to .beads-mapping.json

# After running /speckit.implementwithbeads, you should see:
🎯 Selected task: Implement authentication middleware
📋 Loading context...
✅ Implementation complete
✅ Tests passing
✅ Beads issue updated: CLOSED
```

---

**Ready to build?** Start with `/speckit.specify "Your feature"`, then use `/speckit.taskstobeads` when you have tasks.
