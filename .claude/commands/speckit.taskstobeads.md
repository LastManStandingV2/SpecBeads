---
description: Convert tasks.md to Beads issues and reconcile completed work bidirectionally.
---

## User Input

```text
$ARGUMENTS
```

You **MUST** consider the user input before proceeding (if not empty).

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

## Overview

This command provides bidirectional sync between tasks.md and Beads issues:

1. **Validates tasks.md**: Detects duplicates, verifies TDD ordering
2. **Creates Beads issues**: With rich context from spec.md, plan.md, and tasks.md
3. **Reconciles status**: Updates tasks.md ↔ Beads bidirectionally
4. **Manages dependencies**: Phase-based and explicit task dependencies
5. **Audits compliance**: Constitutional principles, orphan detection

## Implementation Steps

### 1. Setup & Load Context

Run from repo root:

```bash
prereq=$(bash .specify/scripts/bash/check-prerequisites.sh --json --require-tasks --include-tasks)
FEATURE_DIR=$(echo "$prereq" | jq -r '.FEATURE_DIR')
```

Verify Beads availability:

```bash
bd --version || { echo "ERROR: Beads not installed"; exit 1; }
```

**Load feature context documents:**

```javascript
// Read all available context
spec = readFile("$FEATURE_DIR/spec.md")
plan = readFile("$FEATURE_DIR/plan.md")
tasksContent = readFile("$FEATURE_DIR/tasks.md")

// Parse spec into sections
specSections = parseMarkdownSections(spec)  // Extract ## headings and content
planSections = parseMarkdownSections(plan)

// Extract user stories from spec
userStories = extractUserStories(spec)  // Find "User Story 1", "US1", etc.
```

### 2. Load Existing Mappings

Check for `${FEATURE_DIR}/.beads-mapping.json`:

```json
{
  "feature": "015-code-quality-refinement",
  "created_at": "2025-12-09T10:30:00Z",
  "last_sync": "2025-12-09T11:45:00Z",
  "mappings": {
    "T001": {
      "bead_id": "beads-123",
      "status": "open",
      "title": "...",
      "created_at": "..."
    }
  }
}
```

Initialize empty if doesn't exist.

### 3. Parse & Validate tasks.md

**Extract tasks with enhanced parsing:**

```javascript
tasks = []
seenTaskIds = {}
duplicates = []
currentPhase = null

for (line in tasksContent.split('\n')) {
  // Track current phase from headers
  if (line.match(/^#{2,3}\s+(.+)$/)) {
    currentPhase = RegExp.$1
    continue
  }

  // Parse task line: - [x] T001 [P] [US1] Description with files in src/auth.go
  match = line.match(/^-\s+\[([ x])\]\s+(T\d{3})\s+(.+)$/)
  if (!match) continue

  completed = match[1] === 'x'
  taskId = match[2]
  remainder = match[3]

  // Extract markers: [P], [US1], etc.
  parallel = remainder.includes('[P]')
  storyMatch = remainder.match(/\[US(\d+)\]/)
  story = storyMatch ? `US${storyMatch[1]}` : null

  // Extract description (remove markers)
  description = remainder.replace(/\[P\]\s*/, '')
                         .replace(/\[US\d+\]\s*/, '')
                         .trim()

  // ENHANCED: Extract file paths
  filePaths = extractFilePaths(description)
  // Matches: "in src/file.go", "src/file.go", "`file.go`"

  // ENHANCED: Extract acceptance criteria from following indented lines
  acceptanceCriteria = []
  // Look ahead for "  - " lines until next task or phase

  // Detect duplicates
  if (seenTaskIds[taskId]) {
    duplicates.push({taskId, line: lineNumber, firstLine: seenTaskIds[taskId].line})
  } else {
    seenTaskIds[taskId] = {line: lineNumber}
  }

  tasks.push({
    id: taskId,
    completed,
    parallel,
    story,
    description,
    phase: currentPhase,
    filePaths,
    acceptanceCriteria,
    line: lineNumber
  })
}
```

**CRITICAL VALIDATION**: Detecting duplicates and TDD violations now prevents catastrophic failures later.

