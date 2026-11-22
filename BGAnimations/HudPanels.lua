local BasicMode = getenv("IsBasicMode")
local t = Def.ActorFrame {
    Def.ActorFrame {
        InitCommand=function(self)
            self:xy(SCREEN_CENTER_X, -128)
        end,
        OnCommand=function(self)
            self:smooth(0.5):xy(SCREEN_CENTER_X, 3):decelerate(0.3):y(0)
        end,
        OffCommand=function(self)
            self:sleep(0.2):easeoutexpo(0.9):xy(SCREEN_CENTER_X, -128)
        end,

            
        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/tg_glow_header"),
            InitCommand=function(self)
                self:scaletofit(0, 0, 1280, 128):xy(0, -5):diffuse(BasicMode and color("#16EECC") or color("#CC0062")):valign(0):queuecommand("Fade")
            end,
            FadeCommand=function(self)
                self:diffusealpha(0.3):linear(2):diffusealpha(1):linear(2):diffusealpha(0.3):queuecommand("Fade")
            end
        },

        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/tg_header_up"),
            InitCommand=function(self)
                self:scaletofit(0, 0, 1280, 128):xy(0, -5):valign(0)
            end,
        },

        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/header_fill"),
            InitCommand=function(self)
                self:scaletofit(0, 0, 1280, 128):xy(0, -5):diffuse(BasicMode and color("#16EECC") or color("#CC0062")):blend("Add"):valign(0):queuecommand("Animate")
            end,
            
            AnimateCommand=function(self)
                self:diffusealpha(0.2):linear(2):diffusealpha(0.7):linear(2):diffusealpha(0.2):queuecommand("Animate") end,
        },

        -- Screen name
        Def.BitmapText {
            Name="ScreenName",
            Font="inter extrabold 45px",
            Text=ToUpper(Screen.String("HeaderText")),
            InitCommand=function(self)
                self:xy(-WideScale(255, 230), 0):zoom(0.6):strokecolor(Color.Black):sleep(0.2):diffusealpha(0):easeoutexpo(1):xy(-WideScale(200, 165), 45):halign(1):skewy(0.1)
                :diffuse(Color.White)

                if not IsUsingWideScreen() then
                    local IsSelectMusic = self:GetText() == "SELECTMUSIC"
                    if IsSelectMusic then self:x(-WideScale(170, 170)) end
                    local WidthLimit = (IsSelectMusic and 189 or 160) / self:GetZoom()
                    self:maxwidth(WidthLimit):wrapwidthpixels(WidthLimit):zoom(0.64):vertspacing(2)
                end
            end,
            
            SongChosenMessageCommand=function(self) self:stoptweening():zoomy(0.6):decelerate(0.1):zoomy(0):sleep(0.1):diffusealpha(0) end,
            SongUnchosenMessageCommand=function(self) self:stoptweening():diffusealpha(1):zoomy(0):decelerate(0.1):zoomy(0.6) end,
        },

        -- Stage count
        Def.BitmapText {
            Font="inter medium 25px",
            InitCommand=function(self)
		        local PosY = IsUsingWideScreen() and 74 or 74
                self:visible(Screen.String("HeaderText") == "Select Music" and true or false)
                self:settext("Round "..string.format("%02d", GAMESTATE:GetCurrentStageIndex() + 1))
                self:diffusealpha(0):xy(-WideScale(150, 150), 60):zoom(0.6):sleep(0.3):easeoutexpo(1):xy(-WideScale(0, 0), PosY):diffuse(Color.White)
            end,
        },

        -- Shift text
        Def.BitmapText {
            Font="inter extrabold 45px",
            InitCommand=function(self)
                self:settext("CHART SELECT")
                self:diffuse(Color.White):strokecolor(Color.Black):diffusealpha(0):zoom(0.6):xy(IsUsingWideScreen() and -95 or -100, 45):halign(1):skewy(0.1)
            end,
            SongChosenMessageCommand=function(self) self:stoptweening():diffusealpha(1):zoomy(0):decelerate(0.1):zoomy(0.6) end,
            SongUnchosenMessageCommand=function(self) self:stoptweening():zoomy(0.6):decelerate(0.1):zoomy(0):sleep(0.1):diffusealpha(0) end,
        },

        -- Amount of lives left
        Def.ActorFrame {
            InitCommand=function(self)
                self:xy(WideScale(220, 225), 40):zoom(1.1):skewy(-0.1)
            end,
			OnCommand=function(self) self:xy(WideScale(220,300), 0):sleep(0.2):easeoutexpo(1):xy(WideScale(220, 225), 40) end,

            Def.Sprite {
                Texture=THEME:GetPathG("", "UI/euv_heartbank"),
                InitCommand=function(self)
                    self:cropleft(0.39):zoomx(0.2):zoomy(0.2):y(0):x(-38):diffusealpha(0.8):sleep(0.2):easeoutexpo(1.1):zoomx(0.2):zoomy(0.2):diffusealpha(1)
                end
            },

            Def.BitmapText {
                Font="inter medium 25px",
                InitCommand=function(self)
                    self:x(-5):y(-2):zoom(0):shadowlength(2):halign(0):diffusealpha(0):sleep(0.2):smooth(0.1):zoom(0.9):diffusealpha(1)

                    local Hearts = GAMESTATE:GetNumStagesLeft(PLAYER_1) + GAMESTATE:GetNumStagesLeft(PLAYER_2)
                    self:settext("" .. (GAMESTATE:IsEventMode() and "∞" or Hearts))
                end,
				OffCommand=function(self) self:sleep(0.5):diffusealpha(0) end
            },

            Def.Sprite {
                Texture=THEME:GetPathG("", "UI/euv_hbheart"),
                InitCommand=function(self)
                    self:zoom(0.2):y(-1):x(5):sleep(0.1):easeoutexpo(1.1):zoom(0.2):x(-26)
                end,
                OffCommand=function(self)
                    self:x(-21):zoom(0.2):easeoutexpo(1.1):x(5)
                end
            },
        }
    },
    -- Bottom panel
    -- finally cleaned this one up
    Def.ActorFrame {
        InitCommand=function(self)
                self:xy(SCREEN_CENTER_X, SCREEN_BOTTOM + 130):valign(1)
            end,
            OnCommand=function(self)
                self:smooth(0.5)
                :xy(SCREEN_CENTER_X, SCREEN_BOTTOM + 28):decelerate(0.3):y(SCREEN_BOTTOM + 30)
            end,
            OffCommand=function(self)
                self:sleep(0.2):easeoutexpo(0.9)
                :xy(SCREEN_CENTER_X, SCREEN_BOTTOM + 130)
            end,

        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/euv_footer_part"),
            InitCommand=function(self)
                self:scaletofit(0, 0, 1280, 140)
                :xy(0,-30):decelerate(1):xy(0,-15):valign(1)
            end,
        },
        
        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/tg_glow_footer"),
            InitCommand=function(self)
                self:scaletofit(0, 0, 1280, 128)
                :xy(0,0):diffuse(BasicMode and color("#16EECC") or color("#CC0062")):valign(1):queuecommand("Fade")
            end,
            FadeCommand=function(self)
                    self:diffusealpha(1):linear(2):diffusealpha(0.3):linear(2):diffusealpha(1):queuecommand("Fade")
            end
        },

        Def.Sprite {
            Texture=THEME:GetPathG("", "UI/tg_footer_down"),
            InitCommand=function(self)
                self:scaletofit(0, 0, 1280, 128)
                :xy(0,0):valign(1)
            end,
        },
    }
}

