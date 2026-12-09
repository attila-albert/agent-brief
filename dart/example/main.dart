import 'package:agent_brief/agent_brief.dart';

void main() {
  const b = Brief(
    audience: 'A yoga teacher who takes bookings by WhatsApp today',
    job: 'Students book a class and get a confirmation email',
    done: ['I can book from my phone', 'A full class shows as full'],
    outOfScope: ['payments', 'accounts'],
    stack: 'Plain HTML and one serverless function',
    report: 'Short list of files changed and what to test',
  );
  print(b.check());
  print(b.render());
}
