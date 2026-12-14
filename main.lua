local mod = RegisterMod("MusicaBerserkIzan", 1)
local sound = SFXManager()
local music = MusicManager()

local VOLUMEN = 0.5 -- Ajusta entre 0.0 y 1.0 a tu gusto

-- IDs internos de Isaac para Berserk:
-- 592 = berserkstart.wav
-- 593 = berserktick.wav
-- 594 = berserkend.wav

function mod:onUpdate(player)
    if sound:IsPlaying(594) then
        sound:Stop(592)
        music:Resume()
    elseif sound:IsPlaying(592) then
        music:Pause()
        if sound:IsPlaying(593) then
            sound:AdjustVolume(592, VOLUMEN * 0.2)
        else
            sound:AdjustVolume(592, VOLUMEN)
        end
    end
end

function mod:reset()
    if sound:IsPlaying(594) or sound:IsPlaying(593) or sound:IsPlaying(592) then
        sound:Stop(592)
        sound:Stop(593)
        sound:Stop(594)
        music:Resume()
    end
end

mod:AddCallback(ModCallbacks.MC_POST_PEFFECT_UPDATE, mod.onUpdate)
mod:AddCallback(ModCallbacks.MC_PRE_GAME_EXIT, mod.reset)
mod:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, mod.reset)
mod:AddCallback(ModCallbacks.MC_POST_GAME_END, mod.reset)
mod:AddCallback(ModCallbacks.MC_POST_NEW_LEVEL, mod.reset)