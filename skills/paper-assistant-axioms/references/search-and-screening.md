# Search And Screening Reference

Load this file when the user asks for literature retrieval, Web of Science-style searching, systematic screening, or keyword expansion.

## Search Plan Template

1. Define research object:
   - target problem
   - method family
   - application domain
   - expected evidence type

2. Build concept groups:
   - Core problem terms
   - Method terms
   - Data or task terms
   - Evaluation terms
   - Exclusion terms

3. Set scope:
   - database
   - year range
   - document type
   - language
   - field category

4. Create screening rules:
   - include papers that directly address the target problem
   - include papers with comparable datasets, metrics, or methods
   - exclude papers that only mention the keyword without technical relevance
   - exclude non-peer-reviewed material when the task requires formal literature

5. Extract evidence:
   - bibliographic identity
   - research problem
   - method
   - dataset
   - metric
   - baseline
   - main result
   - limitation
   - relation to user's project

## Web Of Science Style Query Pattern

Use concept groups with `TS=()` fields:

```text
TS=((problem_term_1 OR problem_term_2)
AND (method_term_1 OR method_term_2)
AND (application_term_1 OR application_term_2))
NOT TS=(excluded_term_1 OR excluded_term_2)
```

Then narrow by:

- publication years
- document type: Article, Review, Proceedings Paper
- research area
- highly cited papers or recent papers depending on task

## Screening Table

| Paper | Include? | Reason | Evidence needed next |
| --- | --- | --- | --- |
| ... | yes / no / maybe | ... | full text / code / dataset / citation chain |

## Search Quality Check

- The query contains at least two concept groups.
- Synonyms are grouped with `OR`.
- Different concepts are connected with `AND`.
- Exclusions remove common false positives.
- Screening rules are defined before reading results.
- The search can be repeated by another researcher.
