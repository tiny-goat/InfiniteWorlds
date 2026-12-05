return Def.ActorFrame { 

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
            Texture=THEME:GetPathG("", "UI/tg_nextround"),
            InitCommand=function(self) self:cropright(0.575):halign(0.5):x(-160):diffusealpha(0) end,
            OnCommand=function(self) self:sleep(0.7):zoom(1):accelerate(0.2):diffusealpha(1):x(10):smooth(0.1):x(0):sleep(1):linear(0.2):diffusealpha(0.1) end,
        },
        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/tg_nextround"),
            InitCommand=function(self) self:cropleft(0.43):halign(0.5):x(160):diffusealpha(0) end,
            OnCommand=function(self) self:sleep(0.7):zoom(1):accelerate(0.2):diffusealpha(1):x(-10):smooth(0.1):x(0):sleep(1):linear(0.2):diffusealpha(0.1) end,
        },
        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/tg_below_text"),
            InitCommand=function(self) self:xy(0,0):zoom(1.4):diffusealpha(0):sleep(2):queuecommand("ShakeIn") end,

            -- welcome to lua animation hell season 2 guys
            ShakeInCommand=function(self)
                self:diffusealpha(0)
                :linear(0.03)
                :xy(1,3):diffusealpha(0.6)
                :linear(0.03)
                :xy(-8,-5):diffusealpha(0.2)
                :linear(0.03)
                :xy(2,5):diffusealpha(0.8)
                :linear(0.03)
                :xy(10,-10):diffusealpha(0.3)
                :linear(0.03)
                :xy(-4,10):diffusealpha(0.7)
                :linear(0.03)
                :xy(0,0):diffusealpha(1)
            end,
                
        }
    },

	Def.Sound {
		File=THEME:GetPathS("", "tg_stage_next"),
		InitCommand=function(self) self:queuecommand("Play") end,
		PlayCommand=function(self) self:play() end,
	},

    Def.Quad {
        InitCommand=function(self) self:FullScreen():diffuse(color("0,0,0,0")) end,
        OnCommand=function(self) self:sleep(3.8):linear(0.8):diffuse(color("0,0,0,1")) end,
    }
}