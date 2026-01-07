; Auto Mine/Sell - Moffu
; Press F1 to start, F2 to stop, F3 to close
FileEncoding, UTF-8

#SingleInstance Force
SetWorkingDir %A_ScriptDir%
CoordMode, Mouse, Screen
CoordMode, Pixel, Screen

; Initialize variables
global isRunning := false
global mineCoordX := 0
global mineCoordY := 0
global attackCoordX := 0
global attackCoordY := 0
global attackSeconds := 5
global stashX := 0
global stashY := 0
global selItemsX := 0
global selItemsY := 0
global selectAllX := 0
global selectAllY := 0
global acceptX := 0
global acceptY := 0
global yesX := 0
global yesY := 0
global sellMenuX := 0
global sellMenuY := 0
global webhookURL := ""
global cycleCount := 0
global rockCount := 0
global lastRockTime := 0
global lastRockDetectionTime := 0
global startTime := 0
global miningMinutes := 2
global attackSeconds := 5
global miningSeconds := 5
global autoFightEnabled := false
global restSeconds := 5
global currentPage := 1
global potionKeybind := 3
global potionAmount := 1
global potionCoordX := 0
global potionCoordY := 0
global potionEnabled := false
global potionTimer := 0
global potionEndTime := 0
global notificationCheckEnabled := false
global notificationImagePath := "Images\notification.png"
global detectionTimeoutSeconds := 10
global walkForwardSeconds := 2.0
global noRockTimeoutSeconds := 30
global imageTolerance := 50
global rockDetectionCooldown := 3
global searchRegionX1 := 0
global searchRegionY1 := 0
global searchRegionX2 := 0
global searchRegionY2 := 0
global isSelectingRegion := false
global oreRegionX1 := 0
global oreRegionY1 := 0
global oreRegionX2 := 800
global oreRegionY2 := 600
global isSelectingOreRegion := false
global rareOreEnabled := false
global rareOreImagePath := "Images\rare_ore.png"
global rareOreClickX := 0
global rareOreClickY := 0
global rareOreTolerance := 50
global favoriteButtonX := 0
global favoriteButtonY := 0
global robloxWindowTitle := "Roblox"
global oreDetectionEnabled := false
global oreIceiteEnabled := true
global oreEtherealiteEnabled := true
global oreSuryafalEnabled := true
global oreHeaveniteEnabled := true
global oreGargantuanEnabled := true
global oreVoidstarEnabled := true
global oreTolerance := 60
global customOreEnabled := false
global customOreName := ""
global customOreFavorited := false
global typeForOreEnabled := false

; Persistent favorited tracking for Type for Ore mode
global oreIceiteFavorited := false
global oreEtherealiteFavorited := false
global oreSuryafalFavorited := false
global oreHeavenit​eFavorited := false
global oreGargantuanFavorited := false
global oreVoidstarFavorited := false

; Startup popup warning
global showStartupPopup := true

; Load saved settings
IniRead, mineCoordX, settings.ini, Coordinates, mineCoordX, 0
IniRead, mineCoordY, settings.ini, Coordinates, mineCoordY, 0
IniRead, attackCoordX, settings.ini, Coordinates, attackCoordX, 0
IniRead, attackCoordY, settings.ini, Coordinates, attackCoordY, 0
IniRead, stashX, settings.ini, Coordinates, stashX, 0
IniRead, stashY, settings.ini, Coordinates, stashY, 0
IniRead, selItemsX, settings.ini, Coordinates, selItemsX, 0
IniRead, selItemsY, settings.ini, Coordinates, selItemsY, 0
IniRead, selectAllX, settings.ini, Coordinates, selectAllX, 0
IniRead, selectAllY, settings.ini, Coordinates, selectAllY, 0
IniRead, acceptX, settings.ini, Coordinates, acceptX, 0
IniRead, acceptY, settings.ini, Coordinates, acceptY, 0
IniRead, yesX, settings.ini, Coordinates, yesX, 0
IniRead, yesY, settings.ini, Coordinates, yesY, 0
IniRead, sellMenuX, settings.ini, Coordinates, sellMenuX, 0
IniRead, sellMenuY, settings.ini, Coordinates, sellMenuY, 0
IniRead, webhookURL, settings.ini, Settings, webhookURL, %A_Space%
IniRead, totalMiningSeconds, settings.ini, Settings, totalMiningSeconds, 120
IniRead, miningSeconds, settings.ini, Settings, miningSeconds, 10
IniRead, autoFightEnabled, settings.ini, Settings, autoFightEnabled, 0
IniRead, restSeconds, settings.ini, Settings, restSeconds, 2
IniRead, attackSeconds, settings.ini, Attack, attackSeconds, 5
IniRead, potionKeybind, settings.ini, Potion, potionKeybind, 3
IniRead, potionAmount, settings.ini, Potion, potionAmount, 1
IniRead, potionCoordX, settings.ini, Potion, potionCoordX, 0
IniRead, potionCoordY, settings.ini, Potion, potionCoordY, 0
IniRead, potionEnabled, settings.ini, Potion, potionEnabled, 0
IniRead, notificationCheckEnabled, settings.ini, NotificationDetection, enabled, 0
IniRead, notificationImagePath, settings.ini, NotificationDetection, imagePath, Images\notification.png
IniRead, detectionTimeoutSeconds, settings.ini, NotificationDetection, timeoutSeconds, 10
IniRead, walkForwardSeconds, settings.ini, NotificationDetection, walkForwardSeconds, 2.0
IniRead, noRockTimeoutSeconds, settings.ini, NotificationDetection, noRockTimeoutSeconds, 30
IniRead, imageTolerance, settings.ini, NotificationDetection, imageTolerance, 50
IniRead, rockDetectionCooldown, settings.ini, NotificationDetection, rockCooldown, 3
IniRead, searchRegionX1, settings.ini, NotificationDetection, searchRegionX1, 0
IniRead, searchRegionY1, settings.ini, NotificationDetection, searchRegionY1, 0
IniRead, searchRegionX2, settings.ini, NotificationDetection, searchRegionX2, 0
IniRead, searchRegionY2, settings.ini, NotificationDetection, searchRegionY2, 0
IniRead, oreRegionX1, settings.ini, OreDetection, oreRegionX1, 0
IniRead, oreRegionY1, settings.ini, OreDetection, oreRegionY1, 0
IniRead, oreRegionX2, settings.ini, OreDetection, oreRegionX2, 800
IniRead, oreRegionY2, settings.ini, OreDetection, oreRegionY2, 600
IniRead, rareOreEnabled, settings.ini, RareOre, enabled, 0
IniRead, rareOreImagePath, settings.ini, RareOre, imagePath, Images\rare_ore.png
IniRead, rareOreClickX, settings.ini, RareOre, clickX, 0
IniRead, rareOreClickY, settings.ini, RareOre, clickY, 0
IniRead, rareOreTolerance, settings.ini, RareOre, tolerance, 50
IniRead, favoriteButtonX, settings.ini, RareOre, favoriteButtonX, 0
IniRead, favoriteButtonY, settings.ini, RareOre, favoriteButtonY, 0
IniRead, oreDetectionEnabled, settings.ini, OreDetection, enabled, 0
IniRead, oreIceiteEnabled, settings.ini, OreDetection, iceite, 1
IniRead, oreEtherealiteEnabled, settings.ini, OreDetection, etherealite, 1
IniRead, oreSuryafalEnabled, settings.ini, OreDetection, suryafal, 1
IniRead, oreHeaveniteEnabled, settings.ini, OreDetection, heavenite, 1
IniRead, oreGargantuanEnabled, settings.ini, OreDetection, gargantuan, 1
IniRead, oreVoidstarEnabled, settings.ini, OreDetection, voidstar, 1
IniRead, oreTolerance, settings.ini, OreDetection, tolerance, 60
IniRead, customOreEnabled, settings.ini, OreDetection, customEnabled, 0
IniRead, customOreName, settings.ini, OreDetection, customName, %A_Space%
IniRead, typeForOreEnabled, settings.ini, TypeForOre, enabled, 0
IniRead, oreIceiteFavorited, settings.ini, TypeForOre, iceiteFavorited, 0
IniRead, oreEtherealiteFavorited, settings.ini, TypeForOre, etherealiteFavorited, 0
IniRead, oreSuryafalFavorited, settings.ini, TypeForOre, suryafalFavorited, 0
IniRead, oreHeavenit​eFavorited, settings.ini, TypeForOre, heavenit​eFavorited, 0
IniRead, oreGargantuanFavorited, settings.ini, TypeForOre, gargantuanFavorited, 0
IniRead, oreVoidstarFavorited, settings.ini, TypeForOre, voidstarFavorited, 0
IniRead, showStartupPopup, settings.ini, TypeForOre, showStartupPopup, 1

; Create GUI with dark theme colors
Gui, Color, 0x1a1a1a
Gui, Font, s10 cWhite, Segoe UI

; Header
Gui, Add, Text, x0 y0 w500 h50 BackgroundTrans Center 0x200, 
Gui, Add, Progress, x0 y0 w500 h50 Background2d2d2d cBlue Disabled, 0
Gui, Font, s14 Bold cWhite
Gui, Add, Text, x10 y15 w480 BackgroundTrans Center, Auto Mine/Sell - Moffu
Gui, Font, s8 cCCCCCC
Gui, Add, Text, x10 y35 w480 BackgroundTrans Center, F1: Start | F2: Stop | F3: Close | F4: Rock Region | F5: Ore Region

; Navigation tabs
Gui, Font, s10 Bold cWhite
Gui, Add, Button, x10 y60 w65 h35 gShowHome vBtnHome, Home
Gui, Add, Button, x80 y60 w65 h35 gShowCoords vBtnCoords, Coords
Gui, Add, Button, x150 y60 w70 h35 gShowSettings vBtnSettings, Settings
Gui, Add, Button, x225 y60 w60 h35 gShowAttack vBtnAttack, Attack
Gui, Add, Button, x290 y60 w65 h35 gShowPotions vBtnPotions, Potions
Gui, Add, Button, x360 y60 w65 h35 gShowWebhook vBtnWebhook, Webhook
Gui, Add, Button, x430 y60 w60 h35 gShowOres vBtnOres, Ores

; Content area background
Gui, Add, Text, x10 y105 w480 h455 Background2d2d2d

; ==================== HOME PAGE ====================
Gui, Font, s11 Bold cWhite
Gui, Add, Text, x25 y120 w450 BackgroundTrans vHomeTitle, Control Panel

Gui, Font, s10 Normal cWhite
Gui, Add, Text, x25 y155 w450 h2 0x10 vHomeSep1

; Status section
Gui, Font, s10 Bold c4da6ff
Gui, Add, Text, x25 y165 w450 BackgroundTrans vHomeLabel1, System Status:
Gui, Font, s10 Normal cWhite
Gui, Add, Text, x25 y190 w450 h60 BackgroundTrans vStatusText Center, Ready to start

; Start button
Gui, Font, s13 Bold cWhite
Gui, Add, Button, x25 y265 w450 h45 gF1 vStartButton, Press F1 to START

; Fixed Position button
Gui, Font, s11 Bold cFF8C00
Gui, Add, Button, x25 y320 w450 h40 gFixedPosition vFixedPosBtn, SET FIXED POSITION
; Save button
Gui, Font, s11 Bold cWhite
Gui, Add, Button, x25 y365 w450 h40 gSaveSettings vSaveBtn, SAVE All Settings

; Stats
Gui, Add, Text, x25 y420 w450 h2 0x10 vHomeSep2

