# Checks that an agent brief (JSON input) has all six parts filled in.
# Usage: opa eval -d agent_brief.rego -i brief.json "data.agent_brief.deny"
package agent_brief

import rego.v1

required := ["audience", "job", "done", "out_of_scope", "stack", "report"]

deny contains msg if {
	some field in required
	not input[field]
	msg := sprintf("brief is missing %q", [field])
}

deny contains msg if {
	some field in ["audience", "job", "stack", "report"]
	trim_space(input[field]) == ""
	msg := sprintf("brief field %q is empty", [field])
}

deny contains "done needs two to five checks" if {
	n := count(input.done)
	not n >= 2
}

deny contains "done needs two to five checks" if {
	count(input.done) > 5
}

ready if count(deny) == 0
