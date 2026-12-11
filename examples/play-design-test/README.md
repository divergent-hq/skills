# Play design test (DIV-1797)

A test play for a short video, built only from `skills/divergent-play-design/SKILL.md`. It is a draft document. It was never saved to Divergent (no `save_play`). The install scripts copy only `skills/`, so this folder does not ship in the pack.

The bound for this test: at most 2 rounds and at most 4 founder decisions for one short video. This bound is a test of the worked example. It is not a rule of the skill.

Result, from `checkSpec` (apps/edge/src/core/play_spec.ts) and `rounds` (specRounds.ts) in the Divergent repo:

| Play | Rounds | Founder decisions per run | Asked per-item points |
|---|---|---|---|
| `feature-demo-short.play.json` (this test) | 2: promise + hook, then the final check | 3 | 0 |
| The skill's worked example (Decision Framework video) | 2: last line + hook, then the final check | 3 | 0 |
| Planted failure: the hook depends on the last line | 3: last line, hook, final check | 3 | 0 |

The planted failure proves the count is real: one dependency between two asked points adds a round.
