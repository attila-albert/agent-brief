-- agent_brief: write and check a six-line project brief before handing a task
-- to an AI coding agent (Claude Code, Codex, Gemini CLI or a local model).
-- MIT licence. Made by the team behind Ninja Builder (https://ninjabuilder.app).
local M = {}

local function blank(s) return s == nil or tostring(s):match("^%s*$") ~= nil end

local function count(list)
  local n = 0
  for _, v in ipairs(list or {}) do if not blank(v) then n = n + 1 end end
  return n
end

--- Returns a list of plain-language problems; empty when the brief is ready.
-- Fields: audience, job, done (list), out_of_scope (list), stack, report.
function M.check(b)
  local p = {}
  if blank(b.audience) then p[#p + 1] = "Say who will use it (For)." end
  if blank(b.job) then
    p[#p + 1] = "Say the one job version one must do (Job)."
  elseif b.job:lower():find("and also", 1, true) then
    p[#p + 1] = "Job tries to do several things; keep one and move the rest to Out of scope."
  end
  local n = count(b.done)
  if n < 2 then
    p[#p + 1] = "Add at least two checks you can do yourself (Done when)."
  elseif n > 5 then
    p[#p + 1] = "Keep Done when to five checks or fewer; split the work."
  end
  if count(b.out_of_scope) == 0 then
    p[#p + 1] = "List at least one thing to leave for later (Out of scope)."
  end
  if blank(b.report) then p[#p + 1] = "Say how the agent should report back (Report)." end
  return p
end

--- Renders the brief as Markdown.
function M.render(b)
  local function list(v)
    local out = {}
    for _, x in ipairs(v or {}) do out[#out + 1] = "- " .. x .. "\n" end
    return table.concat(out)
  end
  return ("# Brief\n\n**For:** %s\n\n**Job:** %s\n\n**Done when:**\n%s\n**Out of scope:**\n%s\n**Stack:** %s\n\n**Report:** %s\n")
    :format(b.audience or "", b.job or "", list(b.done), list(b.out_of_scope), b.stack or "", b.report or "")
end

return M
