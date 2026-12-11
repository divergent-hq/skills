# Changelog

## 0.02.001 (11 Dec 2026)

- `divergent-decisions`: name the decisions a new round replaces in `supersedes` on `propose_round`; drop a decision that is no longer needed with `new_options: false` on the person's words; raise only what the person alone can decide; one open round per idea; never raise a QA finding as a decision (DIV-1796).

## 0.02.000 (11 Dec 2026)

- `divergent-play-design` (new): design a play or a playbook. Start from the job and the output, find the dependency chain, keep only the decision points the person must own, put everything else in `agent_decides`, rounds by dependency level with one round open at a time, series choices once per series, the learnings loop. Worked example: the Decision Framework video play (Direction, The cut).
- `divergent`: the router sends "create a play" and "create a playbook" to `divergent-play-design`.
- `divergent-plays`, `divergent-decisions`: one line each that points to `divergent-play-design`.

## 0.01.000 (28 Nov 2026)

First version.

- `divergent`: start of a session (`whoami`, `capabilities`, declare your model), Divergent as the source of truth for decisions, how to talk to the person, the domain model, which skill next.
- `divergent-decisions`: a round holds every decision you can ask now. 1 to 3 options. Each option holds its full text. Notes go in `context`. One decision decides one thing.
- `divergent-grilling`: Matt Pocock's `grilling`, applied to Divergent.
- `divergent-jobs`: the job lifecycle, the 3 core truths of job pickup, 3 example setups.
- `divergent-plays`: steps, autonomy, when you must still ask.
- `divergent-assets`: file uploads, libraries, references and collections.
- `divergent-keys`: keys go only through `submit_integration_key`.
- `install/`: one script per client (Claude Code, Codex, opencode, Hermes Agent).
