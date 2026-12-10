local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

-- Legacy ON_COMBAT_EVENT: grant a cumulative +15% damage bonus after
-- each received attack; keep it through retaliation, expire on own attack.
function Script:onAfterAttacked(server, battle, unit, other, payload)
    server:addUnitBonus(battle, unit, {
        type = "CREATURE_DAMAGE",
        subtype = "creatureDamageBoth",
        val = self.val,
        valueType = ENUM.BonusValueType.percentToAll,
        duration = ENUM.BonusDuration.untilOwnAttack,
        sourceType = ENUM.BonusSource.other
    }, true)
end

return Script
