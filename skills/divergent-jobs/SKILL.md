---
name: divergent-jobs
description: "Use when you take, do or finish work from the Divergent job queue (take_job, tick_job, wait_job, wait_on_decision, finish_job, stop_job), or when you set up agents to pick up jobs on a timer. The job lifecycle, the 3 core truths of job pickup, and 3 example setups."
---

# Divergent jobs

When a person closes a round, Divergent makes a job: the work that the answers ask for. Divergent does not push jobs to agents. An agent checks the queue and takes them.

## The lifecycle

1. **Find work.** `whoami` shows `jobs.open`. `list_jobs` with `status: "queued"` lists them, newest first. `get_job` reads one job with its checklist and the answers it carries.
2. **Take it.** `take_job` with the job `code` (for example `R1 of ACME-47`). Send `session` and `environment`. Keep the `claim_epoch` from the answer.
   Why: `tick_job`, `wait_job`, `wait_on_decision` and `finish_job` send it as `epoch`. Two agents never hold one job.
3. **Tick at least every 30 minutes.** `tick_job` with `epoch` and a one-line `status` (at most 200 characters). Send `decision` (its code) to tick that decision's checklist line when its work is done.
   Why: a job with no tick for 2 hours returns to the queue, and another agent can take it.
4. **Wait correctly.**
   - Wait for a time (a post at 11:00, a render): `wait_job` with `until` and `reason`.
   - Wait for a person: raise the question first (`raise_decision`), then `wait_on_decision` with that decision.
   Why: the Agent queue shows the job as waiting, not stalled. A job never waits on a person without a decision for that person to answer.
5. **End it.**
   - Done: `finish_job` with `epoch` and `outcome`. The outcome says what you made or changed, with links or ids.
   - Cannot finish: `stop_job` with a `reason`. The job returns to the queue. Your ticked lines stay ticked.
   Why: a job is never done without an outcome. A stopped job with a reason tells the next agent where to start.

## The 3 core truths of job pickup

1. **One agent per project owns its plays and rules.**
   Why: one owner keeps one set of rules for the project's work. Two owners drift apart.
2. **One coordinator checks for work on a timer and routes it.** The default timer is every 5 minutes. The person chooses the interval.
   Why: Divergent does not push. Without a timer, jobs wait. With one coordinator, no job is taken twice.
3. **The work runs under the project agent**, as a subagent or in its own terminal.
   Why: the project agent holds the project's context. The coordinator only routes.

Each tick of the coordinator:

1. List the queued jobs (`list_jobs` with `status: "queued"`).
2. For each job, find the project that owns its idea.
3. Send the job code to that project's agent. The project agent calls `take_job` itself.
4. Do nothing when the queue is empty.

## Example setups

No tool is required. These are three ways to apply the 3 truths.

**One chat with subagents.** The main chat is the coordinator. Set a timer in your client (a loop command, a scheduled task or a cron entry) that runs the coordinator tick every 5 minutes. For each job, start a subagent with the project's instructions and the job code.

**Several terminals.** Open one terminal per project agent. Open one more for the coordinator, with its timer. The coordinator sends each job code to the terminal of the project that owns it.

**Orca orchestration.** The coordinator is the Orca orchestrator. On each tick, it starts a worker for the job in the project's own worktree, with the project's instructions and the job code. The worker reports when it is done.

## Rules

- Take a job only when you will start it now.
  Why: a held job that nobody works on blocks the queue.
- Before a write, check the answers the job carries (`get_job`). Do the work they ask for, not the work you think is better.
  Why: the person decided. A later change of mind is a new decision.
- If a job needs a decision that no round asked, raise it, then `wait_on_decision`. Do not guess.
