# agent-brief

A tiny, dependency-free Rust crate for writing a **six-line project brief** before you hand a task to an AI coding agent such as Claude Code, Codex, Gemini CLI or a local model. Also available for [Go](https://pkg.go.dev/github.com/attila-albert/agent-brief) and [TypeScript on JSR](https://jsr.io/@ninjabuilder/agent-brief).

Vague requests make agents guess, and they guess big. A brief with six parts keeps the first version small and makes the agent's report easy to check:

1. **For**: who will use it, in one sentence
2. **Job**: the one thing version one must do end to end
3. **Done when**: two to five checks you can do yourself
4. **Out of scope**: what to leave for later
5. **Stack**: limits on the tech
6. **Report**: how the agent should tell you what changed

## Usage

```rust
use agent_brief::Brief;

let b = Brief {
    audience: "A yoga teacher who takes bookings by WhatsApp today".into(),
    job: "Students book a class and get a confirmation email".into(),
    done: vec!["I can book from my phone".into(), "A full class shows as full".into()],
    out_of_scope: vec!["payments".into(), "accounts".into()],
    stack: "Plain HTML and one serverless function".into(),
    report: "Short list of files changed and what to test".into(),
};
assert!(b.check().is_empty());
std::fs::write("BRIEF.md", b.render()).unwrap();
```

`check()` returns plain-language problems (an empty audience, fewer than two or more than five done checks, a job that tries to do several things at once with "and also"). `render()` returns Markdown you can paste into the agent's chat or save next to the code.

## Why six lines

Each line answers a question the agent would otherwise answer for you. "Done when" is the most important one: checks you can do yourself, in a browser or on your phone, turn "it's finished" into something you can verify. "Out of scope" stops the agent from adding log-in, payments or an admin panel nobody asked for.

## Related

Made by the team behind [Ninja Builder](https://ninjabuilder.app), a desktop app for building apps with the AI plan you already pay for (Claude, ChatGPT, Gemini or a local model), with a live preview, checkpoints and playbooks.

## License

MIT
