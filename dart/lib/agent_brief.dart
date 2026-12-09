/// Write and check a six-line project brief before handing a task to an AI
/// coding agent. Made by the team behind Ninja Builder (https://ninjabuilder.app).
library;

/// A six-part project brief.
class Brief {
  /// Who will use it, in one sentence.
  final String audience;

  /// The one thing version one must do end to end.
  final String job;

  /// Two to five checks you can do yourself.
  final List<String> done;

  /// What to leave for later.
  final List<String> outOfScope;

  /// Limits on the tech.
  final String stack;

  /// How the agent should tell you what changed.
  final String report;

  const Brief({
    this.audience = '',
    this.job = '',
    this.done = const [],
    this.outOfScope = const [],
    this.stack = '',
    this.report = '',
  });

  /// Plain-language problems; empty when the brief is ready.
  List<String> check() {
    final p = <String>[];
    if (audience.trim().isEmpty) p.add('Say who will use it (For).');
    if (job.trim().isEmpty) {
      p.add('Say the one job version one must do (Job).');
    } else if (job.toLowerCase().contains('and also')) {
      p.add('Job tries to do several things; keep one and move the rest to Out of scope.');
    }
    final n = done.where((d) => d.trim().isNotEmpty).length;
    if (n < 2) {
      p.add('Add at least two checks you can do yourself (Done when).');
    } else if (n > 5) {
      p.add('Keep Done when to five checks or fewer; split the work.');
    }
    if (outOfScope.every((o) => o.trim().isEmpty)) {
      p.add('List at least one thing to leave for later (Out of scope).');
    }
    if (report.trim().isEmpty) p.add('Say how the agent should report back (Report).');
    return p;
  }

  /// The brief as Markdown.
  String render() {
    String list(List<String> v) => v.map((x) => '- $x\n').join();
    return '# Brief\n\n**For:** $audience\n\n**Job:** $job\n\n'
        '**Done when:**\n${list(done)}\n**Out of scope:**\n${list(outOfScope)}\n'
        '**Stack:** $stack\n\n**Report:** $report\n';
  }
}
