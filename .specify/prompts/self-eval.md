# Self-Evaluation Checkpoints

Quality gates using self-evaluation to trigger refinement when confidence is low.

---

## Implementation Quality Checkpoint

**Use in**: implementwithbeads (after implementation, before marking complete)

### Self-Evaluation

Before proceeding, rate your confidence (0.0 to 1.0):

**Ratings**:
- **Test coverage** (80%+ coverage, critical paths + edge cases): _____ / 1.0
- **TDD compliance** (tests written FIRST): _____ / 1.0
- **SOLID principles** (functions < 50 lines, injected deps): _____ / 1.0
- **Code quality** (readable, maintainable, documented): _____ / 1.0
- **Constitutional compliance** (all principles followed): _____ / 1.0

**Overall confidence**: [calculate average of above]

### Action Required

⚠️ **MANDATORY**: If ANY rating is below 0.9, you MUST refine your implementation before marking as complete.

**If confidence < 0.9**:
1. Identify what's missing
2. Refine the implementation
3. Re-evaluate
4. Proceed only when ALL ratings ≥ 0.9

**What needs improvement?**
[Explain specific issues and how you'll address them]

**Action**: [fix/proceed]

---

## Synchronization Quality Checkpoint

**Use in**: taskstobeads (after creating/updating issues)

### Self-Evaluation

Rate your confidence (0.0 to 1.0):

**Ratings**:
- **Context richness** (enough for 6-month-later understanding): _____ / 1.0
- **Dependency accuracy** (all blockers identified): _____ / 1.0
- **Data integrity** (no duplicates, consistent IDs): _____ / 1.0
- **Mapping correctness** (task ↔ issue links accurate): _____ / 1.0

**Overall confidence**: [calculate average]

### Action Required

If ANY rating < 0.9:
- **Context < 0.9**: Add more from spec.md/plan.md
- **Dependencies < 0.9**: Re-analyze dependency graph
- **Integrity < 0.9**: Re-run validation checks
- **Mapping < 0.9**: Verify task IDs match

**Proceed only when ALL ratings ≥ 0.9**

---

## Validation Confidence Check

**Use in**: All validation operations

### Self-Evaluation

Rate your confidence (0.0 to 1.0):

**Validation thoroughness**:
- **Duplicate detection**: _____ / 1.0
- **TDD ordering validation**: _____ / 1.0
- **Dependency verification**: _____ / 1.0
- **Data format validation**: _____ / 1.0

**Overall confidence**: [calculate average]

### Action Required

If < 0.9:
1. Run validation again more carefully
2. Double-check edge cases
3. Verify against known patterns
4. Re-evaluate

---

## Constitutional Compliance Check

**Use in**: implementwithbeads (post-implementation)

### Self-Evaluation

Rate compliance with each constitutional principle (0.0 to 1.0):

**Principle I** (Test-First Development):
- Tests written BEFORE implementation: _____ / 1.0
- All code paths covered: _____ / 1.0

**Principle II** (SOLID Design):
- Single Responsibility: _____ / 1.0
- Dependency Injection: _____ / 1.0
- Functions < 50 lines: _____ / 1.0

**Principle V** (Small Atomic Commits):
- Commit size 300-600 lines: _____ / 1.0
- Single logical change: _____ / 1.0

**Overall compliance**: [calculate average]

### Action Required

**Violations** (any rating < 0.7):
- MUST fix before proceeding
- This is a constitutional breach

**Warnings** (any rating 0.7-0.9):
- Should improve if possible
- Document why if not fixable

**Compliant** (all ratings ≥ 0.9):
- Proceed with confidence

---

## Confidence Scale Reference

**Use this scale for all ratings:**

- **1.0**: Absolutely certain, no doubts whatsoever
- **0.9**: Very confident, minor edge cases may exist
- **0.8**: Confident, but some uncertainty remains
- **0.7**: Moderately confident, notable gaps identified
- **0.5**: Uncertain, significant work may be needed
- **0.3**: Low confidence, major issues present
- **0.0**: Complete guess, no confidence

### Threshold Meanings

- **≥ 0.9**: PROCEED - Quality gate passed
- **0.7-0.9**: WARN - Improvement recommended
- **< 0.7**: HALT - Must fix before proceeding

---

## Calibration Examples

**Use these examples to calibrate your confidence ratings accurately.**

### Test Coverage Examples

**Rating 1.0**:
- 95%+ line coverage measured
- All critical paths tested (happy path + error handling)
- Edge cases explicitly tested (null, empty, boundary values)
- Example: 50 functions, 48 test cases, coverage report shows 97%

**Rating 0.9**:
- 80-95% coverage measured
- Critical paths fully tested
- Most edge cases covered
- Example: 50 functions, 42 test cases, coverage report shows 85%

**Rating 0.7**:
- 60-80% coverage
- Critical paths tested but missing some edge cases
- Example: 50 functions, 32 test cases, coverage report shows 68%

**Rating < 0.7**:
- Coverage below 60%
- Missing tests for critical paths
- Example: 50 functions, 20 test cases, coverage report shows 45%

### TDD Compliance Examples

**Rating 1.0**:
- Every test written BEFORE implementation
- Red-Green-Refactor cycle documented in commits
- Test failures visible in git history before fixes

**Rating 0.9**:
- 95%+ of tests written before implementation
- 1-2 tests added retroactively for edge cases

**Rating 0.7**:
- 70-80% of tests written first
- Some implementation-first code exists

**Rating < 0.7**:
- Tests written after implementation
- No evidence of Red-Green-Refactor cycle

### SOLID Principles Examples

**Rating 1.0**:
- All functions < 50 lines
- Single Responsibility: Each function does one thing
- Dependencies injected (not hardcoded)
- Example: `processUser(user, validator, logger)` not `processUser(user)` with global deps

**Rating 0.9**:
- Most functions < 50 lines (1-2 functions are 55-60 lines)
- Dependencies mostly injected
- One minor SRP violation with clear TODO

**Rating 0.7**:
- 3-5 functions exceed 50 lines
- Some hardcoded dependencies
- Multiple SRP violations

**Rating < 0.7**:
- Many functions > 50 lines
- Heavy coupling, no dependency injection
- God objects or monolithic functions

### Code Quality Examples

**Rating 1.0**:
- Clear, descriptive variable/function names
- Inline comments for complex logic
- No magic numbers (constants defined)
- Example: `MAX_RETRIES = 3` not `if attempts > 3`

**Rating 0.9**:
- Mostly clear names
- Key sections commented
- 1-2 magic numbers with clear meaning

**Rating 0.7**:
- Some unclear names (`x`, `tmp`, `data`)
- Missing comments on complex logic
- Several magic numbers

**Rating < 0.7**:
- Cryptic names throughout
- No comments
- Magic numbers everywhere

### Constitutional Compliance Examples

**Rating 1.0**:
- All principles followed perfectly
- Zero violations detected by compliance checker
- Documentation present and accurate

**Rating 0.9**:
- One minor style violation (e.g., comment formatting)
- All major principles followed
- Compliance checker passes

**Rating 0.7**:
- 2-3 minor violations
- One moderate violation (e.g., commit size 650 lines)
- Core principles (TDD, SOLID) still followed

**Rating < 0.7**:
- Major violation (e.g., no tests, commit > 1000 lines)
- Multiple principles violated
- Compliance checker fails

---

## Common Calibration Mistakes

**Mistake 1: Grade inflation**
❌ "I wrote some tests, so 0.95 test coverage"
✅ "I have 12 tests for 15 functions = 80% coverage = 0.85 rating"

**Mistake 2: Ignoring measurements**
❌ "The code looks good, probably 0.9"
✅ "Coverage report shows 73%, tests pass, minor edge cases missing = 0.75 rating"

**Mistake 3: Perfect scores without evidence**
❌ "Everything is 1.0 because tests pass"
✅ "Tests pass, 92% coverage, all edge cases tested, TDD followed = 0.95 rating"

**Mistake 4: Being too harsh**
❌ "Not 100% coverage, so 0.5 rating"
✅ "85% coverage with all critical paths tested = 0.9 rating"

---

## Why Self-Evaluation Works

**Research backing** (Tian et al., 2023):
- Forces internal validation before output
- Catches mistakes through reflection
- Triggers more thorough reasoning

**Calibration note**:
- LLMs tend toward overconfidence
- Use high threshold (0.9+) to compensate
- Require specific explanations when low

**Best practices**:
- Rate honestly (overconfidence leads to bugs)
- Explain low ratings specifically
- Actually refine when below threshold
- Don't game the system with inflated scores
