// Package brief builds and checks a six-line project brief for an AI coding
// agent (Claude Code, Codex, Gemini CLI or a local model).
//
// Made by NBT at Ninja Builder (https://ninjabuilder.app), a desktop app for
// building software with AI coding agents.
package brief

import (
	"regexp"
	"strings"
)

// Brief holds the six parts of a project brief.
type Brief struct {
	Audience   string   // one sentence about the person who will use the app
	Job        string   // the single job version one must do end to end
	Done       []string // checks you can do yourself
	OutOfScope []string // things to leave for later
	Stack      string   // limits on the tech
	Report     string   // how the agent should report back
}

var (
	severalJobs = regexp.MustCompile(`(?i)\band\b.*\band\b`)
	openStack   = regexp.MustCompile(`(?i)whatever|anything|you choose`)
)

// Check returns the problems found; an empty slice means the brief is ready.
func Check(b Brief) []string {
	var out []string
	if len(strings.Fields(b.Audience)) < 4 {
		out = append(out, "audience: describe the person in a full sentence")
	}
	if b.Job == "" {
		out = append(out, "job: name one job")
	} else if severalJobs.MatchString(b.Job) {
		out = append(out, "job: looks like several jobs; keep one")
	}
	if len(b.Done) < 2 {
		out = append(out, "done: add at least two checks")
	}
	if len(b.Done) > 5 {
		out = append(out, "done: more than five checks; the first version is too big")
	}
	if len(b.OutOfScope) == 0 {
		out = append(out, "outOfScope: list at least one thing to leave out")
	}
	if b.Stack == "" || openStack.MatchString(b.Stack) {
		out = append(out, "stack: set a limit instead of leaving it open")
	}
	if b.Report == "" {
		out = append(out, "report: say how the agent should report back")
	}
	return out
}

// Render returns the brief as Markdown, ready to save as BRIEF.md.
func Render(b Brief) string {
	var s strings.Builder
	s.WriteString("# Brief\n\n**For:** " + b.Audience + "\n**Job:** " + b.Job + "\n**Done when:**\n")
	for _, d := range b.Done {
		s.WriteString("- [ ] " + d + "\n")
	}
	s.WriteString("**Out of scope:** " + strings.Join(b.OutOfScope, ", ") + "\n**Stack:** " + b.Stack + "\n**Report:** " + b.Report + "\n")
	return s.String()
}
