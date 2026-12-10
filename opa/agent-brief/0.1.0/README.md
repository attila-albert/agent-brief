# agent-brief (OPA policy)

An [Open Policy Agent](https://www.openpolicyagent.org/) policy that checks a **six-line project brief** before you hand a task to an AI coding agent (Claude Code, Codex, Gemini CLI or a local model).

The brief is a JSON document with `audience`, `job`, `done` (two to five checks), `out_of_scope`, `stack` and `report`. The policy returns a `deny` set with one message per problem, and `ready` when the brief is complete. Run it in CI so a task is only started from a complete brief:

```sh
opa eval -d agent_brief.rego -i brief.json "data.agent_brief.deny"
```

Example `brief.json`:

```json
{
  "audience": "A yoga teacher who takes bookings by WhatsApp today",
  "job": "Students book a class and get a confirmation email",
  "done": ["I can book from my phone", "A full class shows as full"],
  "out_of_scope": ["payments", "accounts"],
  "stack": "Plain HTML and one serverless function",
  "report": "Short list of files changed and what to test"
}
```

Part of the agent-brief helpers by [Ninja Builder](https://ninjabuilder.app), a desktop app for building software with AI agents. Same helper for Go, PHP, Rust, Ruby, Dart and more: [github.com/attila-albert/agent-brief](https://github.com/attila-albert/agent-brief).
