# Paper Assistant Axioms

An evidence-first Agent Skill that helps AI clarify what you actually want from a paper before it summarizes, searches, evaluates novelty, checks reproducibility, or drafts academic text.

Most paper-assistance prompts begin too broadly: "help me read this paper", "find related work", "summarize this thesis", "is this model reproducible", "what is the innovation point". This skill turns those requests into structured academic tasks governed by eight axioms: evidence, boundary, traceability, innovation, fidelity, search, reproducibility, and author control.

## What This Skill Does

`paper-assistant-axioms` gives your AI a disciplined way to ask and answer five questions:

- **What task is being performed?** Reading, search, innovation extraction, reproducibility assessment, writing, review, revision, or planning.
- **What evidence supports the answer?** Paper text, figures, tables, equations, code, data, experiments, cited work, or inference.
- **What can the current material justify?** Factual summary, method understanding, contribution analysis, writing material, or a hypothesis that still needs verification.
- **How should literature search be controlled?** Concepts, synonyms, time range, database scope, inclusion rules, exclusion rules, and screening stages.
- **What is realistic to reproduce?** Code availability, data access, dependencies, checkpoints, preprocessing, training details, evaluation scripts, and compute cost.

The result is a paper assistant that helps you clarify intent before producing output.

## Install

Install the skill from this repository:

```bash
npx skills add https://github.com/FrRay/paper-assistant-axioms
```

You can also copy the skill file directly:

```text
skills/paper-assistant-axioms/SKILL.md
```

## Skill

| Skill folder | Install name | Description |
| --- | --- | --- |
| `paper-assistant-axioms` | `paper-assistant-axioms` | Evidence-first paper assistance for reading, search, innovation extraction, reproducibility checks, academic writing, and review |

## The Eight Axioms

| Axiom | Constraint |
| --- | --- |
| Evidence First | Mark important claims as source-supported, inferred, uncertain, or needing verification. |
| Task Boundary | Identify the task before acting, so summary, novelty judgment, search, and writing do not collapse into one vague response. |
| Traceability | Keep summaries, method descriptions, innovation points, and limitations connected to source locations or artifacts. |
| Innovation Constraint | Separate prior work, the paper's actual contribution, and possible extensions. |
| Compression Fidelity | Compress long papers without losing assumptions, datasets, baselines, metrics, ablations, limitations, or negative results. |
| Search Control | Turn literature search into repeatable queries, screening rules, and evidence extraction. |
| Reproducibility Reality | Judge reproduction from code, data, dependencies, training details, evaluation scripts, and missing artifacts. |
| Author Control | Keep the researcher responsible for final claims, contribution framing, and risk decisions. |

## Use Cases

### Read a long paper without losing the experimental anchors

```text
Use $paper-assistant-axioms to summarize this paper. Keep each claim traceable to sections, figures, or tables.
```

The skill pushes the assistant to preserve the research problem, method, datasets, baselines, metrics, ablations, results, and limitations.

### Build a repeatable literature search

```text
Use $paper-assistant-axioms to design a Web of Science search strategy for my thesis topic.
```

The skill asks for concept groups, synonyms, inclusion rules, exclusion rules, and screening stages before treating search results as evidence.

### Extract candidate innovation points

```text
Use $paper-assistant-axioms to extract possible innovation points from these three papers and mark the evidence.
```

The skill separates prior work, paper contribution, possible extension, validation path, and academic risk.

### Check whether a model paper can be reproduced

```text
Use $paper-assistant-axioms to judge whether this model paper is reproducible from the available code.
```

The skill checks code, data, environment, checkpoints, preprocessing, training scripts, evaluation scripts, and random seeds before giving a feasibility judgment.

### Draft with claim-to-evidence discipline

```text
Use $paper-assistant-axioms to draft a related-work paragraph from these notes. Keep citation placeholders attached to specific claims.
```

The skill prevents unsupported strengthening of claims and keeps uncertain material labeled.

## Output Discipline

When the skill is active, the assistant starts by naming the task type:

```text
Task type: reading | search | innovation | reproduction | writing | review | revision | planning
```

It then applies the matching workflow:

- **Reading:** preserve bibliographic identity, problem, method, experiment, result, limitation, and contribution.
- **Search:** build concept groups, database-ready queries, screening rules, and evidence extraction tables.
- **Innovation:** classify candidate contribution type and attach evidence, difference, validation, and risk.
- **Reproduction:** inspect code, data, environment, training, evaluation, and missing artifacts.
- **Writing:** keep claims tied to evidence and avoid invented citations, results, or experiments.
- **Review:** lead with unsupported claims, unclear novelty, missing baselines, weak evidence, method ambiguity, and reproduction gaps.

## Project Structure

```text
paper-assistant-axioms/
  README.md
  CHANGELOG.md
  LICENSE
  skill.sh
  skills/
    paper-assistant-axioms/
      SKILL.md
      agents/
        openai.yaml
      references/
        search-and-screening.md
  examples/
    README.md
```

## License

MIT License. See [LICENSE](LICENSE).
