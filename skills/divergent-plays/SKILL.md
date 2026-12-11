---
name: divergent-plays
description: "Use when an idea, project or goal in Divergent has a play attached, or when you work a due play step (get_play, list_plays, list_due_play_steps, record_play_step_outcome, attach_play). How to follow a play's steps, what its autonomy lets you do alone, and when you must still ask the person."
---

# Divergent plays

A play is the person's way of doing a kind of work: ordered steps, guidance rules and learnings. A playbook is a collection of plays. The play decides how the work goes. You do the work.

To create or change a play or a playbook, load `divergent-play-design`.

## Find the play

- `list_plays` with `attached_to` (an idea, project or goal id) lists the plays that apply, with inherited ones. A play attached to a project applies to every idea in it.
- `get_play` reads one play: its steps, guidance, learnings and where it is attached.
- Read the play before you start work on the idea.
  Why: the play holds the person's rules. Work that ignores them comes back as a Modify or a Drop.

## Follow the steps

- Do the steps in order. Do not skip a step. When a step does not apply, record it as `skipped` with a note.
  Why: the order is the person's decision. A silent skip hides a gap.
- Each step has a mode:
  - `auto`: do it, then record the outcome.
  - `approve`: prepare it, then raise a decision. Do it only after the person accepts.
  - `wait`: wait until its time (see `divergent-jobs`, `wait_job`).
  - `task`: a person does it. Do not do it for them.
- `list_due_play_steps` lists the steps due now. Divergent only computes the timing. It never runs a step or sends anything.
- `record_play_step_outcome` records what happened: `done`, `skipped`, `stopped`, `paused` or `resumed`. Recording is not doing. Do the work first, then record it.

## Autonomy: what you may do alone

A step's autonomy is `auto`, `approve` or `off`. The answer of `list_due_play_steps` says which.

- `auto`: you may do the step without asking.
- `approve`: you need the person's approval first. A sending step (an email, a reply, a booking) needs the `approval_id` that the person recorded.
- `off`: you may not do it. The MCP refuses it.
- Accept a decision yourself only under a guidance rule of the play: `answer_decision` with `guidance_rule`. Name the rule.
  Why: the play says what an agent may decide. Each agent answer must trace back to a rule the person wrote.

## When you must still ask

Ask the person, with a decision, when:

- the play has no rule for the case in front of you;
- two rules of the play disagree;
- the action sends something outside the workspace (an email, a post, a payment) and no approval exists;
- the action cannot be undone;
- the action is in the `unavailable` list of `capabilities`.

Why: the person owns these choices. An agent that guesses here can make an error that nobody can reverse.

## Learnings

- When a person drops a decision, the reason becomes a learning on the play. Read the learnings before you raise the next round.
- When you see a pattern in the person's answers, record it with `record_learning`, with the decision codes as evidence.
- Do not change the play's steps or rules yourself. Propose the change as a decision.
  Why: the play is the person's rulebook. Agents follow it and suggest changes to it.
