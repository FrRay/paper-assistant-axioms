<p align="center">
  <img src="assets/readme-banner.png" alt="Paper Assistant Axioms pixel-art banner with a cat-ear research assistant organizing evidence links" width="100%" />
</p>

<h1 align="center">Research discipline for AI paper work</h1>

<p align="center">
  Gives your AI paper-reading discipline. Stops it from turning research into vague, unsupported summaries.
</p>

<p align="center">
  <a href="#install"><img alt="Install with npx skills add" src="https://img.shields.io/badge/install-npx%20skills%20add-111827?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-0f766e?style=for-the-badge" /></a>
  <a href="skills/paper-assistant-axioms/SKILL.md"><img alt="Agent Skill" src="https://img.shields.io/badge/agent%20skill-SKILL.md-334155?style=for-the-badge" /></a>
</p>

<p align="center">
  <sub>
    <a href="#why-it-exists">Why</a> /
    <a href="#install">Install</a> /
    <a href="#axiom-stack">Axiom Stack</a> /
    <a href="#use-cases">Use Cases</a> /
    <a href="#output-discipline">Output Discipline</a> /
    <a href="#star-history">Star History</a>
  </sub>
</p>

---

## Why It Exists

Most paper-assistance prompts start with an underspecified request:

```text
"help me read this paper"
"find related work"
"summarize this thesis"
"is this model reproducible?"
"what is the innovation point?"
```

Those prompts hide several different jobs. A good research assistant must first identify the job, then decide what evidence can support it.

`paper-assistant-axioms` gives AI agents a compact rule system for that first step. It turns broad paper requests into traceable academic workflows governed by eight axioms: evidence, boundary, traceability, innovation, fidelity, search, reproducibility, and author control.

## Install

Install the skill from this repository:

```bash
npx skills add https://github.com/FrRay/paper-assistant-axioms
```

You can also copy the skill file directly:

```text
skills/paper-assistant-axioms/SKILL.md
```

## What This Skill Clarifies

| Question | What the AI must resolve before answering |
| --- | --- |
| What task is being performed? | Reading, search, innovation extraction, reproducibility assessment, writing, review, revision, or planning. |
| What evidence supports the answer? | Paper text, figures, tables, equations, code, data, experiments, cited work, or inference. |
| What can the current material justify? | Factual summary, method understanding, contribution analysis, writing material, or a hypothesis that still needs verification. |
| How should literature search be controlled? | Concepts, synonyms, time range, database scope, inclusion rules, exclusion rules, and screening stages. |
| What is realistic to reproduce? | Code availability, data access, dependencies, checkpoints, preprocessing, training details, evaluation scripts, and compute cost. |

## Axiom Stack

```mermaid
flowchart TD
  A["User request"] --> B["Task Boundary"]
  B --> C["Evidence First"]
  C --> D["Traceability"]
  D --> E{"Task type"}
  E --> F["Reading: compression fidelity"]
  E --> G["Search: controlled retrieval"]
  E --> H["Innovation: prior work vs contribution"]
  E --> I["Reproduction: code/data reality"]
  E --> J["Writing: claim-to-evidence discipline"]
  F --> K["Author Control"]
  G --> K
  H --> K
  I --> K
  J --> K
```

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

The skill preserves the research problem, method, datasets, baselines, metrics, ablations, results, and limitations.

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

| Task type | Discipline |
| --- | --- |
| Reading | Preserve bibliographic identity, problem, method, experiment, result, limitation, and contribution. |
| Search | Build concept groups, database-ready queries, screening rules, and evidence extraction tables. |
| Innovation | Classify candidate contribution type and attach evidence, difference, validation, and risk. |
| Reproduction | Inspect code, data, environment, training, evaluation, and missing artifacts. |
| Writing | Keep claims tied to evidence and avoid invented citations, results, or experiments. |
| Review | Lead with unsupported claims, unclear novelty, missing baselines, weak evidence, method ambiguity, and reproduction gaps. |

## Skill Metadata

| Field | Value |
| --- | --- |
| Skill folder | `skills/paper-assistant-axioms` |
| Install name | `paper-assistant-axioms` |
| Primary file | [`SKILL.md`](skills/paper-assistant-axioms/SKILL.md) |
| Search reference | [`search-and-screening.md`](skills/paper-assistant-axioms/references/search-and-screening.md) |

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

## Star History

<p align="center">
  <a href="https://www.star-history.com/#FrRay/paper-assistant-axioms&Date">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=FrRay/paper-assistant-axioms&type=Date&theme=dark" />
      <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=FrRay/paper-assistant-axioms&type=Date" />
      <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=FrRay/paper-assistant-axioms&type=Date" />
    </picture>
  </a>
</p>

## License

MIT License. See [LICENSE](LICENSE).
