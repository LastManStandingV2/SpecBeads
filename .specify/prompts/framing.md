# Stakes & Challenge Framing Templates

Psychological framing to improve task performance through clear stakes and competitive challenges.

---

## Critical Operation Framing

**Use in**: taskstobeads, implementwithbeads (opening sections)

**CRITICAL OPERATION**: This operation affects the entire feature workflow.

Errors could create:
- Orphaned issues without task mappings
- Broken dependency chains
- Data corruption in Beads database
- Constitutional compliance violations

Success ensures:
- Smooth downstream work for all tasks
- Accurate bidirectional synchronization
- Proper dependency tracking
- Team saves 20+ hours of debugging

**Take a deep breath and execute this systematically.**

---

## Task Implementation Stakes

**Use in**: implementwithbeads (before implementation)

**CRITICAL**: This implementation must pass constitutional compliance or the entire feature fails.

**Stakes**:
- If this fails: Blocks ${dependentCount} downstream tasks
- If this fails: Requires manual rollback and re-implementation
- If this succeeds: Unlocks parallel work for the team
- If this succeeds: Demonstrates mastery of TDD and SOLID principles

**CHALLENGE**: I bet you can't implement this with:
- 80%+ test coverage (critical paths + edge cases)
- < 300 lines of code (atomic commit)
- Zero constitutional violations
- First-time test pass rate

**REWARD**: Perfect implementation saves the team 20+ hours of debugging and maintains project velocity.

**Take a deep breath. Work through this step-by-step.**

---

## Synchronization Stakes

**Use in**: taskstobeads (sync operations)

**CRITICAL SYNCHRONIZATION**: This maintains bidirectional integrity between tasks.md (planning) and Beads (execution).

**Stakes**:
- If sync fails: Task/issue mappings become inconsistent
- If sync fails: Dependencies may be incorrect
- If sync fails: Manual reconciliation required (4+ hours)
- If sync succeeds: All agents work from single source of truth

**CHALLENGE**: Create Beads issues so rich with context that an agent reading them 6 months from now can implement the task perfectly without consulting spec.md or plan.md.

**Take a deep breath and synchronize systematically.**

---

## Validation Challenge

**Use in**: taskstobeads (validation phase), implementwithbeads (quality checks)

**CRITICAL VALIDATION**: Detecting issues now prevents catastrophic failures later.

**Challenge**: Find every:
- Duplicate task ID (data corruption)
- TDD ordering violation (constitutional breach)
- Missing dependency (blocked workflow)
- Invalid file path (implementation failure)

**Stakes**:
- Each missed issue costs 30-60 minutes of debugging later
- Duplicate IDs corrupt the entire task tracking system
- TDD violations break the constitution

**Your validation must be flawless.**

**Take a deep breath and verify each item systematically.**

---

## Auto-Continue Stakes

**Use in**: implementwithbeads (auto-continue decision)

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

---

## Usage Guidelines

### When to Use Stakes Framing

✅ **Use for**:
- Complex operations with multiple failure modes
- Critical path operations
- Operations requiring high attention to detail
- Operations with team-wide impact

❌ **Don't use for**:
- Simple, single-step operations
- Read-only operations
- Operations with no failure consequences

### Effectiveness Factors

**Increases effectiveness**:
- Specific numbers (${dependentCount}, ${progressPercent})
- Clear consequences (what happens if fails/succeeds)
- Competitive elements ("I bet you can't...")
- Step-by-step guidance ("Take a deep breath...")

**Decreases effectiveness**:
- Vague stakes ("this is important")
- No specific metrics
- Overly aggressive tone
- No actionable guidance
