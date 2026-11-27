do
    local PC = _G.PC or getgenv().PC
    local function grantAccess()
        local refs = { _G.PC, (getgenv and getgenv().PC) or nil }
        for _, ref in ipairs(refs) do
            if ref then
                ref.unlocked = true
                if ref.gui then ref.gui.Enabled = true end
                if ref.espGui then ref.espGui.Enabled = true end
                if ref.fpsGui then ref.fpsGui.Enabled = true end
            end
        end
    end
    grantAccess()
end
