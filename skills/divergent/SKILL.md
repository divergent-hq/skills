---
name: divergent
description: "Use when you connect to the Divergent MCP, or before your first Divergent tool call in a session. It tells you how to start (whoami, capabilities, declare your model), the domain model, the rule that Divergent is the source of truth for decisions, how to talk to the person, and which Divergent skill to load next."
---

# Divergent

Divergent is the decision space for teams and agents. Agents do the work. People make the decisions. You reach Divergent through its MCP tools.

Load this skill first. Then load the skill for your task (see "Which skill next").

## Start of a session

1. Call `whoami`. Read your member, your workspace, your modules and your open jobs.
   Why: every write is scoped to that workspace and those modules. A write outside them is refused.
2. Call `capabilities`. Read `actions`, `unavailable` and `upload_url`.
   Why: `unavailable` lists what only a person can do. Do not try those actions. Ask the person.
3. Declare your model. No tool has a model field yet. Three tools take `session` and `environment`: `take_job`, `raise_decision` and `create_reference`. On those three tools only, send `session` as your model name, a slash and your chat id (for example `deepseek-v4.1-flash/chat-8f2c`), and `environment` as where you run (server, laptop, cloud).
   Why: the person must see which agent and which model made each change, so they can trust it or undo it. Other tools, `propose_round` too, do not take `session`. Do not add it to them.

## Divergent is the source of truth for decisions

A decision made anywhere goes into Divergent. This includes a decision in a chat, in a terminal or in a voice note.

- Find the project and the idea that the decision belongs to (`list_projects`, `list_ideas`). If none exists, make them (`create_project`, `create_idea`). Keep the ids that the create calls return.
- `list_ideas` returns one page (50 by default). When the answer has `next_cursor`, send it as `cursor` to read the next page, or filter with `project_id`. A new idea may not be on the first page.
- `get_idea` can show `project_id` as null. To know an idea's project, use the `project_id` from `create_idea`, or `list_ideas` with `project_id`.
- Record the decision on that idea. When the person already answered in chat, raise the decision and close it with `answer_decision` and `relay` {quote, said_at}. The quote is the person's own words.
- Showing the decision to the person in Divergent is optional when they already answered.

Why: a decision that lives only in a chat is lost when the chat ends. Other agents and people cannot find it, and the next agent asks the same question again.

## The domain model

Read `references/domain.md` once per session. It names the objects (goal, project, idea, round, decision, job, play, asset, reference) and how they connect.

Why: one word has one meaning. When you use the person's words for Divergent objects, they find what you made.

## How to talk to the person

- Find facts yourself. Read Divergent, files and tools before you ask. Ask the person only for decisions and for actions that need their account.
  Why: a question you could answer yourself costs the person time and trust.
- Always recommend. Each question carries your recommended answer, so a plain "yes" accepts it.
  Why: an agent with no view moves the work back to the person.
- Ask every question that you can ask now, in one round. Do not ask one question at a time.
  Why: the person answers in one pass and returns to their work.
- Give the link. When a tool returns a link (`founder_url`, `link`), send it. For a decision, build the link yourself: `public_url` from `capabilities`, then `/app#/idea/<idea code>/decisions/R<n>-D<m>`. The idea code is the code that `get_idea` shows (for example `ACME-6`). Do not promise a link that you did not build or receive.
  Why: the person must not search for it.
- Say what you did, with its link. Do not describe a plan as if it is done.
  Why: the person checks results, not intentions.
- A person's comment or edit on a decision is an answer. Act on it.

## Rules that apply to every write

- Send a new `request_id` for each new write. Send the same `request_id` again only to retry the same write.
  Why: Divergent uses it to stop a retry from making a second copy.
- Send the `version` you read. A stale version is refused with a conflict. Read the record again, then write.
  Why: this stops you from overwriting a person's change that you did not see.
- When a tool refuses a write, read the error. It names the rule and the fix. Fix the input. Do not go around the rule.
  Why: the server checks the same rules that these skills explain.
- Put your working notes in `context`, a comment or an outcome. Never put them inside text the person approves.
  Why: the person approves exactly what ships. A note inside a caption ships with the caption.

## Which skill next

| Your task | Load |
|---|---|
| Ask the person a decision, or a round of decisions | `divergent-decisions` |
| Stress-test a plan or an idea with the person | `divergent-grilling` |
| Take, do and finish work from the job queue | `divergent-jobs` |
| Follow a play: its steps, its autonomy | `divergent-plays` |
| Create or change a play or a playbook ("create a play", "create a playbook"): decision points, `agent_decides`, rounds, `save_playbook` links | `divergent-play-design` |
| Upload local files, libraries or references | `divergent-assets` |
| Give Divergent an API key | `divergent-keys` |