**Challenge**: Find every:
- Duplicate task ID (data corruption risk)
- TDD ordering violation (constitutional breach)
- Missing dependency (blocked workflow)

**Stakes**: Each missed issue costs 30-60 minutes of debugging later.

**Take a deep breath and verify each item systematically.**

```javascript
// HALT on duplicates
if (duplicates.length > 0) {
  console.error("❌ CRITICAL: Duplicate task IDs:", duplicates)
  console.error("Fix tasks.md before proceeding.")
  exit(1)
}
```

**TDD ordering validation:**

```javascript
// Group tasks by story, check test tasks appear before impl tasks
violations = detectTDDViolations(tasks)

if (violations.length > 0) {
  console.warn("⚠️  TDD ORDERING WARNINGS:")
  violations.forEach(v => console.warn(`   ${v.task} (${v.story}): ${v.issue}`))
  console.warn("\n   Constitution Principle I requires tests before implementation.\n")
}
```

### 4. Reconciliation & Issue Creation

**For each task in tasks.md:**

```javascript
for (task of tasks) {
  taskId = task.id

  // A. Task exists in mapping → Reconcile status
  if (mapping.mappings[taskId]) {
    beadStatus = execSync(`bd show ${mapping.mappings[taskId].bead_id} --format=json`).status

    if (beadStatus === "closed" && !task.completed) {
      markTaskCompleteInFile(taskId)  // Update tasks.md
      mapping.mappings[taskId].status = "closed"
    } else if (task.completed && beadStatus !== "closed") {
      execSync(`bd close ${mapping.mappings[taskId].bead_id}`)
      mapping.mappings[taskId].status = "closed"
    }
    continue
  }

  // B. Task completed before Beads → Don't create issue
  if (task.completed) {
    mapping.mappings[taskId] = {
      bead_id: null,
      status: "completed_before_beads",
      title: task.description.substring(0, 80)
    }
    continue
  }

  // C. Create new Beads issue with RICH CONTEXT

  // 1. Categorize task (determines which persona implementwithbeads will use)
  persona = categorizeTask(task)  // Returns: 'test', 'feature', 'infra', or 'architect'

  // 2. Build enhanced description
  description = buildEnhancedDescription(task, spec, plan, userStories)

  // 3. Determine priority based on phase
  priority = determinePriority(task.phase, task.story)
  // Foundational=1, US1=2, US2=3, Polish=4

  // 4. Build labels
  labels = ["speckit", task.story, task.phase.toLowerCase().replace(/\s+/g, '-'), `persona:${persona}`]
  if (task.parallel) labels.push("parallel")

  // 4. Create issue
  title = `${taskId}: ${truncate(task.description, 80)}`

  beadId = execSync(`bd create "${title}" \
    --type=task \
    --description="${description}" \
    --labels="${labels.join(',')}" \
    --priority=${priority}`)

  // 5. Store mapping
  mapping.mappings[taskId] = {
    bead_id: beadId,
    status: "open",
    title: title,
    created_at: new Date().toISOString()
  }
}
```

**Enhanced description builder:**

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

function findRelevantContext(doc, sections, story, phase) {
  // Strategy:
  // 1. Look for section matching story (e.g., "User Story 1", "US1")
  // 2. Look for section matching phase name
  // 3. Fall back to first 2-3 paragraphs of Overview/Summary section
  // 4. Limit to ~500 chars to keep Beads issues readable

  // Try story match
  if (story) {
    section = sections.find(s => s.title.includes(story) || s.title.includes(`User Story ${story.slice(2)}`))
    if (section) return truncate(section.content, 500)
  }

  // Try phase match
  if (phase) {
    section = sections.find(s => s.title.toLowerCase().includes(phase.toLowerCase()))
    if (section) return truncate(section.content, 500)
  }

  // Fall back to overview
  overview = sections.find(s => s.title.match(/overview|summary|introduction/i))
  if (overview) return truncate(overview.content, 500)

  return ""
}

