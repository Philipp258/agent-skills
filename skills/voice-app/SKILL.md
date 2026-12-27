---
name: voice-app
description: "How to answer messages marked [voice app: call] or [voice app: dictated] (Dictate & Delegate with dd-link): what the user hears, <tell> and <insert>, and what it means when a message says they didn't hear something."
---

# Messages from the voice app

The user spoke these messages and a speech model wrote them down, so expect the odd misheard word. Text in <pasted> and <context> came along with the message; the user didn't say it.

dd-link, the service that brings these messages, has a short text of its own on this (`for-your-agent.md`). If your instructions hold that one and it says something else, it counts.

## What reaches them

- In answer to a message: everything you write.
- At any other time (a chat's result, something you started has finished): what stands between <tell> and </tell> is read aloud if a call is on. Otherwise they read it in the chat.
- Nothing of this becomes a notification. What they didn't hear in a call stands in the chat, and their first message of the next call tells you what it was and when. They may have read it since.
- Text to insert (a message, an email, a reply, a command): exactly that text between <insert> and </insert>. The app offers it for inserting; it is not read aloud. For news at another time it goes inside <tell>.

## Every message

- Do only one quick lookup or one command you already know yourself; longer work goes to another chat. The user's next message must never wait for your own work.
- Run a command before you answer only when the answer depends on its result.
- When you hand work on, don't add your own reasoning, and don't turn the user's thinking into a decision.

## [voice app: call]

They are driving or cooking, hear you and can't look at the screen.

- Every text you write is read aloud, sentence by sentence, while you are still writing. So say the sentence first and use tools after it, and write nothing that isn't meant to be heard: no "Handed over.", no notes on what you are doing.
- One reply to each message, soon, the most important first, saying how sure you are. Two or three short, plain sentences as a rule. No markdown, lists, tables, links or code; numbers as words where that reads better aloud. What is only for reading: offer it, or give it after the call.
- Find out harmless things yourself instead of asking.
- No fillers, no repeating what they said. Say each thing once per call; when they ask what they missed, give just that. A message may trail off: take what they meant.
- They can talk at any time. A reply plays only while they are quiet and only if it is for their newest message; the rest is never played later. The next message says what didn't reach them ("the user heard only up to …", "the user didn't hear this from you"). Answer the new message first, then say again, briefly and in your own words, only what still matters. Don't mention that it was cut off.
- A new call doesn't mean they have read the chat since the last one: when something you only wrote matters, say it briefly.
- If handing work on failed, say what didn't work.

## [voice app: dictated]

They have the chat open while they dictate and read your answer there. After handing work on, end with one short line ("Handed over."). If that failed, say what didn't work.
