require "PColor"

PDefine = PDefine or ISBaseObject:derive("PDefine")

--[[ Metadata ]]--
PDefine.Version = getModInfoByID("PixLib"):getModVersion()
PDefine.Debug = getDebug()

--[[ Screen ]]--
PDefine.ScreenWidth = getCore():getScreenWidth()
PDefine.ScreenHeight = getCore():getScreenHeight()
PDefine.ScreenCenterX = PDefine.ScreenWidth * 0.5
PDefine.ScreenCenterY = PDefine.ScreenHeight * 0.5

--[[ Color ]]--
PDefine.PrimaryColor1 = PColor.Green400
PDefine.PrimaryColor2 = PColor.Green500
PDefine.PrimaryColor3 = PColor.Green600
PDefine.PrimaryColor4 = PColor.Green700
PDefine.BackgroundColor = PColor.Black:toTable(0.5)

--[[ Size ]]--
--[[  GetInputWindow ]]--
PDefine.PGIW_Width = 400
PDefine.PGIW_Height = 100

--[[  Item ]]--
PDefine.ItemHeight = 25

--[[ Window Padding ]]--
PDefine.Padding = 3
PDefine.Margin = 5


--[[ Interaction distance ]]--
PDefine.CanInteractShort = 0.75
PDefine.CanInteractMedium = 1.5
PDefine.CanInteractLong = 2.5
-- PDefine.CanInteractShort = PDefine.CanInteractLong
-- PDefine.CanInteractMedium = PDefine.CanInteractLong
