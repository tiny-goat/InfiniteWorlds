return Def.ActorFrame {

    Def.Sprite{
        Texture=THEME:GetPathG("", "ParticlesAndEffects/Circle"),
        InitCommand=function(self)
            self:xy(SCREEN_CENTER_X, SCREEN_CENTER_Y)
            :diffusealpha(0):sleep(0.9):queuecommand("Expand")
        end,
        ExpandMessageCommand=function(self)
            self:diffusealpha(0.1):zoom(0)
            :linear(1)
            :diffusealpha(0.3):zoom(1)
            :queuecommand("Expand")
        end
    },

    Def.Sprite{
        Texture=THEME:GetPathG("", "ParticlesAndEffects/Circle"),
        InitCommand=function(self)
            self:xy(SCREEN_CENTER_X, SCREEN_CENTER_Y)
            :diffusealpha(0):sleep(1.9):queuecommand("Expand")
        end,
        ExpandMessageCommand=function(self)
            self:diffusealpha(0.1):zoom(0)
            :linear(1)
            :diffusealpha(0.3):zoom(1)
            :queuecommand("Expand")
        end
    },

    -- stars (a lot of them)
    Def.ActorFrame {
        InitCommand=function(self)
            self:xy(SCREEN_CENTER_X, SCREEN_CENTER_Y)
            :diffusealpha(0):sleep(0.9):queuecommand("Expand")
        end,
        ExpandMessageCommand=function(self)
            self:diffusealpha(0.7):zoom(0)
            :linear(1)
            :diffusealpha(0):zoom(0.7)
        end,
        Def.Sprite {
            Texture=THEME:GetPathG("", "ParticlesAndEffects/Stars1"),
            InitCommand=function(self) self:zoom(0.5) end,
        },
        Def.Sprite {
            Texture=THEME:GetPathG("", "ParticlesAndEffects/Stars2"),
            InitCommand=function(self) self:zoom(0.8) end,
        },
        Def.Sprite {
            Texture=THEME:GetPathG("", "ParticlesAndEffects/Stars3"),
            InitCommand=function(self) self:zoom(0.8) end,
        },
    },

    -- the graphic of the graphic
    Def.ActorFrame {
        InitCommand=function(self)
            self:x(SCREEN_CENTER_X):y(SCREEN_CENTER_Y):zoom(IsUsingWideScreen() and 1.2 or 1):linear(5):zoom(0.6) end,

        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/tg_nextstage"),
            InitCommand=function(self) self:cropright(0.55):halign(0.5):x(-160):diffusealpha(0) end,
            OnCommand=function(self) self:sleep(0.7):zoom(1):accelerate(0.2):diffusealpha(1):x(10):smooth(0.1):x(0)end,
        },
        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/tg_nextstage"),
            InitCommand=function(self) self:cropleft(0.46):halign(0.5):x(160):diffusealpha(0) end,
            OnCommand=function(self) self:sleep(0.7):zoom(1):accelerate(0.2):diffusealpha(1):x(-10):smooth(0.1):x(0) end,
        },
    },

	Def.Sound {
		File=THEME:GetPathS("", "tg_stage_next"),
		InitCommand=function(self) self:queuecommand("Play") end,
		PlayCommand=function(self) self:play() end,
	},

    Def.Quad {
        InitCommand=function(self) self:FullScreen():diffuse(color("0,0,0,0")) end,
        OnCommand=function(self) self:sleep(3):linear(0.8):diffuse(color("0,0,0,1")) end,
    }
}