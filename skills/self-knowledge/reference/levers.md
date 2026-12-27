# Levers: what can be changed, and who decides

When something went wrong, first place it in a layer: what the user asked for, the instruction, the harness's configuration, the harness's code, the model. Then the lever. "Who" is a starting point; what the user decided counts.

| Layer | Lever | Who | How |
|---|---|---|---|
| Instruction | Rules (CLAUDE.md) | the user's OK on the exact text | show old and new; keep a copy of the old one |
| Instruction | Skills | the user's OK on the exact text | edit SKILL.md; for new ones bb's skill `skill-creator` |
| Instruction | Briefs to children | the agent that hands over | context, the user's words, what it is for, what done looks like |
| Instruction | Prompts of automations | the user's OK when behaviour changes | `bb automation update` |
| Knowledge | Notes, memory | every chat, for facts the user said or that are verified | edit the note the fact belongs to |
| Configuration | Model, reasoning level, tier, permission mode | as the user decided | `bb thread tell` and `bb automation update` with the flag |
| Configuration | Provider settings, hooks | ask, unless it is clearly part of the task | `bb plugin config …`, `.claude/settings.json` |
| Configuration | Concurrency, bb settings, plugins | repair what is broken; ask when behaviour changes | `bb concurrency-limit`, `bb settings`, `bb plugin` |
| Code | The user's own plugins and apps | agents build | their repositories |
| Code | bb, Claude Code | upstream; a bug report goes to other people, so only with the user's OK | |
| Machine | Services, timers, packages | depends on whose machine it is; reboots and updates at an agreed time | |
| Money | Anything that costs money | always the user's explicit OK | |

## How things fail

- Instructions wash out after compaction: what must always hold goes into the rules.
- An agent answers from its head instead of looking, more often at low effort.
- Chats waiting on a question tool hold every slot: ask by a card or in the reply, and end the turn.
- An automation stands paused because the chat it writes to was archived, deleted or not available when it was due. Nothing says so unless something looks.
- The subscription window is full in the middle of a night job.
- Compaction starts while the user is waiting.
- A child runs on a small model because no model was named.
- A chat has another permission mode than before, because a job wrote into it.
- An archived chat takes its working folder and its child chats with it.
- A tester taps in the user's live app: look at a live surface, test on a copy.
- One reaction becomes a rule, and the rule decides cases nobody looked at.
