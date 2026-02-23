# AGENTS

This file defines how to continue work in a new session.

## Goals
- Build a concept-first AI textbook at a "moderately deep" level
- Minimal math, only essential for understanding
- No implementation focus; include short code snippets only when clearer than text
- Modern topics (Transformer, LLM, etc.) are required and kept updated
- Publishing format: markdown

## Workflow priority
1. Read `README.md` and `PLANS.md` to keep direction consistent.
2. Write chapters in order starting from Part A.
3. Follow the standard chapter template.

## Style guide
- Short, clear sentences; define terms before using them
- Emphasize intuition and practical limits
- Avoid unnecessary math or heavy implementation detail

## Image policy
- Use a mix of:
  - Public domain or CC0 images
  - CC BY (or similar) with attribution
  - Original diagrams created for this book
- Every external image must include license and attribution in the chapter
- Prefer simple diagrams that can be recreated if needed

## File structure
- Chapters: `chapters/part-*/chapter-*.md`
- Appendix: `appendix/`
- Web sources and tools:
  - Fetcher script: `scripts/web_fetch.ps1`
  - Source archive: `sources/`
  - Notes: `docs/WEB_BROWSING.md`
- Execution loop:
  - Rules: `docs/EXECUTION_LOOP.md`
  - State: `work/STATE.json`
- Subagent delegation:
  - Skill: `.codex/skills/delegation-autopilot/SKILL.md`
  - Setup: `docs/SUBAGENTS.md`
- Update `PLANS.md` if structure or policy changes

## Communication rules
- Confirm direction before big structural changes
- Summarize progress briefly

## Next steps
- Draft Part A Chapter 1 and 2
- Create a minimal glossary in `appendix/`
