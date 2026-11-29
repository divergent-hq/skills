---
name: divergent-grilling
description: "Use when the person brings a plan, decision or idea to stress-test, or uses any 'grill' trigger phrase, and the work lives in Divergent. Grill them a round at a time until you reach a shared understanding, and record every settled decision in Divergent."
---

# Grilling

Adapted from the `grilling` skill by Matt Pocock (https://github.com/mattpocock/skills, `skills/productivity/grilling`), MIT License, Copyright (c) 2026 Matt Pocock. The text below is his, almost word for word. The Divergent parts are marked "In Divergent".

Interview the user relentlessly until you reach a shared understanding. Map this as a **design tree**: every decision branches into the decisions that hang off it.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled: the questions you can ask _now_ without guessing at answers you haven't heard yet. Ask the whole frontier in one round: number each question and give your recommended answer. Then wait for the user's answers before the next round.

Format a round like so:

```
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>
```

Word each question so "yes" accepts your recommended answer.

Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.

Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (filesystem, tools, etc.), dispatch a sub-agent with a fresh context window to find it; don't ask the user for anything you could look up yourself. Don't block on it: a running exploration is an unsettled prerequisite, so only the questions downstream of it wait for the sub-agent to report; ask the rest of the frontier now. The _decisions_ are the user's: put each to them and wait.

The session is done when the frontier is empty: every branch of the design tree visited, nothing left silently assumed. Do not act on it until the user confirms you have reached a shared understanding.

## In Divergent

- **Facts from Divergent first.** Before a round, read what Divergent already holds: the idea (`get_idea`), its play (`get_play`) and past answers (`search_decisions`).
  Why: a question the user already answered in Divergent is a question you could look up.
- **Record each settled decision.** After each round, record the answers on the idea. Raise each decision with `propose_round`, then close it with `answer_decision` and `relay` {quote, said_at}, with the user's own words. When no idea exists yet, make the project and the idea first (`create_project`, `create_idea`).
  Why: Divergent is the source of truth for decisions. A grilling that lives only in the chat is lost when the chat ends.
- **The round can run in Divergent.** When the user wants to answer in Divergent, send the round with `propose_round` and give them the link to each decision (see `divergent-decisions`). Follow `divergent-decisions` for each question: one thing per decision, at most 3 options, each option its full text.
- **A fact is not a decision.** When a fact settles a question, write the fact and its source in `context`. Do not raise it as a decision.
  Why: the user decides. The user does not confirm facts you found.
