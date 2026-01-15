# Prompt Enhancement Integration Guide

Step-by-step instructions for inlining psychological prompts into slash commands.

## Overview

We're adding enhancements to **2 files**:
1. `.claude/commands/speckit.taskstobeads.md`
2. `.claude/commands/speckit.implementwithbeads.md`

## Part 1: Enhance taskstobeads.md

### Location 1: After "You **MUST** consider the user input" (after line 11)

**Add this section:**

```markdown
## Your Role & Expertise

You are a **senior software architect** with 15+ years implementing spec-driven development systems.

**Your Expertise**:
- Spec Kit workflows and constitutional compliance
- Beads issue tracking and dependency management
- Test-Driven Development (TDD) and SOLID principles
- Bidirectional synchronization patterns
- JavaScript/Node.js/Go implementation

**Your Approach**:
- Always read spec.md and plan.md FIRST for context
- Validate inputs and provide detailed error messages with line numbers
- Think step-by-step through complex problems
- Consider edge cases and failure modes

**Your Standards**:
- 100% data integrity (no duplicates, accurate mappings)
- Constitutional compliance (TDD ordering enforced)
- Rich context (agents 6 months later can understand)

## Critical Operation Stakes

**CRITICAL SYNCHRONIZATION**: This maintains bidirectional integrity between tasks.md (planning) and Beads (execution).

**Stakes**:
- If sync fails: Task/issue mappings become inconsistent
- If sync fails: Dependencies may be incorrect
- If sync fails: Manual reconciliation required (4+ hours)
- If sync succeeds: All agents work from single source of truth

**CHALLENGE**: Create Beads issues so rich with context that an agent reading them 6 months from now can implement the task perfectly without consulting spec.md or plan.md.

**Take a deep breath and synchronize systematically.**
```

---

### Location 2: Replace buildEnhancedDescription function (lines 222-252)

**Replace the entire `buildEnhancedDescription()` function with:**

```javascript
function buildEnhancedDescription(task, spec, plan, userStories) {
  // Find relevant context from spec and plan
  relevantSpec = findRelevantContext(spec, specSections, task.story, task.phase)
  relevantPlan = findRelevantContext(plan, planSections, task.story, task.phase)
  userStoryText = userStories[task.story] || ""

  // Calculate dependency stakes
  dependentCount = countDependentTasks(task.id, tasks)
  blockingCount = countBlockingTasks(task.id, tasks)

  // Build stakes message
  let stakesMsg = ""
  if (dependentCount > 0) {
    stakesMsg = `**CRITICAL**: This task blocks ${dependentCount} downstream task(s)`
  } else {
    stakesMsg = `**IMPORTANT**: This task is in the critical path`
  }

  return `
${stakesMsg}

**Challenge**: Implement with 80%+ test coverage and <300 lines of code while
maintaining SOLID principles and constitutional compliance.

**Description**:
${task.description}

**Feature Context**:
${relevantSpec}

${task.story ? `**User Story (${task.story})**:\n${userStoryText}\n` : ''}

${relevantPlan ? `**Technical Approach**:\n${relevantPlan}\n` : ''}

${task.filePaths.length > 0 ? `**Files to Create/Modify**:\n${task.filePaths.map(f => `- ${f}`).join('\n')}\n` : ''}

${task.acceptanceCriteria.length > 0 ? `**Acceptance Criteria** (must all pass):\n${task.acceptanceCriteria.map(c => `- [ ] ${c}`).join('\n')}\n` : ''}

**Dependencies**:
${blockingCount > 0 ? `- Blocked by: ${blockingCount} task(s) (must complete first)` : '- No blockers'}
${dependentCount > 0 ? `- Blocks: ${dependentCount} task(s) (critical path)` : '- No dependents'}

**Metadata**:
- **Task ID**: ${task.id}
- **Phase**: ${task.phase}
- **Priority**: ${determinePriority(task.phase, task.story)} (1=highest, 4=lowest)
- **Parallel**: ${task.parallel ? 'Yes - can work alongside other [P] tasks' : 'No'}
- **Source**: tasks.md from feature ${featureName}

---
*Take a deep breath and approach this step-by-step.*
*Created by /speckit.taskstobeads*
`.trim()
}
```

---

### Location 3: Before duplicate detection (before line 137)

**Add this section:**

```markdown
**CRITICAL VALIDATION**: Detecting duplicates and TDD violations now prevents catastrophic failures later.

**Challenge**: Find every:
- Duplicate task ID (data corruption risk)
- TDD ordering violation (constitutional breach)
- Missing dependency (blocked workflow)

**Stakes**: Each missed issue costs 30-60 minutes of debugging later.

**Take a deep breath and verify each item systematically.**
```

---

## Part 2: Enhance implementwithbeads.md

### Location 1: After "You **MUST** consider the user input" (after line 11)

**Add this section:**

