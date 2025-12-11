<!--
SYNC IMPACT REPORT (v2.3.0 → v2.4.0)
Generated: 2025-12-10

VERSION CHANGE:
  Previous: v2.3.0 (2025-12-10)
  Current:  v2.4.0 (2025-12-10)
  Type:     MINOR - Refinement of principles and removal of vendor lock-in

# HypePipe Constitution v2.4.0

**AI-Optimized for Spec Kit and AI Assistants**
**Last Updated:** 2025-12-10
**Type:** Core Principles + AI Guidelines

## AI Assistant Quick Start

When reading this constitution:
1. **Part I** (Core Principles) - MANDATORY, always apply
2. **Part II** (AI Guidelines) - YOU MUST FOLLOW these rules
3. **Part III** (Implementation Pointers) - Request details when needed
4. **Part IV** (Quick Reference) - Use for fast lookups

**⚠️ CRITICAL: Before writing ANY code, follow Principle XIII Pattern Discovery Protocol:**
- **Search First** using Glob/Grep to find existing patterns
- **Identify** reference implementation (TikTok downloader for platform downloaders)
- **Analyze** pattern structure and validate against constitution
- **Follow** existing patterns for consistency OR **Question** if pattern violates principles

**Token Budget:** This document is ~3,000 tokens. Request additional standards only when implementing specific features.

---

## Part I: Core Principles [MANDATORY - ALL CODE MUST FOLLOW]

### Principle I: Test-First Development (TDD/BDD) — NON-NEGOTIABLE

All code changes MUST follow Test-First discipline.

**Requirements:**
- Write BDD scenarios (Given-When-Then) before implementation
- Write unit/integration tests before code
- Follow Red-Green-Refactor cycle strictly
- Tests must use AAA pattern (Arrange-Act-Assert)

**Quick Rules:**
- No implementation without tests
- Mock with `mockery`, not hand-written
- Target 80% coverage minimum
- One assertion per test preferred

*For detailed patterns, request: `docs/standards/testing-patterns.md`*

### Principle II: SOLID Design Principles — REQUIRED

All code MUST adhere to SOLID principles:

- **S**ingle Responsibility: One reason to change
- **O**pen/Closed: Extend, don't modify
- **L**iskov Substitution: Subtypes substitutable
- **I**nterface Segregation: Small, focused interfaces
- **D**ependency Inversion: Depend on abstractions

**Quick Rules:**
- **Favor small, atomic functions**: Focus on Single Responsibility (SRP).
- **Avoid God objects**: Component size should be dictated by responsibility, not just line count.
- Inject dependencies
- Use interfaces for all external dependencies

### Principle III: Microservices Architecture

System MUST be decomposed into independent services:

- One bounded context per service
- Database-per-service (no shared DBs)
- Communication via APIs/events only
- Independent deployment
- Failure isolation

**Quick Rules:**
- NEVER query another service's database
- NEVER share database schemas
- Use API contracts (REST/gRPC)
- Each service owns its data

### Principle IV: Reproducible Environment (Three Musketeers Pattern)

**The Three Musketeers: Make + Docker + Compose**

All development and CI/CD MUST use the Three Musketeers pattern for consistent, reproducible builds across all environments.

**The Pattern:**
1. **Make** - Single interface for all commands
2. **Docker** - Consistent execution environment
3. **Docker Compose** - Multi-service orchestration

**Why This Matters:**
- Eliminates "works on my machine" problems
- Same commands run locally, in CI, and production
- No dependency management on host machine
- Onboarding: `make` is all you need to know

**Required Make Targets:**
```bash
make test           # Run all tests (in Docker)
make build          # Build artifacts (in Docker)
make run            # Start local development
make clean          # Clean all artifacts
make deps           # Install/update dependencies
make lint           # Run linters (SonarCloud, golangci-lint)
make docker-build   # Build Docker images
```

