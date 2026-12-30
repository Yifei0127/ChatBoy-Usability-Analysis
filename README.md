# ChatBoy | Where did readers need help?

All six readers finished the final prototype. Only **three finished without a hint**. I would test a shorter introduction before changing the highlighting tool.

![Independent readers by step. Introduction 4 of 6, review 5 of 6, all other steps 6 of 6.](completion.svg)

| V15 measure | Result |
| --- | ---: |
| Tasks completed independently | 33/36 (91.7%) |
| Sessions independent across all six tasks | 3/6 (50%) |
| Readers needing a hint at the introduction | 2/6 |
| Readers needing a hint at review and submission | 1/6 |

Three different readers needed one hint each. The session distribution matters because the task total alone cannot tell us how many people needed support.

## What to test next

1. **Explain the purpose up front.** Purpose clarity had the lowest average rating (3.50/5). Ask new readers to describe the activity in their own words before starting. Record whether they need a prompt.
2. **Check the last step.** Ask readers what will happen when they submit. One prompted review warrants a follow-up, but the data do not establish why it happened.
3. **Keep the core interaction for the next test.** Highlighting and explaining took the longest (median 232.5 seconds), yet all six did it independently. Time may reflect reading and reflection. Observe where readers pause before simplifying this task.

## Scope and method

I led UX design for the intake and onboarding portion of a Northeastern University team capstone. I compared tools, prototyped interactions and used test feedback to refine the reading flow. A separate team handled scoring. [Watch the prototype](https://yifei0127.github.io/#chatboy).

This SQL and R analysis is an AI-assisted retrospective completed after the course. The proposed tests have not been run. The original study covered 53 sessions across ten builds. Only 49 sessions had task logs (294 rows). Four V14 sessions had none. I focused on the six remote V15 sessions to avoid mixing different builds, settings and logging practices.

Before aggregation, build labels were filled down and session keys were trimmed and normalized for case. A task counted as independent only when marked completed without help with highest hint level zero. Session counts were calculated by grouping all six tasks per reader before removing identifiers. Each reader changes the session rate by 16.7 percentage points. These descriptive results cannot establish a redesign effect or predict population rates.

## Reproduce the summaries

Run from this folder with Node.js 24 and base R. No packages or network access required.

~~~sh
node run.mjs
Rscript analysis.R
~~~

- **tasks.csv** contains counts and median seconds by step. All 36 attempts ended in completion.
- **sessions.csv** counts sessions by number of prompted tasks. Only observed categories are included.
- **ratings.csv** contains response counts for scores 1 through 5 by item. Means weight each score by its frequency.
- **analysis.sql** runs in SQLite via run.mjs. It compares denominators, checks prompt totals and ranks questionnaire items.
- **analysis.R** independently checks totals and creates independence.pdf.

Only aggregate tables are shared. The scripts reproduce summary metrics from those tables. They cannot reconstruct the original joins, timing medians or participant histories. Team documents and individual responses remain private.
