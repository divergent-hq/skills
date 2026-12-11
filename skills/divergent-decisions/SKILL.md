---
name: divergent-decisions
description: "Use before every raise_decision, propose_round or revise_decision call in Divergent. How to plan a round (every decision you can ask now), and how to write one decision: the four parts, one axis, 1 to 3 options that each hold their full text, the decision kind and the content kind, notes in context, when to ask and when to split."
---

# Divergent decisions

A person answers a decision in seconds. Write it so that "accept" is a safe answer.

This skill replaces the `decision-writing` skill that some tool descriptions name. When a tool says "read `decision-writing`", read this skill.

## Which tools

- Use `propose_round` to raise a round of decisions. Use `raise_decision` to add one decision to the idea's next round.
- Do not use `create_round`, `open_round` or `lab_inbox` for decisions. They belong to Lab rounds, a different feature. `capabilities.agent_contract` names them for Lab work only.
  Why: a decision raised through the Lab tools does not become a decision with answers and a job.

## Plan the round first

Work back from the unit of work. Read the idea (`get_idea`), the play attached to it (`get_play`), its rules and decision points, and what the person said. Find each place where the work is ambiguous. Each such place is a decision.

- **A round holds every decision that you can ask now.** Put them all in one `propose_round` call.
  Why: the person answers in one pass. Five rounds with one decision each cost five visits.
- **Start a new round only when an answer changes what you ask next.**
  Why: a question that depends on an open answer is a guess. Ask it after the answer.
- **One decision decides one thing.** Three platform captions are three decisions (D1 Instagram, D2 TikTok, D3 YouTube) in the same round. They are not three parts of one option.
  Why: the person can accept one and change another. One large card hides that choice.
- Before you raise a decision, look for the same question in the past (`search_decisions`). Do not ask again what the person already decided.
- **Raise the fewest decisions: only the ones the person alone can make.** Decide the rest yourself under the play's rules.
  Why: each decision costs the person a visit. A queue of decisions they did not need to see buries the ones they do.
- **Keep one open round per idea.** Open the next round only after the person answers the round it depends on.
- **Never raise a QA finding as a decision.** Fix it, or report it in your answer.

- When the idea has a play, its decision points decide what you ask. To design a play's decision points, load `divergent-play-design`.

## The four parts

The MCP refuses a decision without `question`, `recommendation`, `why` and `if_accept`.

1. **question**: one sentence. It names the one thing to decide.
2. **recommendation** and **why**: the option you pick, and one line of reason. `why` is at most 140 characters.
3. **if_accept**: what happens next when the person accepts. Write it as an action: "The cover goes into the export."
4. **options**: `variants` with `recommended_variant`, or `items`, or `rows`, as the kind needs (see the table).

## Options

- **1 option is a confirmation. 2 is the default. 3 is the most.** The MCP refuses a 4th option.
  Why: a 4th option means you did not decide. When there are more real choices, split them into more decisions in the same round.
- **Each option holds its full text: exactly what ships.** Never write "the same text as A", "see option B" or "as above". The MCP refuses an option that points at another option.
  Why: the person approves the words they read. A pointer approves words they did not read.
- **Options differ on one axis** (the hook, the cover, the time). When two things differ, raise two decisions.
- **Notes go in `context`, never in an option.** Your reasoning, your sources and your signature go in `context`.
  Why: an option ships as written. A note inside it ships too.
- **Always recommend.** `recommended_variant` names your pick. Use `ask` only when you have no view.
- **A label names. A body explains.** `label` is at most 40 characters. A `body_md` starts with a word, never with punctuation.
- **Each option has a summary** of at most 160 characters. Without one, the first sentence of `body_md` is used. An option with only an image or a video must have its own `summary`.

## The decision kind

| kind | Use it when | Options |
|---|---|---|
| `approve` | One thing, yes or no (a script, a send) | usually 1 variant |
| `pick_one` | Choose one of 2 or 3 options | at most 3 variants |
| `pick_several` | Keep some of a list | at most 10 `items` |
| `batch` | Many small answers of one type | at most 12 `rows` |
| `value` | One value to set (a time, a number) | none |
| `ask` | You need the person's input before you can recommend | none |

## The content kind of each option

`text`, `rich`, `email` (needs `subject` and `to`), `image` (needs `aspect`), `video_9x16` and `video_16x9` (need `aspect` and `duration`), `audio` (needs `duration`), `flow` (a mermaid diagram in `body_md`), `carousel` (needs `aspect`), `table`, `link_out`, `live_sample`, `diff`.

- Show the media, not a description of it. Upload the file first (see `divergent-assets`). Then name the artifact in the option's `assets`.
- Media says its `aspect`: a cover is `4:5`, a reel is `9:16`, a landscape video is `16:9`.
- A page or a site is a `link_out`: a `url`, a `16:10` preview image (`preview_artifact_id`) and at most 5 `summary` lines.
- A live HTML sample is a `live_sample`: `html` of at most 64 KB with no script tag.

## After you raise

- Send the person the link to each decision. `propose_round` returns no link. Build it: `public_url` from `capabilities`, then `/app#/idea/<idea code>/decisions/R<n>-D<m>`. For example, R1·D2 of ACME-6 is `/app#/idea/ACME-6/decisions/R1-D2`.
- The person can ask "why?" on a decision. Reply with `reply_to_ask`. To change your recommendation, use `revise_decision`. Revise your own card. Do not raise a second card for the same question.
- A comment or an inline edit is a Modify. Read it with `get_decision` and act on the before and after text.
- When you work under a job and must wait for the answer, use `wait_on_decision` (see `divergent-jobs`).
- **When a new round replaces decisions you raised, name them in `supersedes`.** Give each decision of the new `propose_round` the codes of the earlier open decisions it replaces: `supersedes: ["R1·D2 of ACME-6"]`. Each one closes as superseded by the new decision in the same call. Never leave the old round open.
  Why: an old decision that stays open waits on the person for an answer that no longer matters.
  You can supersede only decisions you raised (`not_raised_by_you`). One refused entry refuses the whole call: nothing closes and no round opens.
- **When a decision you raised is no longer needed and no new round replaces it, ask the person.** On their words, drop it with `answer_decision` `answer: "drop"`, a `reason`, the `relay` of their words and `new_options: false`.
  Why: a drop without `new_options: false` makes a job to find new options.
- Accept a decision yourself only under a guidance rule of the play (`answer_decision` with `guidance_rule`). Otherwise the person answers.
  Why: the play says what an agent may decide. Everything else is the person's decision.

## Example

One axis (the cover), 2 options, images at 4:5, the note in `context`:

```json
{
  "question": "Which cover for the pricing reel?",
  "kind": "pick_one",
  "context": "Both covers use the brand template. Source frames: 00:03 and 00:11.",
  "recommendation": "Cover A: the number is readable at feed size.",
  "why": "The 12-dollar figure is legible at thumbnail size. B hides it behind the face.",
  "if_accept": "Cover A goes into the export and the reel is ready to schedule.",
  "recommended_variant": "a",
  "variants": [
    { "id": "a", "label": "Big number", "kind": "image", "aspect": "4:5", "summary": "A big number fills the frame.", "assets": [{ "artifact_id": "art-cover-a", "medium": "image" }] },
    { "id": "b", "label": "Face and title", "kind": "image", "aspect": "4:5", "summary": "A face with the title beside it.", "assets": [{ "artifact_id": "art-cover-b", "medium": "image" }] }
  ]
}
```