-- Avatar display and info on bottom panel

for pn in ivalues(GAMESTATE:GetHumanPlayers()) do
    if PROFILEMAN:GetProfile(pn) and (PROFILEMAN:IsPersistentProfile(pn) or PROFILEMAN:ProfileWasLoadedFromMemoryCard(pn)) then
    
    -- accomodate the non-wide screen layouts
    local XVal1 = IsUsingWideScreen() and 260 or 220
    local XVal2 = IsUsingWideScreen() and 346 or 306
    local XVal3 = IsUsingWideScreen() and 240 or 200

        t[#t+1] = Def.ActorFrame {
            Def.ActorFrame {
                InitCommand=function(self) self:y(108) end,
                OnCommand=function(self) self:sleep(0.12):smooth(0.5):y(-9):decelerate(0.3):y(-7) end,
                OffCommand=function(self) self:sleep(0.2):smooth(0.6):y(128) end,
				-- this texture can be repositioned to fit more info (like hearts left) in the future
				
				Def.Sprite {
                    Texture=THEME:GetPathG("", "UI/tg_profile_deck"),
                    InitCommand=function(self)
                        self:xy(SCREEN_CENTER_X + (pn == PLAYER_2 and XVal1 or -XVal1), SCREEN_BOTTOM + 3)
                        :rotationy(pn == PLAYER_2 and 180 or 0):zoom(1)
                    end
                },
				
				Def.Sprite {
                    Texture=THEME:GetPathG("", "UI/tg_glow_profile_deck"),
                    InitCommand=function(self)
                        self:xy(SCREEN_CENTER_X + (pn == PLAYER_2 and XVal1 or -XVal1), SCREEN_BOTTOM + 3)
                        :rotationy(pn == PLAYER_2 and 180 or 0):zoom(1):blend('Add'):queuecommand("Breathe")
                    end,
					BreatheCommand=function(self) self:diffusealpha(0.4):linear(2):diffusealpha(1):linear(2):diffusealpha(0.4):queuecommand("Breathe") end
                },
				
				-- reorder the layering thing of this thing
				Def.Sprite {
                    Texture=LoadModule("Options.GetProfileData.lua")(pn)["Image"],
                    InitCommand=function(self)
                        self:scaletofit(0, 0, 37, 37)
                        :xy(SCREEN_CENTER_X + (pn == PLAYER_2 and XVal2 or -XVal2), SCREEN_BOTTOM - 21)
                        :diffusealpha(1)
                    end
                },

                Def.BitmapText {
                    Font="inter medium 25px",
                    Text=PROFILEMAN:GetProfile(pn):GetDisplayName(),
                    InitCommand=function(self)
                        self:xy(SCREEN_CENTER_X + (pn == PLAYER_1 and -XVal3 or XVal3), SCREEN_BOTTOM - 34):strokecolor(Color.Black):zoom(0.7)
                        :maxwidth(112 / self:GetZoom())

                        if PROFILEMAN:GetProfile(pn):GetDisplayName() == "" then
                            self:settext(THEME:GetString("ProfileStats", "No Profile"))
                        end
                    end
                },

                Def.BitmapText {
                    Font="inter medium 25px",
                    -- This ingenious level system was made up at 4am
                        InitCommand=function(self)
                        self:xy(SCREEN_CENTER_X + (pn == PLAYER_1 and -XVal3 or XVal3), SCREEN_BOTTOM - 12):strokecolor(Color.Black):zoom(0.7)
                        :maxwidth(112 / self:GetZoom())
                        lvl = math.floor(math.sqrt(PROFILEMAN:GetProfile(pn):GetTotalDancePoints() / 500)) + 1
                        -- You can check if a number is "nan" by comparing it to itself
                        -- because "nan" is not equal to anything, not even itself
                        if (lvl < 0) or (lvl ~= lvl) then lvl = 0 end
                        self:settext(THEME:GetString("ProfileStats", "Level") .. " " .. lvl)
                    end
                },
            }
        }
    end
end

return t
