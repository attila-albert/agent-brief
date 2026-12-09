//! Write and check a six-line project brief before handing a task to an AI
//! coding agent (Claude Code, Codex, Gemini CLI or a local model).
//!
//! A short brief keeps the agent's first version small and its report easy to
//! check. See the README for the reasoning behind each line.
//!
//! Made by the team behind [Ninja Builder](https://ninjabuilder.app).
//!
//! ```
//! use agent_brief::Brief;
//! let b = Brief {
//!     audience: "A yoga teacher".into(),
//!     job: "Students book a class".into(),
//!     done: vec!["I can book from my phone".into(), "A full class shows as full".into()],
//!     out_of_scope: vec!["payments".into()],
//!     stack: "Plain HTML".into(),
//!     report: "Files changed and what to test".into(),
//! };
//! assert!(b.check().is_empty());
//! assert!(b.render().starts_with("# Brief"));
//! ```

/// A six-part project brief.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Brief {
    /// Who will use it, in one sentence.
    pub audience: String,
    /// The one thing version one must do end to end.
    pub job: String,
    /// Two to five checks you can do yourself.
    pub done: Vec<String>,
    /// What to leave for later.
    pub out_of_scope: Vec<String>,
    /// Limits on the tech.
    pub stack: String,
    /// How the agent should tell you what changed.
    pub report: String,
}

impl Brief {
    /// Returns plain-language problems; empty when the brief is ready.
    pub fn check(&self) -> Vec<String> {
        let mut p = Vec::new();
        if self.audience.trim().is_empty() {
            p.push("Say who will use it (For).".to_string());
        }
        if self.job.trim().is_empty() {
            p.push("Say the one job version one must do (Job).".to_string());
        } else if self.job.to_lowercase().contains("and also") {
            p.push("Job tries to do several things; keep one and move the rest to Out of scope.".to_string());
        }
        let n = self.done.iter().filter(|d| !d.trim().is_empty()).count();
        if n < 2 {
            p.push("Add at least two checks you can do yourself (Done when).".to_string());
        } else if n > 5 {
            p.push("Keep Done when to five checks or fewer; split the work.".to_string());
        }
        if self.out_of_scope.iter().all(|o| o.trim().is_empty()) {
            p.push("List at least one thing to leave for later (Out of scope).".to_string());
        }
        if self.report.trim().is_empty() {
            p.push("Say how the agent should report back (Report).".to_string());
        }
        p
    }

    /// Renders the brief as Markdown.
    pub fn render(&self) -> String {
        let list = |v: &Vec<String>| v.iter().map(|x| format!("- {x}\n")).collect::<String>();
        format!(
            "# Brief\n\n**For:** {}\n\n**Job:** {}\n\n**Done when:**\n{}\n**Out of scope:**\n{}\n**Stack:** {}\n\n**Report:** {}\n",
            self.audience, self.job, list(&self.done), list(&self.out_of_scope), self.stack, self.report
        )
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn empty_brief_has_problems() {
        assert!(Brief::default().check().len() >= 4);
    }
}