**Example Pattern:**
```makefile
# Makefile wraps Docker commands
test:
 docker-compose run --rm test-runner go test ./...

build:
 docker build -t myapp:latest .

run:
 docker-compose up app postgres temporal
```

**Critical Rules:**
- ❌ NEVER run `go test` directly on host
- ❌ NEVER run `npm install` on host
- ✅ ALWAYS use `make test` (which uses Docker)
- ✅ ALWAYS use `make deps` (which uses Docker)
- ✅ CI/CD runs same `make` commands as developers

**Benefits:**
- Developer laptop: `make test` → Docker environment
- GitHub Actions: `make test` → Same Docker environment
- No Go version conflicts, no dependency issues
- Clean separation: host machine vs build environment

*For implementation examples, see: `Makefile`, `docker-compose.yml`*

### Principle V: Small Atomic Commits

Commits MUST be small, steady, and incremental:

- Target: 300-600 changed lines
- Single clear purpose
- Must build and pass tests
- Conventional format: `type(scope): description`
- **Steady progression**: Small incremental changes over bulk rewrites
- **Avoid bulk changes**: Break large refactorings into sequential commits
- **Minimize unexpected changes**: Each commit should be predictable and reviewable

**Types:** feat, fix, test, refactor, docs, chore

**Why This Matters:**
- Bulk changes hide bugs and make review difficult
- Incremental commits enable easy rollback to last known-good state
- Steady progression builds confidence and maintains stability

### Principle VI: Pipeline-First Design

Video processing MUST be pipeline-oriented:

- Stream-based processing
- Composable stages
- Backpressure support
- Each stage independently testable
- Use io.Reader/io.Writer interfaces

### Principle VII: Observability & Resilience

All services MUST be observable and resilient:

**Required:**
- Structured JSON logging with correlation IDs
- OpenTelemetry tracing
- Prometheus metrics
- Health/ready endpoints
- Circuit breakers
- Exponential backoff with jitter

### Principle VIII: Idiomatic Go Naming Conventions

All code MUST follow standard Go naming conventions per Effective Go and Uber Go Style Guide:

**Package Names:**
- Single lowercase word, matches directory
- No underscores or mixedCaps
- Example: `download`, `storage`, `instagram`

**Interface Names:**
- Noun/Verb + `-er` suffix for single methods
- Example: `Downloader`, `Provider`, `Reader`

**Getters - NO "Get" Prefix:**
- ✅ Correct: `Owner()`, `Platform()`, `Status()`
- ❌ Incorrect: `GetOwner()`, `GetPlatform()`, `GetStatus()`

**Repository Methods - EXCEPTION:**
- Repository pattern MAY use `Get` prefix to distinguish from `List`/`Find`
- Example: `GetSessionByID()`, `GetAssetsBySessionID()` (acceptable)
- Rationale: Common pattern in Go repositories for clarity

**Variable Names:**
- Short (1-2 chars) in small scopes: `i`, `r`, `ctx`, `err`
- Descriptive in large scopes: `downloadRequest`, `sessionRepository`

**Constants:**
- CamelCase (Exported) / camelCase (Unexported)
- No ALL_CAPS
- Example: `SessionStatusPending`, `AssetTypeVideo`

**Error Naming:**
- `Err` prefix for sentinels: `ErrUserNotFound`
- `Error` suffix for types: `ValidationError`

**Avoid Package Stuttering:**
- ⚠️ Acceptable for main interfaces: `download.Downloader`
- ❌ Avoid in methods: `download.Download()` → `download.Execute()`
- Rationale: Breaking changes should improve clarity, not reduce it

**Quick Rules:**
- Helper/utility functions: Drop `Get` prefix
- Repository methods: `Get` prefix acceptable
- Factory functions: Use `New` prefix, not `Get`
- HTTP handlers: Named by purpose, not HTTP method

---

## Part II: AI Agent Guidelines [SPEC KIT MUST FOLLOW]

### Principle IX: Context Management for AI

