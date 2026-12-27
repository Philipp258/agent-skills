# Agent skills

Skills for a personal agent: how to judge what someone wants, how to talk with them, and how the system the agent runs in works.

A skill is a text file an agent opens when it has a task the skill is for. These are short on purpose. Most hold a few lines on what to weigh and some examples, instead of rules: a rule decides cases nobody has looked at, an example shows what to look for. The examples are made up.

They were written for Claude Code in [bb](https://getbb.app), a free app that runs agents as chats on your own machine. The ones called `judge-…` need neither; `SKILL.md` files work in Claude Code alone and in other agents that read them.

## What is here

**Judging**

| Skill | For |
|---|---|
| [judge-telling](skills/judge-telling/SKILL.md) | what the user needs to hear right now, and how much |
| [judge-effort](skills/judge-effort/SKILL.md) | how much time, testing and polish a task is worth |
| [judge-building](skills/judge-building/SKILL.md) | building something: what to decide, what to ask, what to reuse |
| [judge-messages](skills/judge-messages/SKILL.md) | writing to other people for the user: what goes in, what stays out |
| [judge-used-finds](skills/judge-used-finds/SKILL.md) | second-hand finds: which are worth showing |
| [judge-drum-songs](skills/judge-drum-songs/SKILL.md) | songs to play along to on the drums: which are fun to play |

**Talking by voice**, with [Dictate & Delegate](https://github.com/Philipp258/dictate-and-delegate) and its service [dd-link](https://github.com/Philipp258/dd-link)

| Skill | For |
|---|---|
| [voice-app](skills/voice-app/SKILL.md) | answering calls and dictated messages |
| [dictate-and-delegate-talker](skills/dictate-and-delegate-talker/SKILL.md) | a second, fast chat that only talks while the chief works. You set it up yourself: tell a chat below the chief's that it is the talker, and point dd-link at it. An older arrangement, rewritten for dd-link and not used in real calls that way. One chat with `voice-app` is simpler. |

**The system itself**

| Skill | For |
|---|---|
| [self-knowledge](skills/self-knowledge/SKILL.md) | how bb and Claude Code work together, what persists, what can be changed and by whom, how things fail. It has the agent keep the facts about your own machines in your notes. |

**In other repositories**, because they belong to what is there. Don't copy these from anywhere else: a copy in your skills folder hides the original and stops being updated.

| Skill | Comes with |
|---|---|
| chief-of-staff, self-learning | [agent-system](https://github.com/Philipp258/agent-system), the whole setup these skills are part of |
| desk, desk-cards, findings | [Desk](https://github.com/Philipp258/bb-desk), the inbox and task list for bb. Installed with it. |

## Install

Take all or only some.

```sh
git clone https://github.com/Philipp258/agent-skills.git
cd agent-skills
```

- **bb:** `bb status` prints the data folder. Link the skills into its `skills` folder:

  ```sh
  mkdir -p "<data folder>/skills"
  ln -s "$PWD"/skills/* "<data folder>/skills/"
  ```

  If a folder with the same name is there already, move it away first; otherwise the link lands inside it and nothing changes.

- **Claude Code alone:** the same with `~/.claude/skills`.

`git pull` then updates them. To change one, copy its folder there instead of linking it.

An agent sees the name and description of each skill in every chat and opens the text when it finds that it fits. It doesn't always. If one matters to you, name it in your own instructions.

## Yours

What is particular to you doesn't belong in these files: who you are, your machines, examples from your life. Keep it in your notes, or in skills of your own beside these.

MIT, see [LICENSE](LICENSE).
