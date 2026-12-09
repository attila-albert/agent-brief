package.path = "lua/?.lua;" .. package.path
local ab = require("agent_brief")
local b = { audience = "A yoga teacher", job = "Students book a class", done = { "Book from phone", "Full class shows full" },
  out_of_scope = { "payments" }, stack = "HTML", report = "Files changed" }
assert(#ab.check(b) == 0); assert(#ab.check({}) >= 4); print(ab.render(b))
