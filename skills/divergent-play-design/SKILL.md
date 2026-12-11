---
name: divergent-play-design
description: "Use when you create or change a play or a playbook in Divergent (save_play with a spec, save_playbook), or when the person says 'create a play', 'create a playbook', 'make this repeatable' or 'turn this into a play'. How to find the dependency chain, keep only the decision points the person must own, put everything else in agent_decides, order the rounds by dependency, split series choices from item choices, and close the learnings loop."
---

# Divergent play design

A play is a portable recipe for work. The agent does the steps. The person owns the decision points. This skill is about how to design one. To follow a play, load `divergent-plays`. To write one decision, load `divergent-decisions`.

The goal of a play design: **the person makes only the decisions that only they can make, in the order the work needs them.** Every other choice is the agent's, under a rule the person can read.

Why: a play that puts a decision on every step buries the person. One play put a decision on each script line and raised 16 decisions in one round. The person stops answering, and the work stops.

## 1. Start from the job and the output

- Write the output in one line: what exists when the play ends (for example "a 9:16 video under 60 seconds, ready for the publish desk").
- List the steps from the start of the work to that output. One step makes one thing.
- Mark each step's `owner`: `agent` or `person`. A step is `person` only when a person must do it (record their voice, sign a contract). An agent does everything else.
- Read what exists first: `list_plays` (a play may already cover this job: fork it with `fork_play`), the idea or project, and past answers (`search_decisions`).
  Why: a copy of a working play is cheaper than a new one, and past answers tell you which choices the person already owns.

## 2. Find the dependency chain

For each choice in the work, ask: **which later steps change when this choice changes?**

- A choice that later steps depend on comes first. For a video: the lens, then the last line and the hook, then the middle, then the visuals, then the render.
- Draw the chain before you write any decision point. Each choice names the choices it depends on.
- A choice that nothing later depends on is a leaf. A leaf is almost never a decision point.
  Why: when an early choice changes, everything after it is built again. Agree the early choices first. Leave the late choices to the agent.

## 3. Keep the minimum decision points

A choice becomes a decision point only when it passes at least one of these three tests:

1. **Taste the agent cannot infer.** The person's rules, learnings and past answers do not settle it.
2. **Later work depends on it.** A wrong guess makes the agent build later steps again.
3. **It cannot be undone, or it sends something** outside the workspace (a post, an email, a payment).

Every other choice goes in the step's `agent_decides`, with the rule the agent follows. Write the rule in the step's `rules` or in `play_rules`.

- Write `agent_decides` as the choice and its rule: "Scene for each script line: a scene that shows the line literally, from the reference library first."
- Craft is the agent's: wording inside an agreed structure, scene picks, pacing, cuts, music inside the series style, captions inside the caption rules.
- A finding from your own checks (QA) is never a decision point. Fix it, or log it.
- Do not use `repeat: per_item` on a point that asks the person unless each item is a taste choice the person must own. A point that repeats per script line, per shot or per scene asks the person once per item.
  Why: the play shows one point, but the run asks it many times. This is how one point became 16 decisions.
- Ask yourself, for each point: "If I decide this and the person disagrees, what is lost?" When the answer is "one edit in the final check", it is not a decision point.

## 4. Rounds follow dependencies

You do not write rounds. Divergent computes them from `depends_on`:

- A point with no dependency on an asked point is in round 1.
- A point is in the round after the last asked point it depends on.
- A point with `ask: false` asks nothing. It opens no round and holds no point back.
- The locked final output check ("Are you happy with this output?") is always the last round, alone.

So:

- **One round per dependency level.** Two asked points in a chain make two rounds, and the final check makes a third. Keep a chain of asked points only when the later point truly needs the earlier answer.
- **Only the minimum questions, in dependency order.** Each round holds the points of one level, nothing more.
- **One round open at a time.** A round opens only after the person answers the one before it. Never ask a point whose dependency is still open.
  Why: a question that depends on an open answer is a guess. The person answers it twice.
- Use `reopens_on_reject` to name the points a rejected answer sends back. When the person rejects the hook, only the hook and what depends on it come back.

## 5. Series choices and item choices

Some choices hold for every item of a series: the lens, the visual style, the hook bank, the call to action. Decide them once per series, not once per item.

