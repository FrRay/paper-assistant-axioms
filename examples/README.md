# Examples

## Long Paper Reading

Prompt:

```text
Use $paper-assistant-axioms to summarize this paper. Mark each major claim as source-supported, inferred, uncertain, or needs verification.
```

Expected behavior:

- Identify task type as reading.
- Preserve problem, method, dataset, metric, baseline, result, limitation, and contribution.
- Provide a claim-to-evidence table when locations are available.

## Literature Search

Prompt:

```text
Use $paper-assistant-axioms to build a Web of Science search strategy for my thesis topic: graph neural networks for traffic flow prediction.
```

Expected behavior:

- Identify task type as search.
- Build concept groups.
- Provide a repeatable query pattern.
- Define inclusion and exclusion rules before screening.

## Innovation Point Extraction

Prompt:

```text
Use $paper-assistant-axioms to extract possible innovation points from these papers and show which parts are prior work, paper contribution, and possible extension.
```

Expected behavior:

- Identify task type as innovation.
- Separate existing work, contribution, and extension.
- Mark evidence and risk for each candidate innovation.

## Reproducibility Check

Prompt:

```text
Use $paper-assistant-axioms to judge whether this model paper is reproducible from its repository.
```

Expected behavior:

- Identify task type as reproduction.
- Check code, data, environment, checkpoints, preprocessing, training, evaluation, and seeds.
- List blockers and effort range.
