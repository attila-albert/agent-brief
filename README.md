# @ninjabuilder/agent-brief

A tiny, dependency-free helper for writing a **six-line project brief** before you hand a task to an AI coding agent such as Claude Code, Codex, Gemini CLI or a local model.

Vague requests make agents guess, and they guess big. A brief with six parts keeps the first version small and makes the agent's report easy to check:

1. **For**: who will use it, in one sentence
2. **Job**: the one thing version one must do end to end
3. **Done when**: two to five checks you can do yourself
4. **Out of scope**: what to leave for later
5. **Stack**: limits on the tech
6. **Report**: how the agent should tell you what changed

## Usage

```ts
import { checkBrief, renderBrief } from "jsr:@ninjabuilder/agent-brief";

const brief = {
  audience: "A yoga teacher who takes bookings by WhatsApp today",
  job: "Students book a class and get a confirmation email",
  done: ["I can book from my phone", "A full class shows as full"],
  outOfScope: ["payments", "accounts"],
  stack: "Plain HTML and one serverless function",
  report: "Short list of files changed and what to test",
};

const problems = checkBrief(brief); // [] when the brief is ready
await Deno.writeTextFile("BRIEF.md", renderBrief(brief));
```

Save `BRIEF.md` in the project folder so every new chat with the agent starts from the same page.

## About

Made by NBT at [Ninja Builder](https://ninjabuilder.app), a desktop app for building software with AI coding agents, with the chat, files and a live preview in one window. More guides on the [Ninja Builder blog](https://ninjabuilder.app/blog), or get the [AI coding desktop app](https://ninjabuilder.app/) for Mac, Windows and Linux.

License: MIT
