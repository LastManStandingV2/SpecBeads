# SpecKit Quick Start

Get started with SpecKit in 5 minutes.

## Prerequisites

- `specify` already installed in your project
- `beads` already installed (optional)
- Claude Code installed

## Install SpecKit

**Super simple** - just copy 11 files:

```bash
# From SpecKit directory
./install.sh /your/project

# Or manually
cp .claude/commands/speckit.*.md /your/project/.claude/commands/
```

**Restart Claude Code** to load the commands.

## Your First Feature

### 1. Create Specification

```bash
/speckit.specify "Add user authentication with OAuth2"
```

This will:
- Create a numbered feature branch (e.g., `001-user-auth`)
- Generate `specs/001-user-auth/spec.md`
- Validate spec quality

### 2. Generate Plan

```bash
/speckit.plan
```

This creates `specs/001-user-auth/plan.md` with:
- Technical architecture
- Implementation steps
- Risk analysis

### 3. Break into Tasks

```bash
/speckit.tasks
```

This creates `specs/001-user-auth/tasks.md` with:
- Dependency-ordered tasks
- Clear acceptance criteria
- Time estimates

### 4. Convert to Beads Issues (Optional)

```bash
/speckit.taskstobeads
```

This:
- Creates Beads issues from tasks
- Maps dependencies
- Links tasks ↔ issues

### 5. Implement

```bash
/speckit.implementwithbeads
```

This:
- Claims next ready task
- Implements the feature
- Runs tests
- Closes the issue

## Common Workflows

### Simple Feature (No Beads)

```bash
/speckit.specify "Add dark mode toggle"
/speckit.plan
/speckit.tasks
/speckit.implement
```

### Complex Feature (With Beads)

```bash
/speckit.specify "Build analytics dashboard with charts"
/speckit.plan
/speckit.tasks
/speckit.taskstobeads
/speckit.implementwithbeads  # Repeat for each task
```

### Quality First

```bash
/speckit.specify "Refactor payment processing"
/speckit.clarify  # Get clarification questions
# Answer questions
/speckit.plan
/speckit.analyze  # Check quality
/speckit.tasks
```

## Key Commands

| Command | When to Use |
|---------|-------------|
| `/speckit.specify` | Start every feature |
| `/speckit.clarify` | Spec needs more detail |
| `/speckit.plan` | After spec is complete |
| `/speckit.analyze` | Before implementing |
| `/speckit.tasks` | After plan is solid |
| `/speckit.taskstobeads` | For complex features |
| `/speckit.implement` | Simple implementation |
| `/speckit.implementwithbeads` | Beads workflow |

## Tips

1. **Always specify first** - Never code without a spec
2. **Use clarify liberally** - Better to ask than guess
3. **Analyze before implementing** - Catch issues early
4. **Beads for 5+ tasks** - Use issue tracking for complex features
5. **Constitution matters** - Set it up once, enforced forever

## Next Steps

- Read the [full README](README.md)
- Set up your [constitution](/speckit.constitution)
- Check [specify docs](.specify/SETUP-GUIDE.md)
- Learn [Beads workflow](https://github.com/beads/beads)

## Troubleshooting

**Commands not found?**
```bash
ls .claude/commands/speckit.*  # Should see 11 .md files

# Just copy them again
cp speckit/.claude/commands/speckit.*.md .claude/commands/
```

---

**Ready to build?** Start with `/speckit.specify "Your feature description"`
