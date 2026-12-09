# agent-brief

A tiny, dependency-free helper (Go, PHP and [TypeScript on JSR](https://jsr.io/@ninjabuilder/agent-brief)) for writing a **six-line project brief** before you hand a task to an AI coding agent such as Claude Code, Codex, Gemini CLI or a local model.

Vague requests make agents guess, and they guess big. A brief with six parts keeps the first version small and makes the agent's report easy to check:

1. **For**: who will use it, in one sentence
2. **Job**: the one thing version one must do end to end
3. **Done when**: two to five checks you can do yourself
4. **Out of scope**: what to leave for later
5. **Stack**: limits on the tech
6. **Report**: how the agent should tell you what changed

## Usage (Go)

```go
import brief "github.com/attila-albert/agent-brief"

b := brief.Brief{
    Audience:   "A yoga teacher who takes bookings by WhatsApp today",
    Job:        "Students book a class and get a confirmation email",
    Done:       []string{"I can book from my phone", "A full class shows as full"},
    OutOfScope: []string{"payments", "accounts"},
    Stack:      "Plain HTML and one serverless function",
    Report:     "Short list of files changed and what to test",
}
problems := brief.Check(b) // empty when ready
os.WriteFile("BRIEF.md", []byte(brief.Render(b)), 0o644)
```

## Usage (PHP)

```php
use NinjaBuilder\AgentBrief\Brief;
$problems = Brief::check($brief);   // [] when ready
file_put_contents('BRIEF.md', Brief::render($brief));
```

Save `BRIEF.md` in the project folder so every new chat with the agent starts from the same page.

## About

Made by NBT at [Ninja Builder](https://ninjabuilder.app), a desktop app for building software with AI coding agents, with the chat, files and a live preview in one window. More guides on the [Ninja Builder blog](https://ninjabuilder.app/blog), or get the [AI coding desktop app](https://ninjabuilder.app/) for Mac, Windows and Linux.

License: MIT
