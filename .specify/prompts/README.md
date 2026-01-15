# SpecBeads Psychological Prompting Templates

This directory contains research-backed prompting templates used to enhance agent performance across SpecBeads commands.

## Research Foundation

Based on peer-reviewed studies:
- **EmotionPrompt** (Li et al., 2023): +115% on hard tasks
- **OPRO "Deep Breath"** (Google DeepMind, 2023): 34% → 80% accuracy
- **Incentive Prompting** (Bsharat et al., 2023): +45% quality
- **ExpertPrompting** (Xu et al., 2023): 24% → 84% accuracy

## Files

- **personas.md**: Detailed agent role definitions with expertise areas
- **framing.md**: Stakes and challenge templates for critical operations
- **self-eval.md**: Self-evaluation checkpoints for quality gates

## Usage

These templates are **inlined directly** into slash commands:
- `/speckit.taskstobeads` - Uses personas + framing
- `/speckit.implementwithbeads` - Uses personas + framing + self-eval

## Principles

1. **Detailed Personas**: Specific expertise > generic "helpful assistant"
2. **Stakes Framing**: Clear consequences + rewards
3. **Challenge Prompts**: Competitive framing encourages quality
4. **Self-Evaluation**: Confidence thresholds (0.9+) before proceeding
5. **Step-by-Step**: "Take a deep breath" triggers deliberate reasoning

## Customization

To customize for your project:
1. Edit templates in this directory
2. Copy updated text into slash command files
3. Test with representative tasks
4. Measure quality improvements

## Success Metrics

Target improvements from psychological prompting:
- Test coverage: +20%
- Constitutional compliance: +30%
- First-pass success rate: +40%
- Code quality score: +25%