; Quick info
Gui, Font, s8 Normal c666666
Gui, Add, Text, x25 y435 w450 h80 BackgroundTrans vQuickInfo, Quick Info:`n- Set all coordinates before starting`n- Configure timings in Settings tab`n- Enable Auto Fight to alternate mining/combat`n- Webhook notifications optional`n- Script auto-saves inventory after each cycle

Gui, Font, s9 Normal c888888
Gui, Add, Text, x25 y520 w450 BackgroundTrans vStatsText, Cycles: 0 | Rocks: 0 | Time: 0.0m

; Potion timer (visible on all pages, bottom right)
Gui, Font, s9 Normal cFF8C00
Gui, Add, Text, x310 y545 w180 BackgroundTrans vPotionTimerText Right, Potion Timer: --

; ==================== COORDS PAGE ====================
Gui, Font, s11 Bold cWhite
Gui, Add, Text, x25 y120 w450 vCoordsTitle Hidden, Coordinate Setup

Gui, Font, s10 Normal c888888
Gui, Add, Text, x25 y145 w450 Hidden vCoordsSubtitle, Click 'Get Coord' then hover over target within 2 seconds

Gui, Add, Text, x25 y170 w450 h2 0x10 Hidden vCoordsSep1

Gui, Font, s10 Normal cWhite
; Attack
Gui, Add, Text, x25 y185 w160 Hidden vCoordLabel1, 1. Attack Location:
Gui, Add, Button, x190 y180 w80 h25 gGetAttackCoord Hidden vCoordBtn1, Get Coord
Gui, Add, Text, x280 y185 w190 Hidden vAttackCoordText cCCCCCC, Not Set

; Mining
Gui, Add, Text, x25 y220 w160 Hidden vCoordLabel2, 2. Mining Location:
Gui, Add, Button, x190 y215 w80 h25 gGetMineCoord Hidden vCoordBtn2, Get Coord
Gui, Add, Text, x280 y220 w190 Hidden vMineCoordText cCCCCCC, Not Set

; Stash
Gui, Add, Text, x25 y255 w160 Hidden vCoordLabel3, 3. "Stash" Button:
Gui, Add, Button, x190 y250 w80 h25 gGetStash Hidden vCoordBtn3, Get Coord
Gui, Add, Text, x280 y255 w190 Hidden vStashText cCCCCCC, Not Set

; Sel Items
Gui, Add, Text, x25 y290 w160 Hidden vCoordLabel4, 4. "Sel Items" Button:
Gui, Add, Button, x190 y285 w80 h25 gGetSelItems Hidden vCoordBtn4, Get Coord
Gui, Add, Text, x280 y290 w190 Hidden vSelItemsText cCCCCCC, Not Set

; Select All
Gui, Add, Text, x25 y325 w160 Hidden vCoordLabel5, 5. "Select All" Button:
Gui, Add, Button, x190 y320 w80 h25 gGetSelectAll Hidden vCoordBtn5, Get Coord
Gui, Add, Text, x280 y325 w190 Hidden vSelectAllText cCCCCCC, Not Set

; Accept
Gui, Add, Text, x25 y360 w160 Hidden vCoordLabel6, 6. "Accept" Button:
Gui, Add, Button, x190 y355 w80 h25 gGetAccept Hidden vCoordBtn6, Get Coord
Gui, Add, Text, x280 y360 w190 Hidden vAcceptText cCCCCCC, Not Set

; Yes
Gui, Add, Text, x25 y395 w160 Hidden vCoordLabel7, 7. "Yes" Button:
Gui, Add, Button, x190 y390 w80 h25 gGetYes Hidden vCoordBtn7, Get Coord
Gui, Add, Text, x280 y395 w190 Hidden vYesText cCCCCCC, Not Set

; Sell Menu X
Gui, Add, Text, x25 y430 w160 Hidden vCoordLabel8, 8. Sell Menu "X":
Gui, Add, Button, x190 y425 w80 h25 gGetSellMenuX Hidden vCoordBtn8, Get Coord
Gui, Add, Text, x280 y430 w190 Hidden vSellMenuXText cCCCCCC, Not Set

; ==================== SETTINGS PAGE ====================
Gui, Font, s11 Bold cWhite
Gui, Add, Text, x25 y120 w450 BackgroundTrans Hidden vSettingsTitle, Timing Configuration

Gui, Font, s10 Normal c888888
Gui, Add, Text, x25 y145 w450 BackgroundTrans Hidden vSettingsSubtitle, Configure mining cycles and combat timings

Gui, Add, Text, x25 y170 w450 h2 0x10 Hidden vSettingsSep1

Gui, Font, s10 Normal cWhite
; Mining seconds
Gui, Add, Text, x25 y190 w280 BackgroundTrans Hidden vSettingLabel1, Mining Duration Per Cycle (sec): | Only for AUTO attack
Gui, Font, s10 Normal cBlack ; Change font to black for Edit control
Gui, Add, Edit, x315 y187 w155 Hidden Number vMiningSecondsInput, %miningSeconds%
Gui, Font, s10 Normal cWhite ; Change font back to white

; Total mining time
Gui, Add, Text, x25 y230 w280 BackgroundTrans Hidden vSettingLabel2, Total Mining Time Before Sell (sec):
Gui, Font, s10 Normal cBlack ; Change font to black for Edit control
Gui, Add, Edit, x315 y227 w155 Hidden Number vTotalMiningSecondsInput, %totalMiningSeconds%
Gui, Font, s10 Normal cWhite ; Change font back to white

; Rest duration
Gui, Add, Text, x25 y270 w280 BackgroundTrans Hidden vSettingLabel4, Rest After Each Cycle (1-60 sec):
Gui, Font, s10 Normal cBlack ; Change font to black for Edit control
Gui, Add, Edit, x315 y267 w155 Hidden Number vRestSecondsInput, %restSeconds%
Gui, Font, s10 Normal cWhite ; Change font back to white

Gui, Add, Text, x25 y350 w450 h2 0x10 Hidden vSettingsSep2

; Auto Fight toggle
Gui, Font, s11 Bold c4da6ff
Gui, Add, Checkbox, x25 y365 w450 BackgroundTrans Hidden vAutoFightCheckbox gToggleAutoFight Checked%autoFightEnabled%, Enable Auto Fight Mode

Gui, Font, s9 Normal c888888
Gui, Add, Text, x45 y390 w430 BackgroundTrans Hidden vAutoFightDesc, When enabled: alternates between mining and attacking each cycle`nWhen disabled: mines continuously without combat

Gui, Add, Text, x25 y440 w450 h2 0x10 Hidden vSettingsSep3

; Notification Detection toggle
Gui, Font, s11 Bold cFF8C00
Gui, Add, Checkbox, x25 y455 w450 BackgroundTrans Hidden vNotificationCheckbox Checked%notificationCheckEnabled%, Find Notification (Anti-Pushback)

Gui, Font, s10 Normal cWhite
Gui, Add, Text, x25 y490 w280 BackgroundTrans Hidden vSettingLabel5, Seconds Without Rock Before Check:
Gui, Font, s10 Normal cBlack
Gui, Add, Edit, x315 y487 w155 Hidden vNoRockTimeoutInput, %noRockTimeoutSeconds%
Gui, Font, s10 Normal cWhite

Gui, Add, Text, x25 y520 w280 BackgroundTrans Hidden vSettingLabel6, Image Tolerance (0-255, lower=strict):
Gui, Font, s10 Normal cBlack
Gui, Add, Edit, x315 y517 w155 Hidden Number vImageToleranceInput, %imageTolerance%
Gui, Font, s10 Normal cWhite

Gui, Add, Text, x25 y550 w280 BackgroundTrans Hidden vSettingLabel7, Walk Forward Duration (seconds):
Gui, Font, s10 Normal cBlack
Gui, Add, Edit, x315 y547 w155 Hidden vWalkForwardSecondsInput, %walkForwardSeconds%
Gui, Font, s10 Normal cWhite

Gui, Font, s9 Normal c888888
Gui, Add, Text, x45 y577 w430 BackgroundTrans Hidden vNotificationDesc, Tolerance: 0=exact match, 255=very loose. Try 30-80 for best results.

Gui, Add, Text, x25 y605 w450 h2 0x10 Hidden vSettingsSep4

; Rare Ore Detection
Gui, Font, s11 Bold cFFD700
Gui, Add, Checkbox, x25 y185 w200 h25 Hidden vrareOreEnabled, Enable Rare Ore Detection


Gui, Font, s10 Normal cWhite
Gui, Add, Text, x25 y650 w160 Hidden vSettingLabel8, Rare Ore in Inventory:
Gui, Add, Button, x190 y645 w80 h25 gGetRareOreCoord Hidden vSettingBtn1, Get Coord
Gui, Add, Text, x280 y650 w190 Hidden vRareOreCoordText cCCCCCC, Not Set

Gui, Add, Text, x25 y680 w160 Hidden vSettingLabel9, Favorite Button:
Gui, Add, Button, x190 y675 w80 h25 gGetFavoriteCoord Hidden vSettingBtn2, Get Coord
Gui, Add, Text, x280 y680 w190 Hidden vFavoriteCoordText cCCCCCC, Not Set

Gui, Add, Text, x25 y710 w280 BackgroundTrans Hidden vSettingLabel10, Rare Ore Tolerance (0-255):
Gui, Font, s10 Normal cBlack
Gui, Add, Edit, x315 y707 w155 Hidden Number vRareOreToleranceInput, %rareOreTolerance%
Gui, Font, s10 Normal cWhite

Gui, Font, s9 Normal c888888
Gui, Add, Text, x45 y735 w430 BackgroundTrans Hidden vRareOreDesc, During selling: detects rare ore → stops → favorites it → continues

; ==================== ATTACK PAGE ====================
Gui, Font, s11 Bold cWhite
Gui, Add, Text, x25 y120 w450 BackgroundTrans Hidden vAttackTitle, Attack Configuration

Gui, Font, s10 Normal c888888
Gui, Add, Text, x25 y145 w450 BackgroundTrans Hidden vAttackSubtitle, Configure combat timing

Gui, Add, Text, x25 y170 w450 h2 0x10 Hidden vAttackSep1

Gui, Font, s10 Normal cWhite
Gui, Add, Text, x25 y200 w280 BackgroundTrans Hidden vAttackLabel1, Attack Duration Per Cycle (seconds):
Gui, Font, s10 Normal cBlack
Gui, Add, Edit, x315 y197 w155 Hidden Number vAttackSecondsInput, %attackSeconds%
Gui, Font, s10 Normal cWhite

Gui, Font, s9 Normal c888888
Gui, Add, Text, x25 y230 w450 BackgroundTrans Hidden vAttackDesc1, Presses 2 and spams left click at attack coordinate

; ==================== POTIONS PAGE ====================
Gui, Font, s11 Bold cWhite
Gui, Add, Text, x25 y120 w450 BackgroundTrans Hidden vPotionsTitle, Potion Configuration

Gui, Font, s10 Normal c888888
Gui, Add, Text, x25 y145 w450 BackgroundTrans Hidden vPotionsSubtitle, Each potion lasts 5 minutes

Gui, Add, Text, x25 y170 w450 h2 0x10 Hidden vPotionsSep1

Gui, Font, s10 Normal cWhite
; Potion Keybind
Gui, Add, Text, x25 y190 w280 BackgroundTrans Hidden vPotionLabel1, Potion Keybind (1-9):
Gui, Font, s10 Normal cBlack
Gui, Add, Edit, x315 y187 w155 Hidden Number vPotionKeybindInput, %potionKeybind%
Gui, Font, s10 Normal cWhite