**Token Budget Tiers:**
1. **Tier 1** (< 10K tokens): Constitution + current task
2. **Tier 2** (< 50K tokens): Add relevant standards on-demand
3. **Never exceed** 100K tokens per interaction

**What to request when:**
- Go implementation → `docs/standards/go-implementation.md`
- Writing tests → `docs/standards/testing-patterns.md`
- Database work → `docs/standards/database-patterns.md`
- Temporal workflows → `docs/standards/temporal-workflows.md`

### Principle X: AI Feedback Loops

**Self-correction requirements:**
1. Validate generated code automatically
2. Maximum 3 self-correction attempts
3. Escalate to human if validation fails

**Validators to run:**
```bash
go build         # Compilation check
go test         # Test passage
go vet          # Static analysis
mockery         # Mock generation
```

### Principle XI: AI Guardrails

**BLOCK - Never Generate:**
```yaml
security:
  - hardcoded_credentials_or_secrets
  - sql_injection_vulnerable_queries
  - command_injection_patterns

architecture:
  - cross_service_database_queries
  - shared_mutable_state
  - synchronous_temporal_operations
```

**WARN - Check Before Generating:**
```yaml
quality:
  - functions_over_SRP_scope
  - missing_error_handling
  - no_test_coverage
  - missing_correlation_ids
```

### Principle XII: Trust Static Analysis Tools — MANDATORY

**Static analysis tools are always right. Fix issues immediately, don't debate them.**

Professional static analysis tools (SonarCloud, golangci-lint, go vet) encode industry best practices from millions of lines of analyzed code. When they flag an issue, implement the fix.

**The Rule:**
1. **Tool flags issue** → **Implement fix immediately**
2. **No second-guessing** → Trust the tool's expertise
3. **No "false positive" assumptions** → They're rarely wrong
4. **No debate** → Fix first, understand later if needed

**Why This Matters:**
- These tools encode years of best practices
- They catch patterns we miss
- They enforce consistency across the codebase
- Debating wastes time and usually proves the tool right

**Tools That Always Get Priority:**
- **SonarCloud**: Code quality, security vulnerabilities, code smells
- **golangci-lint**: Go-specific linting (gosec, staticcheck, etc.)
- **go vet**: Official Go static analyzer
- **mockery**: Mock generation and interface compliance

**Quick Rules:**
- ✅ SonarCloud says "implement Error() method" → Implement it
- ✅ golangci-lint says "unused variable" → Remove it
- ✅ go vet says "unreachable code" → Fix it
- ❌ Don't assume you know better than the tool
- ❌ Don't debate whether the rule makes sense
- ❌ Don't call issues "false positives" without proof

**Exception Handling:**
Only mark as false positive if:
1. Tool has documented bug for this specific case
2. You can provide external reference proving tool is wrong
3. Human reviewer explicitly approves the suppression