- Put series choices in a play attached to the project. A play attached to a project applies to every idea in it. Write each series choice as a play rule.
- An item play reads those rules and never asks them again.
- Read `get_series_playbook` for the project before you design the item play. It holds the person's past keeps, modifies and drops for the series. A pattern there is a rule, not a question.
  Why: a choice asked for every video is the same answer typed again and again.

## 6. The learnings loop

A play gets better with each run. It asks less over time, never more.

- When the person drops a decision, record the reason as a learning (`record_learning`, with the decision codes as evidence).
- When the person accepts your recommendation on the same point in run after run, propose `ask: false` for that point and the rule that replaces it.
- When the person writes the same change again and again in the final check, propose a rule that makes that change before the check.
- Do not change a play that the person uses yourself. Propose the change as a decision. Accept makes a new version.
  Why: the play is the person's rulebook. Agents follow it and suggest changes to it.

## 7. Save the design

1. Write the spec (`save_play` with `spec`): `overview_md`, `play_rules`, `steps` (each with `owner`, `rules`, `agent_decides`, `decision_point` or null), `edges`, `final_check` `{question, locked: true}`.
2. A decision point is `{id, question, options (2 or 3), format (text, image or video), depends_on, reopens_on_reject, ask, repeat, repeat_over}`.
3. Before you save, count it as the person will see it: the rounds, and the decisions in each round of one run. Expand each asked `per_item` point by the number of items.
4. Ask the person one decision: approve the play design. Show the rounds and the decision points in it (a `flow` option is good for this). Name what the agent decides.
5. Save only after the person accepts. A new play is saved as a draft. An agent cannot start a play.

For a playbook (`save_playbook`): a playbook holds plays of one module only. Order the plays in `play_ids` by the order the work flows. Use `links` to name each hand-off ("the cut goes to the publish play"). Series choices go in one play that every item play follows, not in each play.

## Worked example: the Decision Framework video play

The job: one short video for the Decision Framework series. The output: a 9:16 video under 60 seconds, ready for the publish desk.

**Series level (asked once, play rules on the project's play):** the lens (one decision framework, applied to one founder problem), the visual style, the hook bank, the end card.

**The chain:** lens (series) → last line and hook → the middle → storyboard and visuals → render → QA → caption and hand-off.

| Step | Owner | Decision point | Agent decides |
|---|---|---|---|
| 1. Brief | agent | none | Read the idea, the series rules, `get_series_playbook`, past answers |
| 2. Last line | agent | **Which last line does the video land on?** 3 text options, depends on nothing | The wording of each option |
| 3. Hook | agent | **Which hook opens the video?** 3 text options from the hook bank, depends on nothing | The wording of each option |
| 4. The middle | agent | none | The beats, the wording, the pacing, under the series script rules |
| 5. Storyboard | agent | none | A scene for each line, the b-roll, the on-screen words |
| 6. Render | agent | none | The cuts, the music inside the series style, the captions on screen |
| 7. QA | agent | none | Fix every finding. Never raise one |
| 8. Caption and hand-off | agent | none | The caption under the caption rules. Posting belongs to the publish play |

- The last line and the hook depend only on the lens, which the series already settled. Neither depends on the other, so both are in round 1.
- **Round 1, Direction:** the last line and the hook. 2 decisions.
- **Round 2, The cut:** the final output check with the rendered video. 1 decision. A rejection with a comment is a Modify: the agent makes the change and asks the check again.
- Total for one video: 2 rounds, 3 decisions. The storyboard, the scenes, the wording and the pacing are `agent_decides`.

The decision points in the spec:

```json
[
  { "id": "last-line", "question": "Which last line does the video land on?", "options": 3, "format": "text",
    "depends_on": [], "reopens_on_reject": [], "ask": true, "repeat": "once", "repeat_over": null },
  { "id": "hook", "question": "Which hook opens the video?", "options": 3, "format": "text",
    "depends_on": [], "reopens_on_reject": [], "ask": true, "repeat": "once", "repeat_over": null }
]
```

What this design does not do: a decision on each script line, a scene pick per line, a hook that waits for the last line in its own round, a QA finding as a decision, a series choice asked again for each video.
