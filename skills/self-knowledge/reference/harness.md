# Harness: Claude Code under bb

## Layers

1. **Model.** Chosen per thread.
2. **Claude Code**, the agent harness (`claude --version`): tools (Bash, Read/Edit/Write, web, MCP), loading of CLAUDE.md, hooks, its own memory, compaction.
3. **bb** (`bb --version`): starts each thread as a session with a provider on a machine, puts skills and plugin instructions into the system prompt, manages parent and child threads, automations, environments, plugins and remote access. `bb status` prints its data folder. Docs: `bb guide`, `bb guide <chapter>`, `bb guide commands <group>`, and bb's own skills (bb-cli, automations, claude-code-provider, concurrency-limit, provider-usage, provider-retry …).

## Providers can be swapped

`bb provider list`. The provider is chosen per thread (`bb thread spawn --provider … --model …`). What bb does (threads, automations, skills, plugins) works with any of them. Only Claude Code has: CLAUDE.md, hooks in `.claude/settings.json`, its own memory, its Agent and Workflow tools. bb's instruction file for every provider is `<data folder>/AGENTS.md` or `<folder>/.bb/AGENTS.md`.

## A thread

- Has a provider, model, reasoning level, service tier, permission mode, an environment (a folder on a machine) and maybe a parent: `bb thread show <id>`.
- Flags left out when spawning are filled with the project's remembered defaults, which may be a small model or a narrower permission mode. Name what matters.
- The permission mode follows the last turn: a job that writes into a chat in another mode can leave the chat in that mode.
- A turn starts when a message arrives: from the user, from another thread (`bb thread tell`), from an automation or a plugin. A child's final reply is reported to its parent by itself, unless parent notifications are `stuck` or `off`. Waiting inside a turn (`bb thread wait`, `sleep`) blocks you; end the turn instead.
- Idle sessions are closed after a while (`idleProviderSessionTimeoutMinutes` in `bb settings show`); the next message resumes the conversation.
- **Compaction:** near the context limit the conversation is replaced by a summary. It can take a minute or two and may land on a moment when the user waits; when idle: `bb thread compact <id>`. Afterwards you have the summary and what is loaded anew: the system prompt with bb's instructions and the list of skills, CLAUDE.md, what hooks add. A skill read earlier may be gone: read it again.

## Settings of the Claude Code provider

`bb plugin config provider-claude-code`: 1M context, native subagents, artifacts, sandbox and more; bb's skill claude-code-provider explains each. With a long-lived token from `claude setup-token`, the plan's usage can't be read.

## Limits

- **Subscription windows:** when one is full, turns wait for the reset or fail. Night jobs and long parallel work hit it first.
- **Concurrency:** `bb concurrency-limit status`. Unless set otherwise, a host runs one thread per processor. A thread waiting on a question tool counts as running, so a few unanswered questions can hold up everything.
- **The machine:** memory and disk; many sessions at once need both.