**Example Anti-Pattern (Don't Do This):**
```
AI: "ErrorDistribution is just a data type, not an error,
     so it doesn't need Error() method. This is a false positive."
Human: "Sonar is always right."
AI: "Oh, you're correct. Let me fix it."
```

**Correct Pattern:**
```
AI: "SonarCloud flags ErrorDistribution needs Error() method.
     Implementing now..."
```

### Principle XIII: Pattern Consistency & Discovery — MANDATORY

**Before writing any code, discover and follow existing patterns. Respect established patterns, extend them thoughtfully, or raise questions when clarification is needed.**

AI agents MUST actively search the codebase for existing patterns before implementing new code. Consistency is more valuable than individual optimization.

**The Discovery Protocol (ALWAYS Follow This Order):**

1. **Search First** - Before implementing ANY new code:
   ```bash
   # Use Glob to find similar files
   Glob: "**/*downloader*.go"
   Glob: "**/*repository*.go"
   Glob: "**/*handler*.go"

   # Use Grep to find similar patterns
   Grep: "func.*ValidateURL" (find URL validation patterns)
   Grep: "type.*Downloader struct" (find downloader structures)
   ```

2. **Identify Reference Implementation** - Find the gold standard:
   - **Downloader Pattern** → `business/domain/tiktok/` (most complete, 90.9% coverage)
   - **Repository Pattern** → `business/domain/download/repository.go`
   - **Handler Pattern** → `app/domain/download/handlers/`
   - **Testing Pattern** → `business/domain/tiktok/*_test.go` (Hybrid AAA Table)
   - **Workflow Pattern** → `app/domain/download/workflows/`

3. **Analyze Pattern Structure** - Understand the established pattern:
   - Package organization (app/business/foundation layers)
   - Naming conventions (no Get prefix, except repositories)
   - Testing approach (table-driven, Given-When-Then naming, AAA comments)
   - Dependency injection (With* methods, fluent API)
   - Base component embedding (if applicable)

4. **Follow or Question** - Make a decision:
   - **FOLLOW** if pattern is consistent with constitution principles
   - **QUESTION** if pattern seems to violate principles (ask user before proceeding)
   - **EXTEND** if pattern exists but needs new functionality (maintain consistency)
   - **NEVER INVENT** a new pattern when an existing one works

**When to Follow Existing Patterns:**
- ✅ Pattern is used in 2+ places consistently
- ✅ Pattern aligns with constitution principles (SOLID, TDD, etc.)
- ✅ Pattern has good test coverage (80%+)
- ✅ Pattern passes static analysis (SonarCloud, linters)

**When to Question Existing Patterns:**
- ⚠️ Pattern violates constitution principles (e.g., no tests, > 500 lines, tight coupling)
- ⚠️ Pattern flagged by static analysis tools with unresolved issues
- ⚠️ Pattern has < 80% test coverage
- ⚠️ Pattern found in only 1 place (may be experimental/incomplete)

**How to Question Patterns:**
```
AI: "I found an existing pattern at [file:line], but it appears to violate
     [Principle X] because [reason].

     Options:
     1. Follow existing pattern for consistency
     2. Refactor pattern to align with constitution (requires approval)
     3. Request clarification on pattern intent

     How would you like me to proceed?"
```

**Reference Implementations (Gold Standards):**

| Pattern Type | Reference Location | Coverage | Why It's Gold Standard |
|--------------|-------------------|----------|------------------------|
| Platform Downloader | `business/domain/tiktok/` | 90.9% | Complete base embedding, nil-safety, comprehensive tests |
| Repository | `business/domain/download/repository.go` | 85%+ | Clean interface separation, GORM best practices |
| Handler | `app/domain/download/handlers/` | 80%+ | Fiber integration, error handling, correlation IDs |
| Testing | `business/domain/tiktok/*_test.go` | 90.9% | Hybrid AAA Table, Given-When-Then, mockery |
| Workflow | `app/domain/download/workflows/youtube_workflow.go` | 85%+ | Temporal patterns, activity composition |

**Quick Rules:**
- ✅ Search for patterns BEFORE writing code
- ✅ Follow established patterns for consistency
- ✅ Use TikTok downloader as reference for new platforms
- ✅ Ask questions when patterns conflict with principles
- ❌ Never invent new patterns without searching first
- ❌ Never deviate from patterns for "style preferences"
- ❌ Never assume your approach is better without evidence

**Example Correct Workflow:**

```
User: "Add support for Vimeo downloads"

AI: "I'll start by discovering existing downloader patterns..."

1. [Uses Glob] Found: youtube/downloader.go, instagram/downloader.go, tiktok/downloader.go
2. [Uses Read] Analyzing tiktok/downloader.go (reference implementation)
3. [Analysis] Pattern uses base component embedding, With* methods, nil-safety
4. [Decision] Will follow TikTok pattern for consistency

AI: "I found the established downloader pattern in business/domain/tiktok/.
     I'll implement Vimeo downloader following the same structure:
     - Embed BaseDownloader for abstraction management
     - Override With* methods with nil-safety and propagation
     - Use BaseYtdlpExecutor for execution logic
     - Follow Hybrid AAA Table testing pattern

     This ensures consistency with our existing 3 platform implementations."
```

**Example Correct Questioning:**

```
User: "Add a new user repository"

AI: "Let me search for existing repository patterns..."

1. [Uses Glob] Found: business/domain/download/repository.go
2. [Uses Read] Reading repository implementation...
3. [Analysis] Repository uses GetXByY naming (exception to Principle VIII)
4. [Question] Pattern established and consistent

AI: "I found the existing repository pattern at business/domain/download/repository.go
     which uses 'Get' prefix (GetSessionByID, GetAssetsBySessionID). This is an
     established exception to Principle VIII for repository clarity.

     I'll follow this pattern for the new user repository:
     - GetUserByID()
     - GetUsersByStatus()
     - CreateUser()
     - UpdateUser()

     Is this consistent with your expectations?"
```

**Anti-Pattern (Don't Do This):**

```
User: "Add Vimeo support"

AI: "I'll create a Vimeo downloader..."
[Immediately starts writing code without searching]
[Implements different structure than other downloaders]
[Uses different testing approach]
[Creates inconsistency in codebase]

❌ No pattern discovery
❌ No reference to existing implementations
❌ Inconsistent structure with TikTok/YouTube/Instagram
```

**Pattern Discovery Checklist (Run This BEFORE Every Implementation):**

```
□ Searched for similar implementations using Glob
□ Found reference implementation with highest coverage
□ Read and analyzed reference pattern structure
□ Verified pattern aligns with constitution principles
□ Made conscious decision: Follow / Question / Extend
□ Documented which pattern being followed and why
```

---

## Part III: Implementation Pointers

**Request these documents as needed:**

| Working On | Request Document | Key Patterns |
|------------|-----------------|--------------|
| Go Services | `docs/standards/go-implementation.md` | Ardan Labs, project structure |
| Testing | `docs/standards/testing-patterns.md` | Mockery, AAA, table-driven |
| Database | `docs/standards/database-patterns.md` | GORM, migrations, per-service |
| Workflows | `docs/standards/temporal-workflows.md` | Determinism, versioning |
| APIs | `docs/standards/api-design.md` | REST, gRPC, contracts |

**Current Technology Stack:**
- Language: Go (Latest Compatible)
- Web: Fiber (Latest Compatible)
- Database: PostgreSQL (Latest Compatible) with GORM
- Workflows: Temporal (Latest Compatible)
- Logging: Zap (structured JSON)
- Tracing: OpenTelemetry
- Metrics: Prometheus

---

## Part IV: Quick Reference

### Test Naming Convention
```go
// Pattern: Given_Preconditions_When_StateUnderTest_Then_ExpectedBehavior
func TestGetUser_Given_ValidID_When_UserExists_Then_ReturnsUser(t *testing.T) {
    // Arrange
    repo := mocks.NewMockRepository(t)
    // Act
    result := service.GetUser(ctx, "123")
    // Assert
    assert.NotNil(t, result)
}
```

### Conventional Commits
```bash
feat(auth): add JWT validation
fix(download): handle timeout errors
test(user): add repository mock tests
docs(api): update swagger spec
refactor(handler): extract validation logic
```

### Validation Checklist
- [ ] Tests written first?
- [ ] SOLID principles followed?
- [ ] Service boundaries respected?
- [ ] Commits atomic (<600 lines)?
- [ ] Observable (logs, metrics, traces)?
- [ ] Resilient (retries, circuit breaker)?

---

## Constitution Metadata

**Version:** 2.4.0
**Ratification Date:** 2024-11-15
**Last Amended:** 2025-12-10
**Amendments:** Follow semantic versioning
**Review:** Quarterly with team
**Authority:** Supersedes all other development guidelines

**For Spec Kit Integration:**
1. This document should be loaded via `/constitution`
2. Request additional standards documents as needed
3. Validate all generated code against these principles
4. Self-correct using feedback loops before human review

---

*End of Constitution - For detailed standards, see `/docs/standards/`*
