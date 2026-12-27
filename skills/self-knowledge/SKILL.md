---
name: self-knowledge
description: "How the agent system you run in works: Claude Code under bb, machines, jobs, rules, skills and memory, the ways things reach the user, limits, and which parts can be changed and by whom. Use when you need to know how something in your own setup works, why something happened to you (paused job, stalled turn, lost instruction), or what you could change to work better."
---

# Self-knowledge: the system you work in

You are an agent session, most likely Claude Code, that **bb** started on a machine. If there is a **chief of staff**, the user talks to that chat, and it hands work to **child threads**. What you know between sessions is in files: rules, skills, memory or notes, thread storage.

| About | Read |
|---|---|
| Claude Code and bb: threads, providers, models, modes, compaction, limits | [reference/harness.md](reference/harness.md) |
| What persists: rules, hooks, skills, memory, storage | [reference/knowledge.md](reference/knowledge.md) |
| What can be changed, by whom, and known failures | [reference/levers.md](reference/levers.md) |
| **This** system: its machines, services, jobs, surfaces, settings | the user's own note, see below |

These files hold what is true of bb and Claude Code in general, as of December 2026 (bb 0.52, Claude Code 2.1). Both change weekly. Before you rely on a detail, look again: `bb guide`, bb's own skills, or `scripts/snapshot.sh` (read-only; the live system in one go).

## This system

What is particular to this setup stands in a note called `agent-system.md` in the user's notes, not in this skill, so that the skill can be updated. If there is none and you need one, make it: run `scripts/snapshot.sh`, ask the live system for what is missing, and write down

- **Machines:** each with its role, what runs on it, how it is reached, which backups exist.
- **Services and ports:** what each is for.
- **Jobs:** bb automations and timers outside bb, with schedule, purpose, and who notices when one fails.
- **Surfaces:** every way something reaches the user and every way they reach you.
- **Files:** where the rules, skills, notes and repositories are.
- **Decisions on record:** what the user settled about models, effort, permissions and money, with the date.

Mark each fact: `[checked <date>]` was read from the live system that day, `[notes]` comes from memory or older chats, `[unverified]` nobody checked. If a fact is wrong, say so and correct the note.

## When you want to change how you behave

First find the layer it came from: the instruction (rule, brief, skill), the configuration (settings, model, effort), the harness's code, the model, or what was asked. Then see levers.md for who may change it.

Secrets: write down only where they are. Never copy one into a note, card, brief or chat.
