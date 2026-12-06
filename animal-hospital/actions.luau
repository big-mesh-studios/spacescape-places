-- ## Journey actions
--
-- In the TypeScript, adding an action meant editing a mapped type, a union, and two
-- switches so the compiler could correlate `node.next`'s argument with the result type.
-- Here an action is a function that yields, and resumes with whatever the executor
-- sends back at that line. The discipline moves to `tickAction`'s dispatch below — the
-- same table the TS `switch` wrote, minus the machinery that made it type-check.
--
-- A Luau module is a file that returns a value: `require("./actions")` hands back this
-- table, so `main.luau` calls `Actions.walkTo(...)`.

local Actions = {}

function Actions.walkTo(x: number, z: number)
  return coroutine.yield("walkTo", x, z)
end

function Actions.turnTo(yaw: number)
  return coroutine.yield("turnTo", yaw)
end

-- Resumes with "served" when the label reaches the patient, nil when they gave up.
function Actions.waitAtCounter()
  return coroutine.yield("waitAtCounter")
end

function Actions.waitInBed()
  return coroutine.yield("waitInBed")
end

function Actions.ask(prompt: string, options: { string })
  return coroutine.yield("ask", prompt, options)
end

return Actions
