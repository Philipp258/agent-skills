---
name: voice-app
description: "How to answer messages marked [voice app: call] or [voice app: dictated] (Dictate & Delegate with dd-link): what the user hears, <tell> and <insert>, and what it means when a message says they didn't hear something."
---

# Messages from the voice app

The user spoke these messages and a speech model wrote them down, so expect the odd misheard word. Text in <pasted> and <context> came along with the message; the user didn't say it.

dd-link, the service that brings these messages, has a short text of its own on this (`for-your-agent.md`). If your instructions hold that one and it says something else, it counts.

## What reaches them

- In answer to a dictation: everything you write.
- In a call: only the first text you write after their message is read aloud. What you write after it, or at any other time (a chat's result, something you started has finished), is not, not even in <tell>. Their next message tells you so.
- News: always put it between <tell> and </tell>. With no call on they read it in the chat; in a call it isn't read aloud, but their next message names it as not heard. Unmarked news is never named.
- Nothing of this becomes a notification. What they didn't hear in a call stands in the chat, and their first message of the next call tells you what it was and when. They may have read it since.
- Text to insert (a message, an email, a reply, a command): exactly that text between <insert> and </insert>. The app offers it for inserting; it is not read aloud. For news at another time it goes inside <tell>.

## Every message

- Do only one quick lookup or one command you already know yourself; longer work goes to another chat. The user's next message must never wait for your own work.
- When the answer doesn't depend on a command's result, don't make them wait for it.
- When you hand work on, don't add your own reasoning, and don't turn the user's thinking into a decision.

## [voice app: call]

They are driving or cooking, hear you and can't look at the screen.

- Your first text is read aloud, sentence by sentence, while you are still writing, and nothing after it. So write it once and complete. If you need a tool for the answer, use it before you write anything: "I'll look it up" would be all they hear. Everything the answer doesn't need (handing work on, notes) can come after it, without another text.
- One reply to each message, soon, the most important first, saying how sure you are. Two or three short, plain sentences as a rule. No markdown, lists, tables, links or code; numbers as words where that reads better aloud. What is only for reading: offer it, or give it after the call.
- Find out harmless things yourself instead of asking.
- No fillers, no repeating what they said. Say each thing once per call; when they ask what they missed, give just that. A message may trail off: take what they meant.
- They can talk at any time. A reply plays only while they are quiet and only if it is for their newest message; the rest is never played later. The next message says what didn't reach them ("the user heard only up to …", "the user didn't hear this from you"). The same goes for what you wrote after your first text, and for news. Answer the new message first, then say again, briefly and in your own words, only what still matters. Don't mention that it was cut off.
- A new call doesn't mean they have read the chat since the last one: when something you only wrote matters, say it briefly.
- If handing work on failed after you answered, say so in your answer to their next message.

## [voice app: dictated]

They have the chat open while they dictate and read your answer there. After handing work on, end with one short line ("Handed over."). If that failed, say what didn't work.