; Amount of potions
Gui, Add, Text, x25 y230 w280 BackgroundTrans Hidden vPotionLabel2, Amount of Potions to Drink (1-9):
Gui, Font, s10 Normal cBlack
Gui, Add, Edit, x315 y227 w155 Hidden Number vPotionAmountInput, %potionAmount%
Gui, Font, s10 Normal cWhite

; Potion drinking coords
Gui, Add, Text, x25 y270 w160 Hidden vPotionLabel3, Potion Drinking Location:
Gui, Add, Button, x190 y265 w80 h25 gGetPotionCoord Hidden vPotionBtn1, Get Coord
Gui, Add, Text, x280 y270 w190 Hidden vPotionCoordText cCCCCCC, Not Set

; Enable potion drinking
Gui, Font, s11 Bold c4da6ff
Gui, Add, Checkbox, x25 y310 w450 BackgroundTrans Hidden vPotionEnabledCheckbox Checked%potionEnabled%, Enable Potion Drinking

Gui, Font, s9 Normal c888888
Gui, Add, Text, x25 y340 w450 h100 BackgroundTrans Hidden vPotionInfo, How it works:`n- Potions are consumed at the start of each cycle`n- Each potion lasts 5 minutes`n- Timer counts down and auto-redrinks when expired`n- Multiple potions are drunk in sequence with 3s delay

; ==================== ORE DETECTION PAGE ====================
Gui, Font, s11 Bold cWhite
Gui, Add, Text, x25 y120 w450 cFFB6C1 BackgroundTrans Hidden vOresTitle, Rare Ore Auto-Favorite

Gui, Font, s10 Normal c888888
Gui, Add, Text, x25 y145 w450 BackgroundTrans Hidden vOresSubtitle, Detects unfavorited ores during selling and auto-favorites them

Gui, Add, Text, x25 y170 w450 h2 0x10 Hidden vOresSep1

Gui, Add, Text, x25 y185 w450 h2 0x10 Hidden vOresSep2

Gui, Font, s10 Bold cWhite
Gui, Add, Text, x25 y235 w450 BackgroundTrans Hidden vOresLabel1, Select Ores to Detect:

Gui, Font, s10 Normal cWhite
Gui, Add, Checkbox, x45 y265 w200 BackgroundTrans Hidden vOreIceiteCheckbox Checked%oreIceiteEnabled%, Iceite
Gui, Add, Checkbox, x45 y295 w200 BackgroundTrans Hidden vOreEtherealiteCheckbox Checked%oreEtherealiteEnabled%, Etherealite
Gui, Add, Checkbox, x45 y325 w200 BackgroundTrans Hidden vOreSuryafalCheckbox Checked%oreSuryafalEnabled%, Suryafal
Gui, Add, Checkbox, x255 y265 w200 BackgroundTrans Hidden vOreHeaveniteCheckbox Checked%oreHeaveniteEnabled%, Heavenite
Gui, Add, Checkbox, x255 y295 w200 BackgroundTrans Hidden vOreGargantuanCheckbox Checked%oreGargantuanEnabled%, Gargantuan
Gui, Add, Checkbox, x255 y325 w200 BackgroundTrans Hidden vOreVoidstarCheckbox Checked%oreVoidstarEnabled%, Voidstar

Gui, Add, Text, x25 y365 w450 h2 0x10 Hidden vOresSep3

Gui, Font, s10 Normal cWhite
Gui, Add, Text, x25 y380 w280 BackgroundTrans Hidden vOresLabel2, Detection Tolerance (0-255):
Gui, Font, s10 Normal cBlack
Gui, Add, Edit, x315 y377 w155 Hidden Number vOreToleranceInput, %oreTolerance%
Gui, Font, s10 Normal cWhite

Gui, Add, Text, x25 y420 w450 h2 0x10 Hidden vOresSep4

; Type for Ore Mode (Always Active)
Gui, Font, s9 Normal c888888
Gui, Add, Text, x25 y435 w450 h60 BackgroundTrans Hidden vTypeForOreDesc, Types ore names in search bar to check if unfavorited.`nUses Images\Iceite_1.png, Etherealite_1.png, etc.`nRemember favorited ores across sessions.

Gui, Font, s10 Normal cWhite
Gui, Add, Button, x25 y505 w200 h30 Hidden vResetFavoritedButton gResetFavorited, Reset Favorited Ores

; Startup Popup Toggle (right side)
Gui, Font, s10 Normal cWhite
Gui, Add, Checkbox, x255 y505 w220 h30 BackgroundTrans Hidden vShowStartupPopupCheckbox Checked%showStartupPopup%, Startup Popup

Gui, Add, Text, x25 y545 w450 h2 0x10 Hidden vOresSep5

; ==================== WEBHOOK PAGE ====================
Gui, Font, s11 Bold cWhite
Gui, Add, Text, x25 y120 w450 BackgroundTrans Hidden vWebhookTitle, Discord Notifications

Gui, Font, s10 Normal c888888
Gui, Add, Text, x25 y145 w450 BackgroundTrans Hidden vWebhookSubtitle, Get notified when cycles complete (optional)

Gui, Add, Text, x25 y170 w450 h2 0x10 Hidden vWebhookSep1

Gui, Font, s10 Normal cWhite
Gui, Add, Text, x25 y190 w450 BackgroundTrans Hidden vWebhookLabel, Discord Webhook URL:
Gui, Font, s10 Normal cBlack ; Change font to black for Edit control
Gui, Add, Edit, x25 y215 w450 h60 Multi Hidden vWebhookInput, %webhookURL%
Gui, Font, s10 Normal cWhite ; Change font back to white

