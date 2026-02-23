# AI-knowledge-Book Plans

This document defines the structure for a concept-first AI textbook at a "moderately deep" level.
Implementation is not the goal; math is included only when essential.
Modern concepts (Transformer, LLM, etc.) are required and the content will be updated over time.

## 1) Goals and audience
- Goal: explain core AI concepts clearly enough to discuss with experts
- Audience: learners with minimal math/programming background
- Outcome: conceptual understanding, ability to explain and critique limits

## 2) Composition principles
- Flow: intuition -> minimal math -> concept summary -> examples -> limits
- Math: only what is necessary for understanding
- Implementation: only short code snippets when it helps more than text
- Modern topics: mandatory and regularly updated
- Publishing: markdown as the primary format

## 3) Book outline (draft)
### Part A. AI literacy foundations
1. AI/ML/DL concept map
2. Data and problem types: classification/regression/clustering/recommendation/generation
3. What it means to "learn": loss, generalization
4. Probability and statistics intuition: distributions, expectation, bias/variance
5. Linear algebra intuition: vectors, matrices, dimension, dot product

### Part B. Core algorithms and patterns
6. Linear models and logistic regression
7. Trees, ensembles, random forests, boosting
8. Neural networks basics and backprop
9. CNN/RNN/Transformer core ideas
10. NLP basics: tokenization, embeddings, attention
11. Representation learning and embeddings

### Part C. Using models in practice (concept level)
12. Data preprocessing and feature engineering
13. Metrics and experiment design: accuracy, ROC, F1, A/B tests
14. Overfitting, regularization, validation, cross-validation
15. Deployment and monitoring overview

### Part D. Generative AI (required)
16. LLM structure and training process
17. Prompting, alignment, RLHF
18. RAG, vector DBs, search + generation
19. Agents and tool use

### Part E. Ethics, society, limits
20. Bias, fairness, explainability
21. Data privacy and security
22. Failure cases and risk management

### Part F. Integration and translation practice
23. Case studies: medical, finance, manufacturing, marketing, legal
24. Explain the same problem across domains

## 4) Chapter template
- Context/problem framing
- 3-5 core concepts
- Intuitive example
- Minimal math
- Short code example only if it clarifies
- Practical caveats
- Summary and check questions

## 5) Update policy
- New model/learning methods: update Part D first
- Core concept changes: update Part A/B
- Maintain a short change log

## 6) Image policy (for publishing)
- Use a mix of sources:
  - Public domain or CC0
  - CC BY or similar with required attribution
  - Original diagrams created for this book
- Every external image must include license and attribution info
- Prefer simple, reproducible diagrams when possible

## 7) Deliverables
- README.md: project goal and scope
- PLANS.md: structure and workflow rules
- Chapter files: `chapters/part-*/chapter-*.md`
- Execution loop: `docs/EXECUTION_LOOP.md` and `work/STATE.json`
