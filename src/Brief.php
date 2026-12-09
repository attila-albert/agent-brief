<?php
// Six-line project brief for AI coding agents. By NBT, Ninja Builder (https://ninjabuilder.app).
namespace NinjaBuilder\AgentBrief;

final class Brief
{
    /** @return string[] problems; empty when the brief is ready */
    public static function check(array $b): array
    {
        $out = [];
        if (str_word_count($b['audience'] ?? '') < 4) $out[] = 'audience: describe the person in a full sentence';
        if (empty($b['job'])) $out[] = 'job: name one job';
        elseif (preg_match('/\band\b.*\band\b/i', $b['job'])) $out[] = 'job: looks like several jobs; keep one';
        $done = $b['done'] ?? [];
        if (count($done) < 2) $out[] = 'done: add at least two checks';
        if (count($done) > 5) $out[] = 'done: more than five checks; the first version is too big';
        if (empty($b['outOfScope'])) $out[] = 'outOfScope: list at least one thing to leave out';
        if (empty($b['stack']) || preg_match('/whatever|anything|you choose/i', $b['stack'])) $out[] = 'stack: set a limit instead of leaving it open';
        if (empty($b['report'])) $out[] = 'report: say how the agent should report back';
        return $out;
    }

    public static function render(array $b): string
    {
        $lines = ['# Brief', '', '**For:** ' . $b['audience'], '**Job:** ' . $b['job'], '**Done when:**'];
        foreach ($b['done'] as $d) $lines[] = '- [ ] ' . $d;
        $lines[] = '**Out of scope:** ' . implode(', ', $b['outOfScope']);
        $lines[] = '**Stack:** ' . $b['stack'];
        $lines[] = '**Report:** ' . $b['report'];
        return implode("\n", $lines) . "\n";
    }
}