function extractFilePaths(description) {
  // Extract file paths from patterns like:
  // "in src/MyComponent.tsx", "src/file.go", "`Config.SQL`", "Create config.production.yml"

  paths = []

  // Pattern 1: "in path/to/file.ext"
  matches = description.matchAll(/\bin\s+([a-zA-Z0-9_\/.-]+\.[a-zA-Z0-9]+)/g)
  paths.push(...matches.map(m => m[1]))

  // Pattern 2: path/to/file.ext (word boundaries)
  matches = description.matchAll(/\b([a-zA-Z0-9_-]+\/[a-zA-Z0-9_\/.-]+\.[a-zA-Z0-9]+)\b/g)
  paths.push(...matches.map(m => m[1]))

  // Pattern 3: `file.ext` (backticks)
  matches = description.matchAll(/`([a-zA-Z0-9_\/.-]+\.[a-zA-Z0-9]+)`/g)
  paths.push(...matches.map(m => m[1]))

  return [...new Set(paths)]  // Deduplicate
}

function determinePriority(phase, story) {
  // Priority mapping (1=highest, 4=lowest)
  if (phase.match(/setup|foundational/i)) return 1
  if (story === "US1") return 2
  if (story && story.match(/^US[2-9]/)) return 3
  if (phase.match(/polish|cleanup|documentation/i)) return 4
  return 2  // Default
}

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

// Categorize task to determine which persona to use
function categorizeTask(task) {
  // Check for explicit markers first
  if (task.description.match(/\[TEST\]/i)) return 'test'
  if (task.description.match(/\[INFRA\]|\[DEVOPS\]/i)) return 'infra'
  if (task.description.match(/\[ARCH(ITECT)?\]/i)) return 'architect'
  if (task.description.match(/\[REVIEW\]/i)) return 'reviewer'

  // Auto-detect from file paths
  if (task.filePaths.some(f => f.match(/_test\.(go|js|ts)$/))) return 'test'
  if (task.filePaths.some(f => f.match(/^\.github\/|Dockerfile|docker-compose|\.yml$/))) return 'infra'

  // Auto-detect from keywords
  if (task.description.match(/test|spec|assert|coverage/i)) return 'test'
  if (task.description.match(/CI|CD|deploy|docker|pipeline|infra/i)) return 'infra'
  if (task.description.match(/design|architect|API|schema|structure/i)) return 'architect'
  if (task.description.match(/review|audit|refactor|improve/i)) return 'reviewer'

  // Default to feature implementation
  return 'feature'
}
```

### 5. Add Dependencies & Relationships

**Phase-based dependencies:**

```javascript
// Group tasks by phase
foundational = tasks.filter(t => t.phase.match(/foundational/i))
userStoryPhases = groupBy(tasks.filter(t => t.story), 'story')
polish = tasks.filter(t => t.phase.match(/polish/i))

// Foundational blocks all user stories
for (usTask of flatten(Object.values(userStoryPhases))) {
  for (foundTask of foundational) {
    if (mapping[usTask.id] && mapping[foundTask.id]) {
      execSync(`bd dep add ${mapping[usTask.id].bead_id} ${mapping[foundTask.id].bead_id}`)
    }
  }
}

// User stories depend on previous stories (US2 depends on US1, etc.)
storyOrder = Object.keys(userStoryPhases).sort()
for (i = 1; i < storyOrder.length; i++) {
  currentStory = userStoryPhases[storyOrder[i]]
  prevStory = userStoryPhases[storyOrder[i-1]]

  // Make first task of current story depend on all tasks of previous story
  if (currentStory[0] && prevStory.length > 0) {
    for (prevTask of prevStory) {
      if (mapping[currentStory[0].id] && mapping[prevTask.id]) {
        execSync(`bd dep add ${mapping[currentStory[0].id].bead_id} ${mapping[prevTask.id].bead_id}`)
      }
    }
  }
}

// Add "related" links for tasks in same story (not dependencies, just context)
for (story of Object.values(userStoryPhases)) {
  for (task1 of story) {
    for (task2 of story) {
      if (task1.id !== task2.id && mapping[task1.id] && mapping[task2.id]) {
        execSync(`bd rel add ${mapping[task1.id].bead_id} ${mapping[task2.id].bead_id}`)
      }
    }
  }
}
```

### 6. Save & Update

**Save mapping:**

```javascript
mapping.last_sync = new Date().toISOString()
writeFile(`${FEATURE_DIR}/.beads-mapping.json`, JSON.stringify(mapping, null, 2))
```

**Update tasks.md if needed:**

```javascript
if (tasksMarkedComplete.length > 0) {
  // Update checkboxes: [ ] → [x]
  writeFile(`${FEATURE_DIR}/tasks.md`, updatedTasksContent)
}
```

### 7. Report & Audit

**Summary report:**

```text
✅ /speckit.taskstobeads Complete

