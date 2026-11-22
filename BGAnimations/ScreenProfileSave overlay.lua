local hasNextStage = not GAMESTATE:IsEventMode() and GAMESTATE:GetSmallestNumStagesLeftForAnyHumanPlayer() > 0

local t = Def.ActorFrame {}

-- a janky hack to have NextStage

if hasNextStage then
    t[#t+1] = LoadActor("NextStage")
end

if not hasNextStage then
    t[#t+1] = Def.Sprite {
		Name="Icon",
		Texture=THEME:GetPathG("", "Logo/Parts/iw_logo_3"),
		InitCommand=function(self) self:Center():diffusealpha(0):rotationz(45):zoom(0.5) end,
		OnCommand=function(self) self:croptop(1):sleep(0.25):diffusealpha(1):linear(0.4):croptop(0):linear(0.4):cropbottom(1) end,
	}
end

t[#t+1] = Def.ActorFrame {

    LoadActor("LoadingIcon")..{
        InitCommand=function(self)
            self:GetChild("Text"):settext("SAVING, PLEASE WAIT")
        end
    },

    Def.Actor {
        BeginCommand=function(self)
            local delay1 = SCREENMAN:GetTopScreen():HaveProfileToSave() and 1 or 0
            local stageDelay = hasNextStage and 4 or 0
            self:sleep(delay1 + stageDelay):queuecommand("Load")
        end,

        LoadCommand=function()
            local nextScreen = CustomBranch.AfterProfileSave()
            SCREENMAN:GetTopScreen():SetNextScreenName(nextScreen)
            SCREENMAN:GetTopScreen():Continue()
        end
    }
}

return t