# The Divergent domain model

One term has one meaning. Use these words when you talk to the person and when you write records.

## Glossary terms

This block is generated from the Divergent product glossary by `scripts/gen-domain.sh`. Do not edit it by hand.

<!-- BEGIN GENERATED: glossary -->
| Term | Meaning |
|---|---|
| **Account** | An entity in the world: a company, fund or customer. Not a sign-in account. |
| **Idea** | One piece of work acting on accounts and people. |
| **Project** | A time-boxed push: a month or a wave. Ideas join a project; the project gives them its module. Not a client account. |
| **Workflow** | The stages an idea moves through. |
| **Play** | Ordered steps that move an idea through its workflow. It attaches to an idea, project or goal. |
| **Playbook** | A shared collection of plays. |
| **User** | One sign-in. Not an account. A user can be a member of many organizations and workspaces. |
| **Organization** | The one billable entity: Stripe customer, plan, seats and limits. It holds members and workspaces. |
| **Workspace** | The data wall inside an organization. Nothing crosses between workspaces. Default: one per organization. |
| **Module** | Marketing, Sales or Product. Required on every work record. It decides stages, cycles, seats and price. Mail, Agents and Publishing are not modules. |
| **Profile** | Whose work a record is: a company, a person or a client. Optional; no profile means the whole workspace. Share anything → profile; share nothing → workspace. |
| **Starter, Pro** | The plans. Starter: 1 person, 1 module, 1 workspace. Pro: more. Do not call a plan "Team". |
| **Member** | A person or an agent with a seat in a workspace. "Multi-user" means more than one member. Not a team. |
| **Team** | A named group of members, such as Inbound Sales. A solo founder can make teams. Not the same as having many members. |
| **Output** | One row per thing an idea sends out somewhere: "IG cut → Instagram", "Email 2 → Jane", "v1.2 → users". Fixed columns: destination, version, method, state (planned → scheduled → done, or dropped), date, link or external id. Its document holds caption, notes and CTA. It replaces "channel branch". Not a sub-idea. |
| **Destination** | Where an Output goes: a channel, a person or an audience. |
| **Round** | One numbered group of decisions on an idea: R1, R2 and later rounds. Each decision has a code `R<n>·D<m>`. A round closes when its last decision closes; a closed round makes one job. |
| **Option** | One choice inside a decision. The API and the agent tools call it a variant. A decision holds at most 3 options; a 4th means the decision must split. One option can be the recommendation. |
| **Job** | The work of one closed round, for an agent. It is queued, doing or done. It holds one checklist line per accepted or modified decision, and it is the only item in the Agent queue. |
| **Outcome** | What an agent writes when it completes a job: the outcome object on the idea, in the Outcomes tab. It is free text, with attachments and a comment thread, and the job links to it. |
| **Reference** | A saved outside source in the Library, also called a swipe. It keeps its URL, platform, creator, caption, metrics, transcript and tags. |
| **Collection** | A named group of Library items, with an optional description and labels. It holds references, assets or decision variants. |
| **Request** | A task a person gives to an agent, in the outbox: research, draft_sequence, revise, add_to_play, copy_link, assign, draft_reply or finish_publish. An agent claims it, reports progress and completes it. A request is not a decision. |
| **Decision** | On an idea, a decision sits in a round and holds a question, a recommendation, at most 3 options and an answer. It is open or closed; the job holds the work after it closes. |
<!-- END GENERATED: glossary -->

## Terms the glossary does not hold yet

These are written by hand from the MCP tool descriptions. Remove a row when the glossary adds the term.

| Term | Meaning |
|---|---|
| **Goal** | A result the workspace wants. Projects link to a goal. |
| **Answer** | Accept, modify or drop. Accept is a clean yes. Modify carries a comment, an edit or a picked option. Drop carries a reason. |
| **Asset** | A file on a record: an image, a video, a PDF, an audio file. Its stored file is an artifact, with an id. |
| **Integration connection** | A stored vendor key that agents use through Divergent. Agents never see the key. |

## How the objects connect

The glossary does not draw this. It is written by hand.

```
Organization (billing)
└── Workspace (data wall)
    ├── Goal
    │   └── Project ── sub-project
    │       └── Idea ── sub-idea
    │           ├── Stages (its workflow)
    │           ├── Round R1, R2 …
    │           │   └── Decision R1·D1, R1·D2 … ── options (variants)
    │           │       └── closed round → Job → Outcome
    │           ├── Assets (files)
    │           └── Outputs (what it sends out)
    ├── Playbook ── Play ── steps   (a play attaches to a goal, project or idea)
    ├── Library ── References, Collections
    └── Members (people and agents) ── Teams
```

- A project holds ideas. A sub-idea is an idea with a `parent_id` in the same project.
- A play attached to a project applies to every idea in that project.
- A person answers decisions. When the last decision of a round closes, Divergent makes a job.
- An agent takes the job, does the work and finishes it with an outcome.
