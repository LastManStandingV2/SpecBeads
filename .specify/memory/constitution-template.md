# [Your Project Name] Constitution

**AI-Optimized for Spec Kit and AI Assistants**
**Last Updated:** [DATE]
**Version:** 1.0.0

---

## AI Assistant Quick Start

When reading this constitution:
1. **Part I** (Core Principles) - MANDATORY, always apply
2. **Part II** (AI Guidelines) - Follow these rules when generating code
3. **Part III** (Quick Reference) - Use for fast lookups

---

## Part I: Core Principles [MANDATORY]

### Principle I: Test-First Development (TDD/BDD)

All code changes MUST follow Test-First discipline.

**Requirements:**
- Write tests before implementation
- Follow Red-Green-Refactor cycle
- Use AAA pattern (Arrange-Act-Assert)
- Target 80% coverage minimum

**Quick Rules:**
- ❌ No implementation without tests
- ✅ Write failing test first
- ✅ Make test pass with minimal code
- ✅ Refactor with confidence

### Principle II: SOLID Design Principles

All code MUST adhere to SOLID principles:

- **S**ingle Responsibility: One reason to change per class/function
- **O**pen/Closed: Open for extension, closed for modification
- **L**iskov Substitution: Subtypes must be substitutable
- **I**nterface Segregation: Small, focused interfaces
- **D**ependency Inversion: Depend on abstractions, not concretions

**Quick Rules:**
- Functions < 50 lines
- Inject dependencies
- Use interfaces for external dependencies
- Avoid God objects

### Principle III: Small Atomic Commits

Commits MUST be small, steady, and incremental:

- Target: 300-600 changed lines per commit
- Single clear purpose per commit
- Must build and pass tests
- Format: `type(scope): description`

**Types:** feat, fix, test, refactor, docs, chore

### Principle IV: Observability

All services MUST be observable:

- Structured logging with correlation IDs
- Error handling with context
- Health endpoints (if applicable)

### Principle V: Security First

- No hardcoded credentials or secrets
- Input validation on all boundaries
- Principle of least privilege

---

## Part II: AI Agent Guidelines

### Context Management

**When generating code:**
1. Search for existing patterns first
2. Follow established conventions
3. Ask questions when unclear

### Validation Checklist

Before completing any implementation:
- [ ] Tests written first?
- [ ] SOLID principles followed?
- [ ] Commits atomic (< 600 lines)?
- [ ] Error handling complete?
- [ ] No security vulnerabilities?

### Self-Correction

1. Validate generated code compiles
2. Run tests to verify correctness
3. Maximum 3 self-correction attempts
4. Escalate to human if validation fails

---

## Part III: Quick Reference

### Commit Message Format
```
type(scope): description

feat(auth): add JWT validation
fix(api): handle timeout errors
test(user): add repository tests
docs(readme): update installation steps
refactor(handler): extract validation logic
```

### Test Naming Convention
```
// Pattern: Given_When_Then or descriptive name
func TestUserService_CreateUser_WithValidInput_ReturnsUser(t *testing.T) {
    // Arrange
    // Act
    // Assert
}
```

---

## Constitution Metadata

**Version:** 1.0.0
**Created:** [DATE]
**Authority:** Supersedes all other development guidelines for this project

---

*Customize this constitution for your project's specific needs, technology stack, and team conventions.*