📊 Summary:
- Total tasks: ${tasks.length}
- Already completed: ${completedCount}
- Beads issues created: ${createdCount}
- Status reconciled: ${reconciledCount}
- Tasks marked complete: ${markedCompleteCount}

📋 New Issues: ${newIssues.map(i => `\n- ${i.id} [${i.status}]: ${i.title}`).join('')}

${reconciledChanges.length > 0 ? `🔄 Reconciled:\n${reconciledChanges.join('\n')}` : ''}

📁 Updated Files:
${updatedFiles.join('\n')}

🎯 Next: Run \`bd ready\` to see available work
```

**Quick audit checks:**

```javascript
// 1. Check for orphaned Beads issues (belong to feature but not in mapping)
allBeadsIssues = execSync(`bd list --labels=speckit,${featureName} --format=json`)
orphans = allBeadsIssues.filter(b => !Object.values(mapping.mappings).find(m => m.bead_id === b.id))

if (orphans.length > 0) {
  console.warn(`\n⚠️  ${orphans.length} orphaned Beads issue(s) detected`)
  console.warn("   Recommendation: Review and close or add to tasks.md\n")
}

// 2. Constitutional compliance summary
testTaskCount = tasks.filter(t => t.description.match(/test/i)).length
testCoverage = (testTaskCount / tasks.length * 100).toFixed(1)

console.log(`\n📋 TDD Compliance: ${testCoverage}% test coverage (${testTaskCount}/${tasks.length} tasks)`)

if (testCoverage < 40) {
  console.warn("   ⚠️  Constitution recommends 40%+ test coverage")
} else {
  console.log("   ✅ Meets constitutional TDD requirements")
}

// 3. Dependency health
readyCount = execSync("bd ready | wc -l").trim()
blockedCount = execSync("bd blocked | wc -l").trim()

console.log(`\n🔗 Dependencies: ${readyCount} ready, ${blockedCount} blocked`)

if (readyCount === 0 && blockedCount > 0) {
  console.warn("   ⚠️  No tasks ready - check for circular dependencies")
}

console.log("\n✅ Sync complete. Feature ready for implementation.\n")
```

## Helper Functions Reference

**Parsing utilities:**

- `extractFilePaths(text)`: Parse file paths from description
- `parseMarkdownSections(markdown)`: Extract ## sections with titles and content
- `extractUserStories(spec)`: Find US1, US2, etc. sections in spec
- `findRelevantContext(doc, sections, story, phase)`: Match context to task
- `determinePriority(phase, story)`: Smart priority assignment

**Status utilities:**

- `markTaskCompleteInFile(taskId)`: Update tasks.md checkbox
- `detectTDDViolations(tasks)`: Check test-first ordering

**Grouping utilities:**

- `groupBy(array, key)`: Group tasks by property
- `flatten(array)`: Flatten array of arrays

## Edge Cases

| Scenario | Behavior |
| -------- | -------- |
| Task added to tasks.md later | Creates Beads issue on next run |
| Task removed from tasks.md | Beads issue remains (orphan warning) |
| Beads issue manually deleted | Mapping preserved, won't recreate |
| Merge conflict in tasks.md | Resolve first, then run sync |
| Multiple branches on same spec | Feature dir shared via numeric prefix |

## Error Handling

- **Duplicate task IDs**: HALT with error, require fix before proceeding
- **Beads not available**: Exit with installation instructions
- **Corrupted mapping**: Backup and rebuild from Beads data
- **Invalid task format**: Skip with warning, continue with others
- **Missing spec/plan**: Create issues with limited context, warn user

## Exit Codes

- **0**: Success (all tasks synced)
- **1**: Critical error (duplicates, Beads unavailable, missing tasks.md)
- **2**: Partial success (warnings but majority synced)
