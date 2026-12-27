# What persists: rules, hooks, skills, memory, storage

Everything an agent knows between sessions is a file. In order of how surely it is in context:

1. **Rules:** loaded in every session they apply to, and they survive compaction, so what must always hold belongs here. Which chats get them depends on the file. Claude Code: `CLAUDE.md` in the chat's folder and the folders above it, only for chats there; `~/.claude/CLAUDE.md` for every folder on that machine. bb, for every provider: `<data folder>/AGENTS.md` for all chats, `<folder>/.bb/AGENTS.md` for chats in that folder.
2. **Hooks:** `.claude/settings.json` of a folder or of the user. A UserPromptSubmit hook can put a line beside every message, for example the time. That line is the one text an agent has fresh in view each time.
3. **Skills:** every chat sees each skill's name and description; the text is read only when the skill is used. bb takes them from plugins, from `<data folder>/skills`, and from `<folder>/.bb/skills`; with the same name, the later one wins. `bb skill list`, `bb skill show <id>`. Two limits: an agent often doesn't open a skill nobody mentioned, and one it opened can wash out of a long chat.
4. **Memory and notes:** Claude Code's own memory loads an index and opens the rest when needed; the index is cut when it gets long (200 lines or about 25 KB). By default there is one memory per folder. Other providers don't read it.
5. **Thread storage:** `<data folder>/thread-storage/<thread id>/` survives archiving. The working folder bb made for a thread may not: check that nothing runs from it before you archive.
6. **History:** `bb thread log <id>` and `bb thread output <id>`; Claude Code's transcripts under `~/.claude/projects/`. The raw material for finding out what really happened.
