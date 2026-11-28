# The Divergent domain model

One term has one meaning. Use these words when you talk to the person and when you write records.

## How the objects connect

```
Organization (billing)
└── Workspace (data wall)
    ├── Goal
    │   └── Project ── sub-project
    │       └── Idea ── sub-idea
    │           ├── Stages (its workflow)
    │           ├── Round R1, R2 …
    │           │   └── Decision R1·D1, R1·D2 … ── options (variants)
    │           │       └── closed round → Job
    │           ├── Assets (files)
    │           └── Outputs (what it sends out)
    ├── Playbook ── Play ── steps   (a play attaches to a goal, project or idea)
    ├── Library ── References, Collections
    └── Members (people and agents) ── Teams
```

- A project holds ideas. A sub-idea is an idea with a `parent_id` in the same project.
- A play attached to a project applies to every idea in that project.
- A round holds decisions. A person answers decisions. When every decision of a round is closed, Divergent makes a job.
- A job is the work that the answers ask for. An agent takes the job, does the work and finishes it with an outcome.

## Terms the MCP uses

| Term | Meaning |
|---|---|
| **Goal** | A result the workspace wants. Projects link to a goal. |
| **Project** | A container of ideas for one body of work, in one module. |
| **Round** | One set of decisions on an idea, coded R1, R2 and so on. The person sees one round at a time. |
| **Decision** | One question for a person, with a recommendation, a reason and what happens on accept. Coded R1·D2 of an idea. |
| **Option** | One answer that a decision offers (a `variant`). It holds the full text or media that ships. |
| **Answer** | Accept, modify or drop. Accept is a clean yes. Modify carries a comment, an edit or a picked option. Drop carries a reason. |
| **Job** | The work that a closed round asks for. States: queued, doing, done. One holder at a time. |
| **Outcome** | What a finished job made or changed. It is written on the idea. |
| **Asset** | A file on a record: an image, a video, a PDF, an audio file. Its stored file is an artifact. |
| **Reference** | A Library item from a URL (a post, a video, a page) that work can learn from. Also called a swipe. |
| **Collection** | A named group of Library items. |
| **Request** | Work a person hands to agents from the Agent queue, for example an integration key import. |
| **Integration connection** | A stored vendor key that agents use through Divergent. Agents never see the key. |

## Glossary terms

This block is generated from the Divergent product glossary ("Product objects") by `scripts/gen-domain.sh`. Do not edit it by hand.

<!-- BEGIN GENERATED: product objects -->
| Term | Meaning |
|---|---|
| **Account** | An entity in the world: a company, fund or customer. Not a sign-in account. |
| **Idea** | One piece of work acting on accounts and people. |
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
<!-- END GENERATED: product objects -->