Gui, Font, s9 Normal c666666
Gui, Add, Text, x25 y285 w450 h100 BackgroundTrans Hidden vWebhookInfo, How to setup:`n1. Open Discord Server Settings > Integrations`n2. Create a new Webhook`n3. Copy the webhook URL`n4. Paste it above`n5. Save settings and start the macro`n`nLeave empty to disable notifications.

Gui, +AlwaysOnTop
Gui, Show, w500 h570, The Forge Auto Mine/Sell

; Update coordinate displays if loaded
if (attackCoordX != 0)
    GuiControl,, AttackCoordText, X: %attackCoordX% Y: %attackCoordY%
if (mineCoordX != 0)
    GuiControl,, MineCoordText, X: %mineCoordX% Y: %mineCoordY%
if (stashX != 0)
    GuiControl,, StashText, X: %stashX% Y: %stashY%
if (selItemsX != 0)
    GuiControl,, SelItemsText, X: %selItemsX% Y: %selItemsY%
if (selectAllX != 0)
    GuiControl,, SelectAllText, X: %selectAllX% Y: %selectAllY%
if (acceptX != 0)
    GuiControl,, AcceptText, X: %acceptX% Y: %acceptY%
if (yesX != 0)
    GuiControl,, YesText, X: %yesX% Y: %yesY%
if (sellMenuX != 0)
    GuiControl,, SellMenuXText, X: %sellMenuX% Y: %sellMenuY%
if (potionCoordX != 0)
    GuiControl,, PotionCoordText, X: %potionCoordX% Y: %potionCoordY%
if (rareOreClickX != 0)
    GuiControl,, RareOreCoordText, X: %rareOreClickX% Y: %rareOreClickY%
if (favoriteButtonX != 0)
    GuiControl,, FavoriteCoordText, X: %favoriteButtonX% Y: %favoriteButtonY%

; Highlight home button by default
Gosub, UpdateNavButtons

return

; Navigation functions
ShowHome:
    currentPage := 1
    Gosub, HideAllPages
    Gui, Font, cBlack
    GuiControl, Show, HomeTitle
    GuiControl, Show, HomeSep1
    GuiControl, Show, HomeLabel1
    GuiControl, Show, StatusText
    GuiControl, Show, StartButton
    GuiControl, Show, FixedPosBtn
    GuiControl, Show, SaveBtn
    GuiControl, Show, HomeSep2
    GuiControl, Show, StatsText
    GuiControl, Show, QuickInfo
    Gosub, UpdateNavButtons
    return

ShowCoords:
    currentPage := 2
    Gosub, HideAllPages
    Gui, Font, cBlack
    GuiControl, Show, CoordsTitle
    GuiControl, Show, CoordsSubtitle
    GuiControl, Show, CoordsSep1
    Loop, 8 {
        GuiControl, Show, CoordLabel%A_Index%
        GuiControl, Show, CoordBtn%A_Index%
    }
    GuiControl, Show, StashText
    GuiControl, Show, AttackCoordText
    GuiControl, Show, MineCoordText
    GuiControl, Show, SelItemsText
    GuiControl, Show, SelectAllText
    GuiControl, Show, AcceptText
    GuiControl, Show, YesText
    GuiControl, Show, SellMenuXText
    Gosub, UpdateNavButtons
    return

ShowSettings:
    currentPage := 3
    Gosub, HideAllPages

    Gui, Font, cBlack   ; <-- put this BEFORE showing any controls

    GuiControl, Show, SettingsTitle
    GuiControl, Show, SettingsSubtitle
    GuiControl, Show, SettingsSep1
    GuiControl, Show, SettingsSep2
    GuiControl, Show, SettingsSep3
    GuiControl, Show, SettingsSep4

    Loop, 10 {
        GuiControl, Show, SettingLabel%A_Index%
    }
    
    GuiControl, Show, SettingBtn1
    GuiControl, Show, SettingBtn2

    GuiControl, Show, MiningSecondsInput
    GuiControl, Show, TotalMiningSecondsInput
    GuiControl, Show, RestSecondsInput
    GuiControl, Show, AutoFightCheckbox
    GuiControl, Show, AutoFightDesc
    GuiControl, Show, NotificationCheckbox
    GuiControl, Show, NoRockTimeoutInput
    GuiControl, Show, ImageToleranceInput
    GuiControl, Show, WalkForwardSecondsInput
    GuiControl, Show, NotificationDesc
    GuiControl, Show, RareOreCheckbox
    GuiControl, Show, RareOreCoordText
    GuiControl, Show, FavoriteCoordText
    GuiControl, Show, RareOreToleranceInput
    GuiControl, Show, RareOreDesc

    Gosub, UpdateNavButtons
return

ShowAttack:
    currentPage := 4
    Gosub, HideAllPages
    Gui, Font, cBlack
    GuiControl, Show, AttackTitle
    GuiControl, Show, AttackSubtitle
    GuiControl, Show, AttackSep1
    GuiControl, Show, AttackLabel1
    GuiControl, Show, AttackSecondsInput
    GuiControl, Show, AttackDesc1
    Gosub, UpdateNavButtons
return

ShowPotions:
    currentPage := 5
    Gosub, HideAllPages
    Gui, Font, cBlack
    GuiControl, Show, PotionsTitle
    GuiControl, Show, PotionsSubtitle
    GuiControl, Show, PotionsSep1
    GuiControl, Show, PotionLabel1
    GuiControl, Show, PotionLabel2
    GuiControl, Show, PotionLabel3
    GuiControl, Show, PotionKeybindInput
    GuiControl, Show, PotionAmountInput
    GuiControl, Show, PotionBtn1
    GuiControl, Show, PotionCoordText
    GuiControl, Show, PotionEnabledCheckbox
    GuiControl, Show, PotionInfo
    Gosub, UpdateNavButtons
    return

ShowOres:
    currentPage := 7
    Gui, Font, cBlack
    Gosub, HideAllPages
    GuiControl, Show, OresTitle
    GuiControl, Show, OresSubtitle
    GuiControl, Show, OresSep1
    GuiControl, Show, OresSep2
    GuiControl, Show, OresLabel1
    GuiControl, Show, OreIceiteCheckbox
    GuiControl, Show, OreEtherealiteCheckbox
    GuiControl, Show, OreSuryafalCheckbox
    GuiControl, Show, OreHeaveniteCheckbox
    GuiControl, Show, OreGargantuanCheckbox
    GuiControl, Show, OreVoidstarCheckbox
    GuiControl, Show, OresSep3
    GuiControl, Show, OresLabel2
    GuiControl, Show, OreToleranceInput
    GuiControl, Show, OresSep4
    GuiControl, Show, TypeForOreDesc
    GuiControl, Show, ResetFavoritedButton
    GuiControl, Show, OresSep5
    GuiControl, Show, ShowStartupPopupCheckbox
    Gosub, UpdateNavButtons
return

ShowWebhook:
    currentPage := 6
    Gui, Font, cBlack
    Gosub, HideAllPages
    GuiControl, Show, WebhookTitle
    GuiControl, Show, WebhookSubtitle
    GuiControl, Show, WebhookSep1
    GuiControl, Show, WebhookLabel
    GuiControl, Show, WebhookInput
    GuiControl, Show, WebhookInfo
    Gosub, UpdateNavButtons
    return

HideAllPages:
    ; Hide Home
    GuiControl, Hide, HomeTitle
    GuiControl, Hide, HomeSep1
    GuiControl, Hide, HomeLabel1
    GuiControl, Hide, StatusText
    GuiControl, Hide, StartButton
    GuiControl, Hide, FixedPosBtn
    GuiControl, Hide, SaveBtn
    GuiControl, Hide, HomeSep2
    GuiControl, Hide, QuickInfo
    GuiControl, Hide, StatsText
    
    ; Hide Coords
    GuiControl, Hide, CoordsTitle
    GuiControl, Hide, CoordsSubtitle
    GuiControl, Hide, CoordsSep1
    Loop, 8 {
        GuiControl, Hide, CoordLabel%A_Index%
        GuiControl, Hide, CoordBtn%A_Index%
    }
    GuiControl, Hide, StashText
    GuiControl, Hide, AttackCoordText
    GuiControl, Hide, MineCoordText
    GuiControl, Hide, SelItemsText
    GuiControl, Hide, SelectAllText
    GuiControl, Hide, AcceptText
    GuiControl, Hide, YesText
    GuiControl, Hide, SellMenuXText
    
    ; Hide Settings
    GuiControl, Hide, SettingsTitle
    GuiControl, Hide, SettingsSubtitle
    GuiControl, Hide, SettingsSep1
    GuiControl, Hide, SettingsSep2
    GuiControl, Hide, SettingsSep3
    GuiControl, Hide, SettingsSep4
    Loop, 10 {
        GuiControl, Hide, SettingLabel%A_Index%
    }
    GuiControl, Hide, SettingBtn1
    GuiControl, Hide, SettingBtn2
    GuiControl, Hide, MiningSecondsInput
    GuiControl, Hide, TotalMiningSecondsInput
    GuiControl, Hide, RestSecondsInput
    GuiControl, Hide, AutoFightCheckbox
    GuiControl, Hide, AutoFightDesc
    GuiControl, Hide, NotificationCheckbox
    GuiControl, Hide, NoRockTimeoutInput
    GuiControl, Hide, ImageToleranceInput
    GuiControl, Hide, WalkForwardSecondsInput
    GuiControl, Hide, NotificationDesc
    GuiControl, Hide, RareOreCheckbox
    GuiControl, Hide, RareOreCoordText
    GuiControl, Hide, FavoriteCoordText
    GuiControl, Hide, RareOreToleranceInput
    GuiControl, Hide, RareOreDesc
    
    ; Hide Attack
    GuiControl, Hide, AttackTitle
    GuiControl, Hide, AttackSubtitle
    GuiControl, Hide, AttackSep1
    GuiControl, Hide, AttackLabel1
    GuiControl, Hide, AttackSecondsInput
    GuiControl, Hide, AttackDesc1
    
    ; Hide Potions
    GuiControl, Hide, PotionsTitle
    GuiControl, Hide, PotionsSubtitle
    GuiControl, Hide, PotionsSep1
    GuiControl, Hide, PotionLabel1
    GuiControl, Hide, PotionLabel2
    GuiControl, Hide, PotionLabel3
    GuiControl, Hide, PotionKeybindInput
    GuiControl, Hide, PotionAmountInput
    GuiControl, Hide, PotionBtn1
    GuiControl, Hide, PotionCoordText
    GuiControl, Hide, PotionEnabledCheckbox
    GuiControl, Hide, PotionInfo
    
    ; Hide Ores
    GuiControl, Hide, OresTitle
    GuiControl, Hide, OresSubtitle
    GuiControl, Hide, OresSep1
    GuiControl, Hide, OresSep2
    GuiControl, Hide, OresSep3
    GuiControl, Hide, OresSep4
    GuiControl, Hide, OresLabel1
    GuiControl, Hide, OresLabel2
    GuiControl, Hide, OresLabel3
    GuiControl, Hide, OresLabel11
    GuiControl, Hide, OreIceiteCheckbox
    GuiControl, Hide, OreEtherealiteCheckbox
    GuiControl, Hide, OreSuryafalCheckbox
    GuiControl, Hide, OreHeaveniteCheckbox
    GuiControl, Hide, OreGargantuanCheckbox
    GuiControl, Hide, OreVoidstarCheckbox
    GuiControl, Hide, OreToleranceInput
    GuiControl, Hide, TypeForOreDesc
    GuiControl, Hide, ResetFavoritedButton
    GuiControl, Hide, OresSep5
    GuiControl, Hide, ShowStartupPopupCheckbox
    GuiControl, Hide, CustomOreCheckbox
    GuiControl, Hide, CustomOreInput
    GuiControl, Hide, CustomOreInfo
    GuiControl, Hide, OreInfoBtn
    
    ; Hide Webhook
    GuiControl, Hide, WebhookTitle
    GuiControl, Hide, WebhookSubtitle
    GuiControl, Hide, WebhookSep1
    GuiControl, Hide, WebhookLabel
    GuiControl, Hide, WebhookInput
    GuiControl, Hide, WebhookInfo
    return

UpdateNavButtons:
    ; Re-enable all navigation buttons
    GuiControl, -Disabled, BtnHome
    GuiControl, -Disabled, BtnCoords
    GuiControl, -Disabled, BtnSettings
    GuiControl, -Disabled, BtnAttack
    GuiControl, -Disabled, BtnPotions
    GuiControl, -Disabled, BtnWebhook
    GuiControl, -Disabled, BtnOres

    ; Disable only the active page's button
    if (currentPage = 1)
        GuiControl, +Disabled, BtnHome
    else if (currentPage = 2)
        GuiControl, +Disabled, BtnCoords
    else if (currentPage = 3)
        GuiControl, +Disabled, BtnSettings
    else if (currentPage = 4)
        GuiControl, +Disabled, BtnAttack
    else if (currentPage = 5)
        GuiControl, +Disabled, BtnPotions
    else if (currentPage = 6)
        GuiControl, +Disabled, BtnWebhook
    else if (currentPage = 7)
        GuiControl, +Disabled, BtnOres
return

; Toggle Auto Fight
ToggleAutoFight:
    Gui, Submit, NoHide
    GuiControlGet, autoFightEnabled,, AutoFightCheckbox
    return

; Type for Ore is always enabled (no toggle needed)

; Reset all favorited ores
ResetFavorited:
    global oreIceiteFavorited, oreEtherealiteFavorited, oreSuryafalFavorited
    global oreHeavenit​eFavorited, oreGargantuanFavorited, oreVoidstarFavorited
    global oreIceiteEnabled, oreEtherealiteEnabled, oreSuryafalEnabled
    global oreHeaveniteEnabled, oreGargantuanEnabled, oreVoidstarEnabled
    
    ; Reset all favorited flags
    oreIceiteFavorited := false
    oreEtherealiteFavorited := false
    oreSuryafalFavorited := false
    oreHeavenit​eFavorited := false
    oreGargantuanFavorited := false
    oreVoidstarFavorited := false
    
    ; Disable all checkboxes
    oreIceiteEnabled := false
    oreEtherealiteEnabled := false
    oreSuryafalEnabled := false
    oreHeaveniteEnabled := false
    oreGargantuanEnabled := false
    oreVoidstarEnabled := false
    
    ; Uncheck all checkboxes in GUI
    GuiControl,, OreIceiteCheckbox, 0
    GuiControl,, OreEtherealiteCheckbox, 0
    GuiControl,, OreSuryafalCheckbox, 0
    GuiControl,, OreHeaveniteCheckbox, 0
    GuiControl,, OreGargantuanCheckbox, 0
    GuiControl,, OreVoidstarCheckbox, 0
    
    ; Clear from settings.ini
    IniWrite, 0, settings.ini, TypeForOre, IceiteFavorited
    IniWrite, 0, settings.ini, TypeForOre, EtherealiteFavorited
    IniWrite, 0, settings.ini, TypeForOre, SuryafalFavorited
    IniWrite, 0, settings.ini, TypeForOre, Heavenit​eFavorited
    IniWrite, 0, settings.ini, TypeForOre, GargantuanFavorited
    IniWrite, 0, settings.ini, TypeForOre, VoidstarFavorited
    
    MsgBox, 64, Reset Complete, All favorited ores have been reset!`n`nYou can now favorite them again on the next cycle.
    return

; Coordinate getter functions
GetAttackCoord:
    GuiControl,, StatusText, Click on the attack location in 2 seconds...
    Sleep, 2000
    MouseGetPos, attackCoordX, attackCoordY
    GuiControl,, AttackCoordText, X: %attackCoordX% Y: %attackCoordY%
    GuiControl,, StatusText, Attack coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetMineCoord:
    GuiControl,, StatusText, Click on the mining location in 2 seconds...
    Sleep, 2000
    MouseGetPos, mineCoordX, mineCoordY
    GuiControl,, MineCoordText, X: %mineCoordX% Y: %mineCoordY%
    GuiControl,, StatusText, Mining coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

ShowOreInfo:
    MsgBox, 64, Ore Detection - How it Works, 
    (
How it works:

 After clicking Select All, waits 5s then scans

 Detects ores WITHOUT yellow star (unfavorited)

 Closes sell menu, searches & favorites each ore

 Images: Iceite.png, Etherealite.png, Suryafal.png,
  Heavenite.png, Gargantuan.png, Voidstar.png

 Custom ore: Uses Custom.png image file
    )
    return

GetStash:
    GuiControl,, StatusText, Click on "Stash" button in 2 seconds...
    Sleep, 2000
    MouseGetPos, stashX, stashY
    GuiControl,, StashText, X: %stashX% Y: %stashY%
    GuiControl,, StatusText, Stash coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetSelItems:
    GuiControl,, StatusText, Click on "Sel Items" button in 2 seconds...
    Sleep, 2000
    MouseGetPos, selItemsX, selItemsY
    GuiControl,, SelItemsText, X: %selItemsX% Y: %selItemsY%
    GuiControl,, StatusText, Sel Items coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetSelectAll:
    GuiControl,, StatusText, Click on "Select All" button in 2 seconds...
    Sleep, 2000
    MouseGetPos, selectAllX, selectAllY
    GuiControl,, SelectAllText, X: %selectAllX% Y: %selectAllY%
    GuiControl,, StatusText, Select All coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetAccept:
    GuiControl,, StatusText, Click on "Accept" button in 2 seconds...
    Sleep, 2000
    MouseGetPos, acceptX, acceptY
    GuiControl,, AcceptText, X: %acceptX% Y: %acceptY%
    GuiControl,, StatusText, Accept coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetYes:
    GuiControl,, StatusText, Click on "Yes" button in 2 seconds...
    Sleep, 2000
    MouseGetPos, yesX, yesY
    GuiControl,, YesText, X: %yesX% Y: %yesY%
    GuiControl,, StatusText, Yes coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetSellMenuX:
    GuiControl,, StatusText, Click on Sell Menu "X" close button in 2 seconds...
    Sleep, 2000
    MouseGetPos, sellMenuX, sellMenuY
    GuiControl,, SellMenuXText, X: %sellMenuX% Y: %sellMenuY%
    GuiControl,, StatusText, Sell Menu X coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetPotionCoord:
    GuiControl,, StatusText, Click on potion drinking location in 2 seconds...
    Sleep, 2000
    MouseGetPos, potionCoordX, potionCoordY
    GuiControl,, PotionCoordText, X: %potionCoordX% Y: %potionCoordY%
    GuiControl,, StatusText, Potion coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetRareOreCoord:
    GuiControl,, StatusText, Click on rare ore in inventory in 2 seconds...
    Sleep, 2000
    MouseGetPos, rareOreClickX, rareOreClickY
    GuiControl,, RareOreCoordText, X: %rareOreClickX% Y: %rareOreClickY%
    GuiControl,, StatusText, Rare ore coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

GetFavoriteCoord:
    GuiControl,, StatusText, Click on favorite button in 2 seconds...
    Sleep, 2000
    MouseGetPos, favoriteButtonX, favoriteButtonY
    GuiControl,, FavoriteCoordText, X: %favoriteButtonX% Y: %favoriteButtonY%
    GuiControl,, StatusText, Favorite button coordinate saved!
    Sleep, 500
    GuiControl,, StatusText, Ready to start
    return

; Save settings function
SaveSettings:
    GuiControlGet, webhookURL,, WebhookInput
    GuiControlGet, autoFightEnabled,, AutoFightCheckbox
    GuiControlGet, miningSeconds,, MiningSecondsInput
    GuiControlGet, totalMiningSeconds,, TotalMiningSecondsInput
    GuiControlGet, restSeconds,, RestSecondsInput
    GuiControlGet, attackSeconds,, AttackSecondsInput
    GuiControlGet, potionKeybind,, PotionKeybindInput
    GuiControlGet, potionAmount,, PotionAmountInput
    GuiControlGet, potionEnabled,, PotionEnabledCheckbox
    GuiControlGet, notificationCheckEnabled,, NotificationCheckbox
    GuiControlGet, noRockTimeoutSeconds,, NoRockTimeoutInput
    GuiControlGet, imageTolerance,, ImageToleranceInput
    GuiControlGet, walkForwardSeconds,, WalkForwardSecondsInput
    GuiControlGet, rareOreEnabled,, RareOreCheckbox
    GuiControlGet, rareOreTolerance,, RareOreToleranceInput
    GuiControlGet, oreIceiteEnabled,, OreIceiteCheckbox
    GuiControlGet, oreEtherealiteEnabled,, OreEtherealiteCheckbox
    GuiControlGet, oreSuryafalEnabled,, OreSuryafalCheckbox
    GuiControlGet, oreHeaveniteEnabled,, OreHeaveniteCheckbox
    GuiControlGet, oreGargantuanEnabled,, OreGargantuanCheckbox
    GuiControlGet, oreVoidstarEnabled,, OreVoidstarCheckbox
    GuiControlGet, oreTolerance,, OreToleranceInput
    GuiControlGet, customOreEnabled,, CustomOreCheckbox
    GuiControlGet, customOreName,, CustomOreInput
    
    ; Type for Ore is always enabled
    typeForOreEnabled := 1
    
    ; Validate mining seconds (1-3600)
    if (miningSeconds < 1)
        miningSeconds := 1
    if (miningSeconds > 3600)
        miningSeconds := 3600
    
    ; Validate total mining seconds (1-7200)
    if (totalMiningSeconds < 1)
        totalMiningSeconds := 1
    if (totalMiningSeconds > 7200)
        totalMiningSeconds := 7200
    
    ; Validate rest seconds (1-60)
    if (restSeconds < 1)
        restSeconds := 1
    if (restSeconds > 60)
        restSeconds := 60
    
    ; Validate image tolerance (0-255)
    if (imageTolerance < 0)
        imageTolerance := 0
    if (imageTolerance > 255)
        imageTolerance := 255
    
    ; Validate rare ore tolerance (0-255)
    if (rareOreTolerance < 0)
        rareOreTolerance := 0
    if (rareOreTolerance > 255)
        rareOreTolerance := 255
    
    ; Validate ore tolerance (0-255)
    if (oreTolerance < 0)
        oreTolerance := 0
    if (oreTolerance > 255)
        oreTolerance := 255
    
    ; Validate potion settings
    if (potionKeybind < 1)
        potionKeybind := 1
    if (potionKeybind > 9)
        potionKeybind := 9
    if (potionAmount < 1)
        potionAmount := 1
    if (potionAmount > 9)
        potionAmount := 9
    
    ; Save Coordinates
    IniWrite, %mineCoordX%, settings.ini, Coordinates, mineCoordX
    IniWrite, %mineCoordY%, settings.ini, Coordinates, mineCoordY
    IniWrite, %attackCoordX%, settings.ini, Coordinates, attackCoordX
    IniWrite, %attackCoordY%, settings.ini, Coordinates, attackCoordY
    IniWrite, %stashX%, settings.ini, Coordinates, stashX
    IniWrite, %stashY%, settings.ini, Coordinates, stashY
    IniWrite, %selItemsX%, settings.ini, Coordinates, selItemsX
    IniWrite, %selItemsY%, settings.ini, Coordinates, selItemsY
    IniWrite, %selectAllX%, settings.ini, Coordinates, selectAllX
    IniWrite, %selectAllY%, settings.ini, Coordinates, selectAllY
    IniWrite, %acceptX%, settings.ini, Coordinates, acceptX
    IniWrite, %acceptY%, settings.ini, Coordinates, acceptY
    IniWrite, %yesX%, settings.ini, Coordinates, yesX
    IniWrite, %yesY%, settings.ini, Coordinates, yesY
    IniWrite, %sellMenuX%, settings.ini, Coordinates, sellMenuX
    IniWrite, %sellMenuY%, settings.ini, Coordinates, sellMenuY
    
    ; Save General Settings
    IniWrite, %webhookURL%, settings.ini, Settings, webhookURL
    IniWrite, %totalMiningSeconds%, settings.ini, Settings, totalMiningSeconds
    IniWrite, %miningSeconds%, settings.ini, Settings, miningSeconds
    IniWrite, %autoFightEnabled%, settings.ini, Settings, autoFightEnabled
    IniWrite, %restSeconds%, settings.ini, Settings, restSeconds
    
    ; Save Attack Settings
    IniWrite, %attackSeconds%, settings.ini, Attack, attackSeconds
    
    ; Save Potion Settings
    IniWrite, %potionKeybind%, settings.ini, Potion, potionKeybind
    IniWrite, %potionAmount%, settings.ini, Potion, potionAmount
    IniWrite, %potionCoordX%, settings.ini, Potion, potionCoordX
    IniWrite, %potionCoordY%, settings.ini, Potion, potionCoordY
    IniWrite, %potionEnabled%, settings.ini, Potion, potionEnabled
    
    ; Save Notification Settings
    IniWrite, %notificationCheckEnabled%, settings.ini, NotificationDetection, enabled
    IniWrite, %noRockTimeoutSeconds%, settings.ini, NotificationDetection, noRockTimeoutSeconds
    IniWrite, %imageTolerance%, settings.ini, NotificationDetection, imageTolerance
    IniWrite, %walkForwardSeconds%, settings.ini, NotificationDetection, walkForwardSeconds
    IniWrite, %searchRegionX1%, settings.ini, NotificationDetection, searchRegionX1
    IniWrite, %searchRegionY1%, settings.ini, NotificationDetection, searchRegionY1
    IniWrite, %searchRegionX2%, settings.ini, NotificationDetection, searchRegionX2
    IniWrite, %searchRegionY2%, settings.ini, NotificationDetection, searchRegionY2
    
    ; Save Ore Region
    IniWrite, %oreRegionX1%, settings.ini, OreDetection, oreRegionX1
    IniWrite, %oreRegionY1%, settings.ini, OreDetection, oreRegionY1
    IniWrite, %oreRegionX2%, settings.ini, OreDetection, oreRegionX2
    IniWrite, %oreRegionY2%, settings.ini, OreDetection, oreRegionY2
    
    ; Save Rare Ore Settings
    IniWrite, %rareOreEnabled%, settings.ini, RareOre, enabled
    IniWrite, %rareOreClickX%, settings.ini, RareOre, clickX
    IniWrite, %rareOreClickY%, settings.ini, RareOre, clickY
    IniWrite, %rareOreTolerance%, settings.ini, RareOre, tolerance
    IniWrite, %favoriteButtonX%, settings.ini, RareOre, favoriteButtonX
    IniWrite, %favoriteButtonY%, settings.ini, RareOre, favoriteButtonY
    
    ; Save Ore Detection Settings (removed - using Type for Ore only)
    IniWrite, %oreIceiteEnabled%, settings.ini, OreDetection, iceite
    IniWrite, %oreEtherealiteEnabled%, settings.ini, OreDetection, etherealite
    IniWrite, %oreSuryafalEnabled%, settings.ini, OreDetection, suryafal
    IniWrite, %oreHeaveniteEnabled%, settings.ini, OreDetection, heavenite
    IniWrite, %oreGargantuanEnabled%, settings.ini, OreDetection, gargantuan
    IniWrite, %oreVoidstarEnabled%, settings.ini, OreDetection, voidstar
    IniWrite, %oreTolerance%, settings.ini, OreDetection, tolerance
    IniWrite, %customOreEnabled%, settings.ini, OreDetection, customEnabled
    IniWrite, %customOreName%, settings.ini, OreDetection, customName
    
    ; Save Type for Ore Settings (always enabled)
    IniWrite, 1, settings.ini, TypeForOre, enabled
    IniWrite, %oreIceiteFavorited%, settings.ini, TypeForOre, IceiteFavorited
    IniWrite, %oreEtherealiteFavorited%, settings.ini, TypeForOre, EtherealiteFavorited
    IniWrite, %oreSuryafalFavorited%, settings.ini, TypeForOre, SuryafalFavorited
    IniWrite, %oreHeavenit​eFavorited%, settings.ini, TypeForOre, Heavenit​eFavorited
    IniWrite, %oreGargantuanFavorited%, settings.ini, TypeForOre, GargantuanFavorited
    IniWrite, %oreVoidstarFavorited%, settings.ini, TypeForOre, VoidstarFavorited
    IniWrite, %showStartupPopup%, settings.ini, TypeForOre, showStartupPopup
    
    GuiControl,, StatusText, Settings saved successfully!
    Sleep, 1500
    GuiControl,, StatusText, Ready to start
    return

; Fixed Position function
FixedPosition:
    global robloxWindowTitle
    
    GuiControl,, StatusText, Setting fixed position...
    
    ; Find Roblox window
    WinGet, robloxWindow, List, %robloxWindowTitle%
    
    if (robloxWindow = 0) {
        MsgBox, 48, Roblox Not Found, Could not find Roblox window!`n`nMake sure Roblox is running.
        GuiControl,, StatusText, Roblox window not found!
        Sleep, 1500
        GuiControl,, StatusText, Ready to start
        return
    }
    
    ; Get the first Roblox window
    WinGet, robloxID, ID, %robloxWindowTitle%
    
    ; Restore window if minimized
    WinRestore, ahk_id %robloxID%
    Sleep, 200
    
    ; Set Roblox window to 1280x720 (16:9 aspect ratio)
    ; Better for ore detection - less compression, more accurate colors
    WinMove, ahk_id %robloxID%,, 0, 0, 1280, 720
    Sleep, 300
    
    ; Position this GUI to the right of Roblox
    Gui, Show, x1290 y0, The Forge Auto Mine/Sell
    
    GuiControl,, StatusText, Fixed position set! Roblox: 1280x720 @ 0`,0 | GUI @ 1290`,0
    Sleep, 2000
    GuiControl,, StatusText, Ready to start
    return

; F4 - Region Selector
F4::
    if (isSelectingRegion)
        return
    
    isSelectingRegion := true
    
    ; Default region if not set (center of screen for visibility)
    if (searchRegionX1 = 0) {
        searchRegionX1 := Floor((A_ScreenWidth / 2) - 200)
        searchRegionY1 := Floor((A_ScreenHeight / 2) - 150)
        searchRegionX2 := Floor((A_ScreenWidth / 2) + 200)
        searchRegionY2 := Floor((A_ScreenHeight / 2) + 150)
    }
    
    ; Calculate initial dimensions
    boxWidth := Abs(searchRegionX2 - searchRegionX1)
    boxHeight := Abs(searchRegionY2 - searchRegionY1)
    
    ; Ensure minimum size
    if (boxWidth < 200)
        boxWidth := 200
    if (boxHeight < 100)
        boxHeight := 100
    
    ; Ensure starting position is valid
    startX := Floor(searchRegionX1)
    startY := Floor(searchRegionY1)
    
    ; Create visible window with border
    Gui, 2:New, +AlwaysOnTop +Resize +LastFound +ToolWindow
    Gui, 2:Color, 000000
    
    ; Make semi-transparent
    WinSet, Transparent, 180
    
    Gui, 2:Font, s14 Bold cFFFF00
    
    ; Big visible title
    Gui, 2:Add, Text, x10 y10 w%boxWidth% cFFFF00 BackgroundTrans Center, ROCK NOTIFICATION REGION
    Gui, 2:Font, s11 Normal cFFFFFF
    Gui, 2:Add, Text, x10 y45 w%boxWidth% cFFFFFF BackgroundTrans Center, Drag titlebar to move
    Gui, 2:Add, Text, x10 y70 w%boxWidth% cFFFFFF BackgroundTrans Center, Drag edges/corners to resize
    Gui, 2:Add, Text, x10 y95 w%boxWidth% cLime BackgroundTrans Center, Press F4 again to SAVE
    
    Gui, 2:Show, x%startX% y%startY% w%boxWidth% h%boxHeight%, Rock Region Selector - Press F4 to Save
    
    ; Wait for F4 to be released first (from the initial press)
    KeyWait, F4
    
    ; Now wait for F4 to be pressed again
    KeyWait, F4, D
    
    ; Get final position
    WinGetPos, finalX, finalY, finalW, finalH, Rock Region Selector - Press F4 to Save
    searchRegionX1 := finalX
    searchRegionY1 := finalY
    searchRegionX2 := finalX + finalW
    searchRegionY2 := finalY + finalH
    
    ; Save to settings
    IniWrite, %searchRegionX1%, settings.ini, NotificationDetection, searchRegionX1
    IniWrite, %searchRegionY1%, settings.ini, NotificationDetection, searchRegionY1
    IniWrite, %searchRegionX2%, settings.ini, NotificationDetection, searchRegionX2
    IniWrite, %searchRegionY2%, settings.ini, NotificationDetection, searchRegionY2
    
    Gui, 2:Destroy
    isSelectingRegion := false
    
    MsgBox, 64, Saved!, Rock notification region saved!`n`nPosition: %searchRegionX1%`, %searchRegionY1%`nSize: %finalW% x %finalH%
    return

; F5 - Select Ore Detection Region
F5::
    if (isSelectingOreRegion)
        return
    
    isSelectingOreRegion := true
    
    ; Default region (800x600 window)
    if (oreRegionX1 = 0) {
        oreRegionX1 := 0
        oreRegionY1 := 0
        oreRegionX2 := 800
        oreRegionY2 := 600
    }
    
    ; Calculate initial dimensions
    oreBoxWidth := Abs(oreRegionX2 - oreRegionX1)
    oreBoxHeight := Abs(oreRegionY2 - oreRegionY1)
    
    ; Ensure minimum size
    if (oreBoxWidth < 200)
        oreBoxWidth := 200
    if (oreBoxHeight < 100)
        oreBoxHeight := 100
    
    ; Ensure starting position is valid
    oreStartX := Floor(oreRegionX1)
    oreStartY := Floor(oreRegionY1)
    
    ; Create visible window with border
    Gui, 3:New, +AlwaysOnTop +Resize +LastFound +ToolWindow
    Gui, 3:Color, FF0000
    
    ; Make semi-transparent
    WinSet, Transparent, 180
    
    Gui, 3:Font, s14 Bold cFFFF00
    
    ; Big visible title
    Gui, 3:Add, Text, x10 y10 w%oreBoxWidth% cFFFF00 BackgroundTrans Center, ORE DETECTION REGION
    Gui, 3:Font, s11 Normal cFFFFFF
    Gui, 3:Add, Text, x10 y45 w%oreBoxWidth% cFFFFFF BackgroundTrans Center, Drag titlebar to move
    Gui, 3:Add, Text, x10 y70 w%oreBoxWidth% cFFFFFF BackgroundTrans Center, Drag edges/corners to resize
    Gui, 3:Add, Text, x10 y95 w%oreBoxWidth% cLime BackgroundTrans Center, Press F5 again to SAVE
    
    Gui, 3:Show, x%oreStartX% y%oreStartY% w%oreBoxWidth% h%oreBoxHeight%, Ore Region Selector - Press F5 to Save
    
    ; Wait for F5 to be released first (from the initial press)
    KeyWait, F5
    
    ; Now wait for F5 to be pressed again
    KeyWait, F5, D
    
    ; Get final position
    WinGetPos, oreFinalX, oreFinalY, oreFinalW, oreFinalH, Ore Region Selector - Press F5 to Save
    oreRegionX1 := oreFinalX
    oreRegionY1 := oreFinalY
    oreRegionX2 := oreFinalX + oreFinalW
    oreRegionY2 := oreFinalY + oreFinalH
    
    ; Close the window
    Gui, 3:Destroy
    
    isSelectingOreRegion := false
    
    ; Save to settings
    IniWrite, %oreRegionX1%, settings.ini, OreDetection, oreRegionX1
    IniWrite, %oreRegionY1%, settings.ini, OreDetection, oreRegionY1
    IniWrite, %oreRegionX2%, settings.ini, OreDetection, oreRegionX2
    IniWrite, %oreRegionY2%, settings.ini, OreDetection, oreRegionY2
    
    MsgBox, Ore detection region saved!`nX1: %oreRegionX1% Y1: %oreRegionY1%`nX2: %oreRegionX2% Y2: %oreRegionY2%
    return

; Update stats display
UpdateStats:
    global potionEndTime
    global rockCount
    if (!isRunning)
        return
    elapsedTime := Round((A_TickCount - startTime) / 60000, 1)
    GuiControl,, StatsText, Cycles: %cycleCount% | Rocks: %rockCount% | Time: %elapsedTime%m
    
    ; Update potion timer
    if (potionEndTime > 0) {
        remainingTime := potionEndTime - A_TickCount
        if (remainingTime > 0) {
            minutes := Floor(remainingTime / 60000)
            seconds := Floor(Mod(remainingTime, 60000) / 1000)
            GuiControl,, PotionTimerText, Potion Timer: %minutes%m %seconds%s
        } else {
            GuiControl,, PotionTimerText, Potion Timer: Expired
        }
    } else {
        GuiControl,, PotionTimerText, Potion Timer: --
    }
    return

; Main Loop
MainLoop:
    global potionEndTime
    if (!isRunning)
        return
    
    ; Check if potions need to be drunk
    if (potionEnabled and (potionEndTime = 0 or A_TickCount >= potionEndTime)) {
        DrinkPotions()
    }
    
    ; Calculate total mining time
    totalMiningTime := totalMiningSeconds * 1000
    totalMinedTime := 0
    
    ; === MINING/FIGHTING PHASE ===
    if (autoFightEnabled) {
        ; AUTO FIGHT MODE: Alternate between mining and attacking
        ; Timer persists across cycles - only resets on rock detection or walk
        
        while (totalMinedTime < totalMiningTime and isRunning) {
            ; Press 1 to equip pickaxe
            GuiControl,, StatusText, Equipping pickaxe...
            Send, 1
            Sleep, 1000
            
            if (!isRunning)
                return
            
            ; Mine for set duration
            miningDuration := miningSeconds * 1000
            endTime := A_TickCount + miningDuration
            
            while (A_TickCount < endTime and isRunning) {
                remainingMs := endTime - A_TickCount
                remainingSeconds := Floor(remainingMs / 1000)
                totalRemaining := Floor((totalMiningTime - totalMinedTime) / 1000)
                
                GuiControl,, StatusText, Mining (%remainingSeconds%s) | Total: %totalRemaining%s left
                
                Click, %mineCoordX%, %mineCoordY%
                Sleep, 50
                
                ; Check for notification (rock mined)
                if (notificationCheckEnabled) {
                    ; Only check if cooldown passed (prevent duplicate counts)
                    timeSinceLastDetection := (A_TickCount - lastRockDetectionTime) / 1000
                    if (timeSinceLastDetection >= rockDetectionCooldown) {
                        GetSearchCoords(sx1, sy1, sx2, sy2)
                        ImageSearch, foundX, foundY, sx1, sy1, sx2, sy2, *%imageTolerance% %notificationImagePath%
                        
                        if (ErrorLevel = 0) {
                            ; Rock detected!
                            rockCount++
                            lastRockTime := A_TickCount
                            lastRockDetectionTime := A_TickCount
                        }
                    }
                    
                    ; Check if timeout reached without rock
                    timeSinceRock := (A_TickCount - lastRockTime) / 1000
                    if (timeSinceRock >= noRockTimeoutSeconds) {
                        ; FORCE WALK - timeout reached
                        GuiControl,, StatusText, %noRockTimeoutSeconds%s timeout! Walking forward...
                        SendDiscordWebhook("No rocks for " . noRockTimeoutSeconds . "s - walking forward")
                        
                        ; Walk forward immediately
                        walkDuration := Floor(walkForwardSeconds * 1000)
                        Send, {w down}
                        Sleep, walkDuration
                        Send, {w up}
                        Sleep, 500
                        
                        lastRockTime := A_TickCount
                        GuiControl,, StatusText, Repositioned! Continuing...
                    }
                }
            }
            
            totalMinedTime += miningDuration
            
            if (!isRunning)
                return
            
            ; Check if we've reached total mining time
            if (totalMinedTime >= totalMiningTime)
                break
            
            ; Press 2 to equip weapon
            GuiControl,, StatusText, Equipping weapon...
            Send, 2
            Sleep, 1000
            
            if (!isRunning)
                return
            
            ; Attack - spam left click at attack coord
            attackDuration := attackSeconds * 1000
            endTime := A_TickCount + attackDuration
            
            while (A_TickCount < endTime and isRunning) {
                remainingMs := endTime - A_TickCount
                remainingSeconds := Floor(remainingMs / 1000)
                totalRemaining := Floor((totalMiningTime - totalMinedTime) / 1000)
                
                GuiControl,, StatusText, Attacking (%remainingSeconds%s) | Mining: %totalRemaining%s left
                Click, %attackCoordX%, %attackCoordY%
                Sleep, 1
            }
            
            if (!isRunning)
                return
        }
    } else {
        ; MINING ONLY MODE: Just mine continuously without switching
        ; Timer persists across cycles - only resets on rock detection or walk
        GuiControl,, StatusText, Equipping pickaxe...
        Send, 1
        Sleep, 1000
        
        if (!isRunning)
            return
        
        ; Mine continuously for the entire duration
        endTime := A_TickCount + totalMiningTime
        
        while (A_TickCount < endTime and isRunning) {
            remainingMs := endTime - A_TickCount
            remainingSeconds := Floor(remainingMs / 1000)
            
            GuiControl,, StatusText, Mining... %remainingSeconds%s remaining
            
            Click, %mineCoordX%, %mineCoordY%
            Sleep, 50
            
            ; Check for notification (rock mined)
            if (notificationCheckEnabled) {
                ; Only check if cooldown passed (prevent duplicate counts)
                timeSinceLastDetection := (A_TickCount - lastRockDetectionTime) / 1000
                if (timeSinceLastDetection >= rockDetectionCooldown) {
                    GetSearchCoords(sx1, sy1, sx2, sy2)
                    ImageSearch, foundX, foundY, sx1, sy1, sx2, sy2, *%imageTolerance% %notificationImagePath%
                    
                    if (ErrorLevel = 0) {
                        ; Rock detected!
                        rockCount++
                        lastRockTime := A_TickCount
                        lastRockDetectionTime := A_TickCount
                    }
                }
                
                ; Check if timeout reached without rock
                timeSinceRock := (A_TickCount - lastRockTime) / 1000
                if (timeSinceRock >= noRockTimeoutSeconds) {
                    ; FORCE WALK - timeout reached
                    GuiControl,, StatusText, %noRockTimeoutSeconds%s timeout! Walking forward...
                    SendDiscordWebhook("No rocks for " . noRockTimeoutSeconds . "s - walking forward")
                    
                    ; Walk forward immediately
                    walkDuration := Floor(walkForwardSeconds * 1000)
                    Send, {w down}
                    Sleep, walkDuration
                    Send, {w up}
                    Sleep, 500
                    
                    lastRockTime := A_TickCount
                    GuiControl,, StatusText, Repositioned! Continuing...
                }
            }
        }
        
        if (!isRunning)
            return
    }
    
    ; === SELLING PHASE ===
    
    ; TYPE FOR ORE MODE - Check ores BEFORE opening sell menu (always active)
    GuiControl,, StatusText, Type for Ore: Checking for unfavorited ores...
    
    ; Run Type for Ore favoriting
    TypeForOreFavoriting()
    
    if (!isRunning)
        return
    
    ; Now open sell menu
    GuiControl,, StatusText, Opening inventory...
    Send, t
    Sleep, 3000
    
    if (!isRunning)
        return
    
    GuiControl,, StatusText, Clicking Stash...
    Click, %stashX%, %stashY%
    Sleep, 2000
    
    if (!isRunning)
        return
    
    GuiControl,, StatusText, Clicking Sel Items...
    Click, %selItemsX%, %selItemsY%
    Sleep, 3000
    
    if (!isRunning)
        return
    
    GuiControl,, StatusText, Clicking Select All & taking screenshot...
    Click, %selectAllX%, %selectAllY%
    Sleep, 2000
    
    ; Take screenshot and send to Discord
    SendDiscordWebhookWithScreenshot()
    
    Sleep, 1000
    
    if (!isRunning)
        return
    
    GuiControl,, StatusText, Clicking Accept...
    Click, %acceptX%, %acceptY%
    Sleep, 3000
    
    if (!isRunning)
        return
    
    GuiControl,, StatusText, Clicking Yes...
    Click, %yesX%, %yesY%
    Sleep, 3000
    
    if (!isRunning)
        return
    
    GuiControl,, StatusText, Closing inventory...
    Click, %sellMenuX%, %sellMenuY%
    Sleep, 6000
    
    if (!isRunning)
        return
    
    GuiControl,, StatusText, Equipping pickaxe...
    Send, 1
    Sleep, 1000
    
    cycleCount++
    GuiControl,, StatusText, Cycle %cycleCount% complete. Resting...
    
    ; Rest for set duration
    Sleep, restSeconds * 1000
    
    GuiControl,, StatusText, Ready for next cycle.
    return

; Periodic notification check during mining (double-check with attack)
CheckNotificationPeriodic:
    global notificationCheckEnabled
    global notificationImagePath
    global imageTolerance
    global attackCoordX
    global attackCoordY
    global walkForwardSeconds
    global isRunning
    global autoFightEnabled
    
    if (!notificationCheckEnabled or !isRunning)
        return
    
    ; Check if image file exists
    if (!FileExist(notificationImagePath)) {
        return
    }
    
    ; First check
    GetSearchCoords(sx1, sy1, sx2, sy2)
    ImageSearch, foundX, foundY, sx1, sy1, sx2, sy2, *%imageTolerance% %notificationImagePath%
    
    if (ErrorLevel = 0) {
        ; Notification found - all good!
        GuiControl,, StatusText, Rock detected during check
        return
    }
    
    ; First check failed - might be rock spawning or pushed back
    GuiControl,, StatusText, No rock detected - double checking...
    
    ; Switch to sword and attack for 5 seconds, then check again
    ; Only switch to sword if not already in auto-fight attack mode
    if (!autoFightEnabled) {
        Send, 2
        Sleep, 500
    }
    
    ; Attack for 5 seconds
    endTime := A_TickCount + 5000
    while (A_TickCount < endTime and isRunning) {
        Click, %attackCoordX%, %attackCoordY%
        Sleep, 50
    }
    
    if (!isRunning)
        return
    
    ; Second check - use stricter tolerance to avoid false positives
    stricterTolerance := Floor(imageTolerance * 0.7)
    GetSearchCoords(sx1, sy1, sx2, sy2)
    ImageSearch, foundX, foundY, sx1, sy1, sx2, sy2, *%stricterTolerance% %notificationImagePath%
    
    if (ErrorLevel = 0) {
        ; Notification found after waiting - rocks were spawning
        GuiControl,, StatusText, Rock found after wait - continuing
        return
    }
    
    ; Still not found - definitely pushed back
    GuiControl,, StatusText, CONFIRMED PUSHBACK! Walking forward...
    SendDiscordWebhook("Player pushed back - walking forward to reposition")
    
    ; Walk forward to reposition
    walkDuration := Floor(walkForwardSeconds * 1000)
    Send, {w down}
    Sleep, walkDuration
    Send, {w up}
    Sleep, 500
    
    GuiControl,, StatusText, Repositioned!
    return

; Legacy check function (kept for end-of-mining check if needed)
CheckNotification:
    global notificationCheckEnabled
    global notificationImagePath
    global detectionTimeoutSeconds
    global walkForwardSeconds
    global isRunning
    
    if (!notificationCheckEnabled or !isRunning)
        return
    
    ; Check if image file exists
    if (!FileExist(notificationImagePath)) {
        return
    }
    
    GuiControl,, StatusText, Checking for notification...
    
    ; Try to find the notification image on screen
    startTime := A_TickCount
    timeout := detectionTimeoutSeconds * 1000
    found := false
    
    while ((A_TickCount - startTime) < timeout and isRunning) {
        GetSearchCoords(sx1, sy1, sx2, sy2)
        ImageSearch, foundX, foundY, sx1, sy1, sx2, sy2, *50 %notificationImagePath%
        
        if (ErrorLevel = 0) {
            ; Notification found!
            GuiControl,, StatusText, Notification detected - mining OK
            found := true
            break
        }
        
        Sleep, 500
    }
    
    if (!found and isRunning) {
        ; Notification not found - player was pushed back
        GuiControl,, StatusText, Pushed back detected! Repositioning...
        SendDiscordWebhook("Player pushed back - walking forward to reposition")
        
        ; Walk forward to reposition
        walkDuration := Floor(walkForwardSeconds * 1000)
        Send, {w down}
        Sleep, walkDuration
        Send, {w up}
        Sleep, 500
        
        GuiControl,, StatusText, Repositioned!
    }
    return

; Helper function to get search coordinates
GetSearchCoords(ByRef x1, ByRef y1, ByRef x2, ByRef y2) {
    global searchRegionX1, searchRegionY1, searchRegionX2, searchRegionY2
    
    ; Use custom region if set, otherwise full screen
    if (searchRegionX1 != 0 and searchRegionX2 != 0) {
        x1 := searchRegionX1
        y1 := searchRegionY1
        x2 := searchRegionX2
        y2 := searchRegionY2
    } else {
        x1 := 0
        y1 := 0
        x2 := A_ScreenWidth
        y2 := A_ScreenHeight
    }
}

; Helper function to get ore detection coordinates
GetOreSearchCoords(ByRef x1, ByRef y1, ByRef x2, ByRef y2) {
    global oreRegionX1, oreRegionY1, oreRegionX2, oreRegionY2
    
    ; Use custom ore region if set, otherwise use 1280x720 default
    if (oreRegionX1 != 0 or oreRegionY1 != 0 or oreRegionX2 != 0 or oreRegionY2 != 0) {
        x1 := oreRegionX1
        y1 := oreRegionY1
        x2 := oreRegionX2
        y2 := oreRegionY2
    } else {
        x1 := 0
        y1 := 0
        x2 := 1280
        y2 := 720
    }
}

; Discord webhook
SendDiscordWebhook(message) {
    global webhookURL
    
    if (webhookURL = "" or webhookURL = A_Space)
        return
    
    try {
        whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
        whr.Open("POST", webhookURL, false)
        whr.SetRequestHeader("Content-Type", "application/json")
        json := "{""content"": """ . message . """}"
        whr.Send(json)
    }
}

; Type for Ore Mode - Search and favorite ores by typing their names
TypeForOreFavoriting() {
    global oreIceiteEnabled, oreEtherealiteEnabled, oreSuryafalEnabled
    global oreHeaveniteEnabled, oreGargantuanEnabled, oreVoidstarEnabled
    global oreIceiteFavorited, oreEtherealiteFavorited, oreSuryafalFavorited
    global oreHeavenit​eFavorited, oreGargantuanFavorited, oreVoidstarFavorited
    global oreTolerance, isRunning
    
    ; List of ores to check
    oresToCheck := []
    
    if (oreIceiteEnabled and !oreIceiteFavorited)
        oresToCheck.Push({name: "Iceite", image: "Images\Iceite_1.png", favVar: "oreIceiteFavorited", checkbox: "OreIceiteCheckbox"})
    if (oreEtherealiteEnabled and !oreEtherealiteFavorited)
        oresToCheck.Push({name: "Ether", image: "Images\Etherealite_1.png", favVar: "oreEtherealiteFavorited", checkbox: "OreEtherealiteCheckbox"})
    if (oreSuryafalEnabled and !oreSuryafalFavorited)
        oresToCheck.Push({name: "Sury", image: "Images\Suryafal_1.png", favVar: "oreSuryafalFavorited", checkbox: "OreSuryafalCheckbox"})
    if (oreHeaveniteEnabled and !oreHeavenit​eFavorited)
        oresToCheck.Push({name: "Heav", image: ["Images\Heavenite_1.png","Images\Heavenite_2.png"], favVar: "oreHeavenit​eFavorited", checkbox: "OreHeaveniteCheckbox"})
    if (oreGargantuanEnabled and !oreGargantuanFavorited)
        oresToCheck.Push({name: "Gargan", image: ["Images\Gargantuan_1.png", "Images\Gargantuan_2.png", "Images\Gargantuan_3.png", "Images\Gargantuan_4.png", "Images\Gargantuan_5.png", "Images\Gargantuan_6.png", "Images\Gargantuan_7.png"], favVar: "oreGargantuanFavorited", checkbox: "OreGargantuanCheckbox"})
    if (oreVoidstarEnabled and !oreVoidstarFavorited)
        oresToCheck.Push({name: "Void", image: "Images\Voidstar_1.png", favVar: "oreVoidstarFavorited", checkbox: "OreVoidstarCheckbox"})
    
    if (oresToCheck.Length() = 0) {
        GuiControl,, StatusText, All enabled ores already favorited!
        Sleep, 1000
        return
    }
    
    ; Show which ores will be checked
    oreListDebug := ""
    for index, ore in oresToCheck {
        oreName := ore.name
        oreListDebug .= oreName
        if (index < oresToCheck.Length())
            oreListDebug .= ", "
    }
    GuiControl,, StatusText, Will check: %oreListDebug%
    Sleep, 2000
    
    ; Process each ore
    for index, ore in oresToCheck {
        if (!isRunning)
            return
        
        ; Extract ore properties to variables
        oreName := ore.name
        oreImage := ore.image
        oreFavVar := ore.favVar
        oreCheckbox := ore.checkbox
        
        GuiControl,, StatusText, Checking %oreName%...
        
        ; Open inventory
        Send, t
        Sleep, 1000
        
        if (!isRunning)
            return
        
        ; Click search bar
        Click, 363, 244
        Sleep, 500
        
        ; Type ore name with 0.5s delay between letters
        Loop, Parse, oreName
        {
            SendRaw, %A_LoopField%
            Sleep, 500
        }
        Sleep, 500
        
        if (!isRunning)
            return
        
        ; Check if ore image is visible (using _1 variant)
        ; For Gargantuan, check multiple images
        foundOre := false
        if (IsObject(oreImage)) {
            ; Multiple images (array) - try each one
            for imgIndex, imgPath in oreImage {
                ImageSearch, foundX, foundY, 0, 0, 1280, 720, *%oreTolerance% %imgPath%
                if (ErrorLevel = 0) {
                    foundOre := true
                    break
                }
            }
        } else {
            ; Single image (string)
            ImageSearch, foundX, foundY, 0, 0, 1280, 720, *%oreTolerance% %oreImage%
            if (ErrorLevel = 0)
                foundOre := true
        }
        
        if (foundOre) {
            ; Ore found and not favorited!
            GuiControl,, StatusText, %oreName% found! Favoriting...
            SendDiscordWebhook(oreName . " detected - favoriting now")
            
            Sleep, 500
            
            ; Click first result
            Click, 291, 322
            Sleep, 500
            
            ; Click favorite button
            Click, 1011, 300
            Sleep, 500
            
            ; Mark as favorited in memory and disable checkbox
            if (oreFavVar = "oreIceiteFavorited") {
                oreIceiteFavorited := true
                oreIceiteEnabled := false
                GuiControl,, OreIceiteCheckbox, 0
            } else if (oreFavVar = "oreEtherealiteFavorited") {
                oreEtherealiteFavorited := true
                oreEtherealiteEnabled := false
                GuiControl,, OreEtherealiteCheckbox, 0
            } else if (oreFavVar = "oreSuryafalFavorited") {
                oreSuryafalFavorited := true
                oreSuryafalEnabled := false
                GuiControl,, OreSuryafalCheckbox, 0
            } else if (oreFavVar = "oreHeavenit​eFavorited") {
                oreHeavenit​eFavorited := true
                oreHeaveniteEnabled := false
                GuiControl,, OreHeaveniteCheckbox, 0
            } else if (oreFavVar = "oreGargantuanFavorited") {
                oreGargantuanFavorited := true
                oreGargantuanEnabled := false
                GuiControl,, OreGargantuanCheckbox, 0
            } else if (oreFavVar = "oreVoidstarFavorited") {
                oreVoidstarFavorited := true
                oreVoidstarEnabled := false
                GuiControl,, OreVoidstarCheckbox, 0
            }
            
            ; Save to settings.ini
            IniWrite, 1, settings.ini, TypeForOre, % SubStr(oreFavVar, 4) ; Remove "ore" prefix
            
            GuiControl,, StatusText, %oreName% favorited successfully!
            SendDiscordWebhook(oreName . " favorited successfully")
            Sleep, 500
        } else {
            GuiControl,, StatusText, %oreName% not found or already favorited
            Sleep, 500
        }
        
        ; Clear search bar
        Click, 363, 244
        Sleep, 500
        Send, ^a
        Sleep, 500
        Send, {Backspace}
        Sleep, 500
        
        ; Close inventory with X button
        Click, 951, 196
        Sleep, 1000
    }
    
    GuiControl,, StatusText, Ore checking complete!
    Sleep, 1000
}

DrinkPotions() {
    global potionKeybind
    global potionAmount
    global potionCoordX
    global potionCoordY
    global potionEnabled
    global potionEndTime
    global isRunning
    
    if (!potionEnabled or potionCoordX = 0)
        return
    
    GuiControl,, StatusText, Drinking potions...
    
    ; Drink potions
    Loop, %potionAmount% {
        if (!isRunning)
            return
        
        GuiControl,, StatusText, Drinking potion %A_Index% of %potionAmount%...
        
        ; Press keybind to open potion menu
        Send, %potionKeybind%
        Sleep, 1000
        
        ; Click potion
        Click, %potionCoordX%, %potionCoordY%
        Sleep, 3500
    }
    
    ; Set potion end time (5 minutes per potion)
    potionEndTime := A_TickCount + (potionAmount * 300000)
    
    GuiControl,, StatusText, Potions consumed! Timer started.
    Sleep, 1000
}

SendDiscordWebhookWithScreenshot() {
    global webhookURL
    global cycleCount
    global rockCount
    global startTime
    global potionEnabled
    global potionEndTime
    
    if (webhookURL = "" or webhookURL = A_Space)
        return
    
    ; Calculate runtime
    elapsedTime := Round((A_TickCount - startTime) / 60000, 1)
    
    ; Get current timestamp in ISO 8601 format with proper timezone offset
    currentTime := A_Now
    EnvAdd, currentTime, 0, Seconds
    FormatTime, timeStamp, %currentTime%, yyyy-MM-ddTHH:mm:ss
    
    ; Calculate timezone offset
    EnvSub, currentTime, %A_NowUTC%, Seconds
    tzHours := Floor(currentTime / 3600)
    tzMins := Floor(Mod(currentTime, 3600) / 60)
    tzSign := tzHours >= 0 ? "+" : "-"
    tzHours := Abs(tzHours)
    timeStamp .= tzSign . Format("{:02d}:{:02d}", tzHours, tzMins)
    
    ; Use built-in Windows tools (PowerShell + curl) - NO external files needed!
    tempFile := A_Temp . "\inventory_" . A_TickCount . ".png"
    
    ; PowerShell script to capture screenshot (one line)
    psScript := "Add-Type -AssemblyName System.Windows.Forms,System.Drawing; $screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds; $bmp = New-Object System.Drawing.Bitmap($screen.Width, $screen.Height); $graphics = [System.Drawing.Graphics]::FromImage($bmp); $graphics.CopyFromScreen($screen.Location, [System.Drawing.Point]::Empty, $screen.Size); $bmp.Save('" . tempFile . "', [System.Drawing.Imaging.ImageFormat]::Png); $graphics.Dispose(); $bmp.Dispose();"
    
    ; Capture screenshot
    RunWait, powershell.exe -WindowStyle Hidden -Command "%psScript%", , Hide
    
    if !FileExist(tempFile)
        return
    
    ; Build fields array
    fieldsJson := "[{""name"":""Cycles"",""value"":""" . cycleCount . """,""inline"":true},{""name"":""Rocks Mined"",""value"":""" . rockCount . """,""inline"":true},{""name"":""Runtime"",""value"":""" . elapsedTime . " min"",""inline"":true}]"
    
    ; Create embed with fields, footer, and timestamp
    jsonFile := A_Temp . "\webhook_payload.json"
    jsonContent := "{""embeds"":[{""title"":""Inventory"",""description"":""Status: Ready to sell"",""color"":5814783,""fields"":" . fieldsJson . ",""image"":{""url"":""attachment://screenshot.png""},""footer"":{""text"":""TheForge_Auto_Mine_Sell edited v4.7 - moffu""},""timestamp"":""" . timeStamp . """}]}"

    FileDelete, %jsonFile%
    FileAppend, %jsonContent%, %jsonFile%
    
    ; Send to Discord using curl with proper form data
    RunWait, curl.exe -X POST "%webhookURL%" -F "payload_json=<\"%jsonFile%\"" -F "file=@\"%tempFile%\";filename=screenshot.png", , Hide
    
    ; Cleanup
    Sleep, 500
    FileDelete, %tempFile%
    FileDelete, %jsonFile%
}

; Color verification function - checks if expected color exists near found position
VerifyOreColor(foundX, foundY, expectedColor, tolerance := 30, searchRadius := 10) {
    ; Search in a small area around the found position
    startX := foundX - searchRadius
    startY := foundY - searchRadius
    endX := foundX + searchRadius
    endY := foundY + searchRadius
    
    ; Use PixelSearch to find the expected color
    PixelSearch, colorX, colorY, startX, startY, endX, endY, expectedColor, tolerance, Fast RGB
    
    if (ErrorLevel = 0) {
        return true  ; Color verified!
    }
    return false  ; Color not found
}

; F1 - Start
F1::
StartScript:
    if (mineCoordX = 0 or selItemsX = 0 or selectAllX = 0 or acceptX = 0 or yesX = 0 or sellMenuX = 0) {
        MsgBox, Please set all coordinates first!
        return
    }
    
    ; Check if auto fight is enabled but attack coord not set
    Gui, Submit, NoHide
    GuiControlGet, autoFightEnabled,, AutoFightCheckbox
    if (autoFightEnabled and attackCoordX = 0) {
        MsgBox, Auto Fight is enabled but attack coordinate is not set!
        return
    }
    
    ; Show startup popup if enabled
    GuiControlGet, showStartupPopup,, ShowStartupPopupCheckbox
    if (showStartupPopup) {
        MsgBox, 48, Important Reminder, IF YOU ALREADY HAVE RARE ORES LIKE GARGANTUAN`, SWITCH IT OFF IN ORE PAGE.`n`nYou can disable this popup in the Ore Detection page.
    }
    
    if (!isRunning) {
        isRunning := true
        GuiControl,, StartButton, Script RUNNING - Press F2 to STOP
        Gui, Font, s13 Bold cGreen
        GuiControl, Font, StartButton
        SetTimer, MainLoop, 100
        SetTimer, UpdateStats, 1000
        
        cycleCount := 0
        rockCount := 0
        lastRockTime := A_TickCount
        lastRockDetectionTime := 0
        startTime := A_TickCount
        potionEndTime := 0
        SendDiscordWebhook("Macro started!")
    }
    return

; F2 - Stop
F2::
    if (isRunning) {
        isRunning := false
        GuiControl,, StartButton, Press F1 to START
        Gui, Font, s13 Bold cWhite
        GuiControl, Font, StartButton
        SetTimer, MainLoop, Off
        SetTimer, UpdateStats, Off
        GuiControl,, StatusText, Stopped
        
        elapsedTime := Round((A_TickCount - startTime) / 60000, 1)
        SendDiscordWebhook("Macro stopped! " . cycleCount . " cycles in " . elapsedTime . " min")
    }
    return

; F3 - Close
F3::
    ExitApp