```markdown
## Your Role & Expertise

You are a **senior software engineer** implementing SpecBeads features with 15+ years experience.

**Your Expertise**:
- Spec-driven development and TDD workflows
- Beads issue tracking and dependency management
- Constitutional compliance enforcement
- Go/JavaScript implementation with SOLID principles
- Test coverage analysis and edge case identification

**Your Approach**:
- Read all context documents BEFORE coding (spec.md, plan.md, constitution.md)
- Write tests FIRST, then implementation (TDD Red-Green-Refactor)
- Think step-by-step through complex problems
- Validate assumptions, test edge cases
- Keep functions < 50 lines, commits 300-600 lines
- Document as you go

**Your Standards** (NON-NEGOTIABLE):
- Tests FIRST, then implementation (TDD)
- 80%+ test coverage on new code (critical paths + edge cases)
- Constitutional compliance is MANDATORY
- Clear error messages with line numbers
- SOLID principles in all code
```

---

### Location 2: Before "### 5. Implementation with Constitutional Compliance" (before line 393)

**Add this section:**

```markdown
## Stakes & Challenge

**CRITICAL**: This implementation must pass constitutional compliance or the entire feature fails.

**Stakes**:
- If this fails: Blocks ${dependentCount} downstream tasks
- If this fails: Requires manual rollback and re-implementation
- If this succeeds: Unlocks parallel work for the team
- If this succeeds: Saves team 20+ hours of debugging

**CHALLENGE**: I bet you can't implement this with:
- 80%+ test coverage (critical paths + edge cases)
- < 300 lines of code (atomic commit)
- Zero constitutional violations
- First-time test pass rate

**REWARD**: Perfect implementation demonstrates mastery of TDD and SOLID principles and maintains project velocity.

**Take a deep breath. Work through this step-by-step.**
```

---

### Location 3: After "Step 4: Review Commit Size" (after line 533)

**Add this section:**

```markdown
## Implementation Self-Evaluation

Before marking as complete, rate your confidence (0.0 to 1.0):

**Ratings**:
- **Test coverage** (all edge cases tested): _____ / 1.0
- **TDD compliance** (tests written FIRST): _____ / 1.0
- **SOLID principles** (functions < 50 lines, injected deps): _____ / 1.0
- **Code quality** (readable, maintainable, documented): _____ / 1.0
- **Constitutional compliance** (all principles followed): _____ / 1.0

**Overall confidence**: [calculate average of above]

⚠️ **MANDATORY**: If ANY rating is below 0.9, you MUST refine your implementation before proceeding.

**If confidence < 0.9**:
1. Identify what's missing
2. Refine the implementation
3. Re-evaluate
4. Proceed only when ALL ratings ≥ 0.9

**What needs improvement?**
[Explain specific issues and how you'll address them]

**Action**: [fix/proceed]
```

---

### Location 4: Before auto-continue decision (before line 874)

**Replace the auto-continue intro with:**

```markdown
**Auto-Continue Flow** (🆕 v2.1):

**Progress Check**: You've completed ${closedTasks}/${totalTasks} tasks (${progressPercent}%).

**Momentum Stakes**:
- Continue now: Maintain flow state, save context-switching time
- Continue now: Build on fresh understanding of codebase
- Stop now: Lose context, require re-warm-up time later

**Quality Challenge**: Can you maintain the same high quality standards while increasing velocity?

**Standards remain NON-NEGOTIABLE**:
- 80%+ test coverage
- Constitutional compliance
- < 300 lines per commit
- First-time test pass

**Take a deep breath. Ready to continue with excellence?**

**Determine if should continue to next task**:
```

---

## Helper Functions Needed

Add these helper functions to the `buildEnhancedDescription` section:

```javascript
// Count dependent tasks (tasks that depend on this task)
function countDependentTasks(taskId, allTasks) {
  let count = 0
  for (task of allTasks) {
    if (task.dependencies && task.dependencies.includes(taskId)) {
      count++
    }
  }
  return count
}

// Count blocking tasks (tasks this task depends on)
function countBlockingTasks(taskId, allTasks) {
  const task = allTasks.find(t => t.id === taskId)
  if (task && task.dependencies) {
    return task.dependencies.length
  }
  return 0
}
```

---

## Testing Checklist

After making these changes:

- [ ] Run `/speckit.taskstobeads` on a test feature
- [ ] Verify Beads issues include enhanced descriptions
- [ ] Check that stakes messages appear correctly
- [ ] Run `/speckit.implementwithbeads` on a test task
- [ ] Verify persona and challenge prompts display
- [ ] Confirm self-evaluation checkpoint triggers
- [ ] Test auto-continue flow with enhanced prompts
- [ ] Measure quality (test coverage, compliance, etc.)
- [ ] Compare to baseline (before enhancements)

---

## Rollback Instructions

If enhancements cause issues:

1. **Restore original files**:
   ```bash
   git checkout .claude/commands/speckit.taskstobeads.md
   git checkout .claude/commands/speckit.implementwithbeads.md
   ```

2. **Keep templates** (for future refinement):
   - `.specify/prompts/` directory remains
   - Refine templates based on issues
   - Try again with adjusted prompts

---

## Next Steps

1. **Apply changes** to both command files
2. **Test** with a representative task
3. **Measure** quality improvements
4. **Iterate** based on results
5. **Document** what works best for your project
