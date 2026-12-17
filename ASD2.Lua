--!strict
-- Informant.Wtf Style Ultimate Hub (KR/EN Live Switch + Draggable + RightShift + Enhanced Aimbot/ESP + TriggerBot + 10 Legend Features + 30 Extra Features)
-- Place inside: StarterPlayer -> StarterPlayerScripts (or executor environment)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local SoundService = game:GetService("SoundService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = Workspace.CurrentCamera

Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	if Workspace.CurrentCamera then
		Camera = Workspace.CurrentCamera
	end
end)

-------------------------------------------------------------------------
-- 1. LANGUAGE DICTIONARY (한국어 <-> English)
-------------------------------------------------------------------------
local TEXT: {[string]: {[string]: string}} = {
	["한국어"] = {
		AppTitle = "Informant.Wtf",
		TabCombat = "전투/ESP",
		TabMove = "이동/월드",
		TabVisuals = "시각/레전드",
		TabSettings = "설정",

		SecCombat = "고급 에임봇 & 트리거봇",
		SecEsp = "고급 ESP & 오프스크린",
		SecMove = "이동 & 물리",
		SecWorld = "월드 & 조명",
		SecHud = "HUD & 카메라",
		SecLegend = "레전드 10대 기능",

		SecMain = "Main",
		SecKeybinds = "Keybinds",
		SecWatermark = "Watermark",
		SecTheme = "Theme",
		SecConfig = "Config",
		SecCredits = "Credits",

		OpenClose = "Open / Close",
		DisableMoveOpen = "Disable Movement If Open",
		CopyJobId = "Copy Server JobId",
		CopyJoinScript = "Copy Join Script",
		RejoinServer = "Rejoin Server",
		RejoinGame = "Rejoin Game",
		HopNow = "Hop Server (Admin Guard)",
		Unload = "Unload",

		KeybindInd = "Keybind Indicator",
		PosX = "Position X",
		PosY = "Position Y",
		WatermarkOn = "Enabled",
		WatermarkPos = "Position",
		CustomX = "Custom X",
		CustomY = "Custom Y",
		ThemePreset = "Presets",
		ConfigName = "Config Name",
		ConfigSelect = "Config",
		BtnLoad = "Load",
		BtnSave = "Save",
		BtnCreate = "Create",
		BtnDelete = "Delete",

		-- Combat & Aim
		TeamCheck = "아군 제외 (Team Check)",
		Aimbot = "우클릭 에임봇",
		SilentAim = "사일런트 에임 (FOV)",
		TriggerBot = "트리거봇 (상시 머리 사격)",
		TriggerDelay = "트리거 사격 간격",
		AimPart = "조준 부위 (Aim Part)",
		StickyLock = "타겟 고정 유지 (Sticky)",
		Prediction = "이동 속도 예측",
		SilentWallCheck = "벽 가림 체크",
		HitboxExpand = "머리 히트박스 확장",
		HitboxSize = "히트박스 크기",
		AutoFire = "조준 시 자동 발사",
		ShowSilentLine = "타겟 라인 & 레이저",
		ShowFOV = "FOV 원 표시",
		FOVRadius = "FOV 반지름",
		AimSmooth = "에임 부드러움",

		-- Extra Combat / ESP (1~8)
		KillFeedOn = "킬로그 오버레이 표시",
		MaxTargetDist = "최대 타겟 거리",
		ESPSkeletonLine = "ESP 스켈레톤 연결선",
		ESPTracerOn = "ESP 궤적 트레이서",
		HeadPriorityOn = "헤드샷 우선 락온",
		RespawnAlertOn = "리스폰 알림 표시",
		RecoilCompOn = "반동 상쇄 보조",
		AutoWeaponSwitchOn = "자동 무기 슬롯 전환",

		-- ESP
		TargetNPC = "NPC / 더미 포함",
		ESPEnabled = "ESP 켜기",
		ESPBox = "ESP 2D 박스",
		ESPCorner = "코너 박스 스타일",
		ESPName = "ESP 이름/거리/체력",
		ESPHealth = "ESP 체력바",
		ESPSkeleton = "ESP 중심점/헤드",
		ESPSnapline = "ESP 스냅라인",
		ESPOffscreen = "화면 밖 적 화살표",

		-- Movement
		Fly = "플라이 [F]",
		FlySpeed = "플라이 속도",
		NoClip = "벽 뚫기 [N]",
		InfJump = "무한 점프 [Space]",
		ClickTP = "클릭 순간이동 [Ctrl+Click]",
		DashBoost = "대시 부스트 [Q]",
		DashPower = "대시 힘",
		SpeedHack = "이동 속도 핵",
		WalkSpeed = "이동 속도",
		JumpHack = "점프력 핵",
		JumpPower = "점프 파워",
		SpiderClimb = "벽 오르기",
		AirWalk = "공중 발판",
		AutoBhop = "자동 연속점프",
		AntiVoid = "낙하 자동 구조",
		OrbitTarget = "타겟 공전",
		OrbitRadius = "공전 반지름",
		Spinbot = "스핀봇",
		SpinSpeed = "회전 속도",

		-- Extra Move / World (9~18)
		SaveWaypointBtn = "웨이포인트 저장",
		TpWaypointBtn = "웨이포인트 이동",
		TimeRewindBtn = "타임 리와인드",
		MapTransparency = "맵 지형 투명도",
		CustomGravityVal = "커스텀 중력 값",
		JumpBoostPadOn = "점프 패드 부스트",
		SpeedRampOn = "이동 가속 램프",
		FloatModeOn = "무중력 부유 모드",
		FallBrakeOn = "낙하 속도 감쇄",
		LootMagnetOn = "오브젝트 자석 당기기",
		DayNightCycleOn = "낮/밤 자동 순환",

		-- World
		MagnetPull = "NPC 끌어오기",
		FreeCam = "프리캠 [V]",
		LowGravity = "저중력 모드",
		RainbowTrail = "무지개 트레일",
		GhostClones = "홀로그램 분신 소환",
		CharScale = "캐릭터 크기",
		ClickExplode = "클릭 폭발 [Alt+Click]",
		XRayWalls = "X-Ray 벽 투시",
		FullBright = "풀브라이트",
		NoFog = "안개 제거",
		TimeHour = "시간 설정",
		CineSpin = "360° 카메라 회전",

		-- Visuals & Legend 10
		Crosshair = "커스텀 크로스헤어",
		FpsHud = "FPS & 핑 표시",
		CamFOV = "카메라 FOV",
		CamZoom = "줌 홀드 [C]",
		RainbowRGB = "레인보우 RGB",
		Earthquake = "화면 흔들림",
		ShakePower = "흔들림 강도",
		Chams = "채색 (Chams)",
		MotionBlur = "모션 블러",
		BlurPower = "블러 강도",
		ResMode = "화면 비율",
		ResScale = "화면 스케일",
		Scanlines = "스캔라인",

		-- Extra Visuals / Legend / Settings (19~30)
		RadarZoom = "레이더 줌 배율",
		TargetStatsExOn = "타겟 상세 스탯 표시",
		HitMarkerSoundOn = "히트마커 사운드",
		CrosshairScale = "크로스헤어 크기",
		FpsGraphHudOn = "FPS 추이 표시",
		ShakeFreq = "흔들림 빈도",
		ChamsAlpha = "채색 투명도",
		ScanlineDensity = "스캔라인 밀도",
		KeybindExpandOn = "키바인드 확장 표시",
		SaveSafezoneBtn = "현재 위치 세이프존 저장",
		AutoConfigBackupBtn = "설정 스냅샷 백업",
		FullStateResetBtn = "전체 상태 기본값 복구",

		-- Legend 10 Features
		RadarOn = "1. 레이더 미니맵 표시",
		TargetCardOn = "2. 타겟 인포 카드 표시",
		HitMarkerOn = "3. 타겟 락온 히트마커",
		FreeCamTpBtn = "4. 프리캠 위치로 순간이동",
		ZoomPulseBtn = "5. 시네마틱 줌 펄스",
		PresetLegitBtn = "6-1. 프리셋: Legit",
		PresetRageBtn = "6-2. 프리셋: Rage",
		SpoofHudOn = "7. 커스텀 스푸프 태그 표시",
		SafeResetBtn = "8. 세이프존 복귀 / 리셋",
		ObjScannerOn = "9. 오브젝트 스캐너 강조",
		ScanKeyword = "스캐너 키워드",
		PanicKillBtn = "10. 패닉 킬스위치 [End]",

		-- Settings
		AutoHop = "관리자 감지 시 서버 이동",
		AdminKeywords = "관리자 키워드",
		AlertSound = "경고음 재생",
		Language = "언어 / Language",

		MsgLang = "언어가 한국어로 변경되었습니다.",
		MsgAdmin = "관리자 감지! 서버 이동을 시도합니다...",
		MsgStudioHop = "스튜디오 Play에서는 서버 이동이 제한될 수 있습니다.",
		MsgCopied = "클립보드에 복사되었습니다.",
		MsgNoClipBoard = "실행기 setclipboard를 사용할 수 없습니다.",
		MsgPanic = "패닉 키 발동! 모든 활성 기능이 초기화되었습니다.",
		MsgPreset = "프리셋이 적용되었습니다.",
		MsgFreeCamTp = "프리캠 위치로 순간이동 완료.",
	},
	["English"] = {
		AppTitle = "Informant.Wtf",
		TabCombat = "Combat/ESP",
		TabMove = "Move/World",
		TabVisuals = "Visuals/Legend",
		TabSettings = "Settings",

		SecCombat = "Advanced Aimbot & TriggerBot",
		SecEsp = "Advanced ESP & Offscreen",
		SecMove = "Movement & Physics",
		SecWorld = "World & Lighting",
		SecHud = "HUD & Camera",
		SecLegend = "10 Legend Features",

		SecMain = "Main",
		SecKeybinds = "Keybinds",
		SecWatermark = "Watermark",
		SecTheme = "Theme",
		SecConfig = "Config",
		SecCredits = "Credits",

		OpenClose = "Open / Close",
		DisableMoveOpen = "Disable Movement If Open",
		CopyJobId = "Copy Server JobId",
		CopyJoinScript = "Copy Join Script",
		RejoinServer = "Rejoin Server",
		RejoinGame = "Rejoin Game",
		HopNow = "Hop Server (Admin Guard)",
		Unload = "Unload",

		KeybindInd = "Keybind Indicator",
		PosX = "Position X",
		PosY = "Position Y",
		WatermarkOn = "Enabled",
		WatermarkPos = "Position",
		CustomX = "Custom X",
		CustomY = "Custom Y",
		ThemePreset = "Presets",
		ConfigName = "Config Name",
		ConfigSelect = "Config",
		BtnLoad = "Load",
		BtnSave = "Save",
		BtnCreate = "Create",
		BtnDelete = "Delete",

		TeamCheck = "Team Check (Hide Teammates)",
		Aimbot = "RMB Hold Aimbot",
		SilentAim = "Silent Aim (FOV)",
		TriggerBot = "TriggerBot (Auto Head Fire)",
		TriggerDelay = "Trigger Fire Delay",
		AimPart = "Target Bone (Aim Part)",
		StickyLock = "Sticky Target Lock",
		Prediction = "Velocity Prediction",
		SilentWallCheck = "Wall Check",
		HitboxExpand = "Head Hitbox Expander",
		HitboxSize = "Hitbox Size",
		AutoFire = "Auto Fire on Lock",
		ShowSilentLine = "Show Target Line & Laser",
		ShowFOV = "Show FOV Circle",
		FOVRadius = "FOV Radius",
		AimSmooth = "Aim Smoothness",

		KillFeedOn = "KillFeed Overlay",
		MaxTargetDist = "Max Target Distance",
		ESPSkeletonLine = "ESP Skeleton Lines",
		ESPTracerOn = "ESP Trajectory Tracer",
		HeadPriorityOn = "Headshot Priority Lock",
		RespawnAlertOn = "Respawn Alert Notify",
		RecoilCompOn = "Recoil Compensation",
		AutoWeaponSwitchOn = "Auto Weapon Switch",

		TargetNPC = "Target NPC / Dummies",
		ESPEnabled = "ESP Enabled",
		ESPBox = "ESP 2D Box",
		ESPCorner = "Corner Box Style",
		ESPName = "ESP Name / Dist / HP",
		ESPHealth = "ESP Health Bar",
		ESPSkeleton = "ESP Center / Head Dot",
		ESPSnapline = "ESP Snapline",
		ESPOffscreen = "Out-of-FOV Arrows",

		Fly = "Fly [F]",
		FlySpeed = "Fly Speed",
		NoClip = "NoClip [N]",
		InfJump = "Infinite Jump [Space]",
		ClickTP = "Click TP [Ctrl+Click]",
		DashBoost = "Quick Dash [Q]",
		DashPower = "Dash Force",
		SpeedHack = "Speed Hack",
		WalkSpeed = "WalkSpeed",
		JumpHack = "Jump Hack",
		JumpPower = "JumpPower",
		SpiderClimb = "Spider Wall Climb",
		AirWalk = "AirWalk Glass Floor",
		AutoBhop = "Auto BunnyHop",
		AntiVoid = "Anti-Void Auto Rescue",
		OrbitTarget = "Orbit Closest Target",
		OrbitRadius = "Orbit Radius",
		Spinbot = "Spinbot",
		SpinSpeed = "Spin Speed",

		SaveWaypointBtn = "Save Waypoint",
		TpWaypointBtn = "TP to Waypoint",
		TimeRewindBtn = "Time Rewind",
		MapTransparency = "Map Transparency",
		CustomGravityVal = "Custom Gravity",
		JumpBoostPadOn = "Jump Boost Pad",
		SpeedRampOn = "Speed Ramp",
		FloatModeOn = "Float Mode",
		FallBrakeOn = "Fall Brake",
		LootMagnetOn = "Loot / Object Magnet",
		DayNightCycleOn = "Day / Night Cycle",

		MagnetPull = "Blackhole Magnet (NPCs)",
		FreeCam = "FreeCam [V]",
		LowGravity = "Low Gravity",
		RainbowTrail = "Rainbow Neon Trail",
		GhostClones = "Spawn Hologram Clones",
		CharScale = "Character Size Scale",
		ClickExplode = "Click Explosion [Alt+Click]",
		XRayWalls = "X-Ray Transparent Walls",
		FullBright = "FullBright",
		NoFog = "Remove Fog",
		TimeHour = "World Time (Hour)",
		CineSpin = "360° Cinematic Camera",

		Crosshair = "Custom Crosshair",
		FpsHud = "FPS & Ping Overlay",
		CamFOV = "Camera FOV",
		CamZoom = "Hold Zoom [C]",
		RainbowRGB = "Rainbow RGB Mode",
		Earthquake = "Earthquake Camera",
		ShakePower = "Shake Intensity",
		Chams = "Chams Coloring",
		MotionBlur = "Motion Blur",
		BlurPower = "Blur Strength",
		ResMode = "Resolution Mode",
		ResScale = "Resolution Scale",
		Scanlines = "Scanlines",

		RadarZoom = "Radar Zoom",
		TargetStatsExOn = "Extended Target Stats",
		HitMarkerSoundOn = "HitMarker Sound",
		CrosshairScale = "Crosshair Size",
		FpsGraphHudOn = "FPS Trend Overlay",
		ShakeFreq = "Shake Frequency",
		ChamsAlpha = "Chams Transparency",
		ScanlineDensity = "Scanline Density",
		KeybindExpandOn = "Expand Keybind List",
		SaveSafezoneBtn = "Save Current Safezone",
		AutoConfigBackupBtn = "Snapshot Config Backup",
		FullStateResetBtn = "Full State Reset",

		RadarOn = "1. Radar Minimap Overlay",
		TargetCardOn = "2. Target Info Card",
		HitMarkerOn = "3. Lock-On Hit Marker",
		FreeCamTpBtn = "4. TP to FreeCam Pos",
		ZoomPulseBtn = "5. Cinematic Zoom Pulse",
		PresetLegitBtn = "6-1. Preset: Legit",
		PresetRageBtn = "6-2. Preset: Rage",
		SpoofHudOn = "7. Custom Spoof HUD Tag",
		SafeResetBtn = "8. Safezone Return / Reset",
		ObjScannerOn = "9. Object Scanner Highlight",
		ScanKeyword = "Scanner Keyword",
		PanicKillBtn = "10. Panic Killswitch [End]",

		AutoHop = "Auto Hop on Admin",
		AdminKeywords = "Admin Keywords",
		AlertSound = "Admin Alert Sound",
		Language = "Language / 언어",

		MsgLang = "Language switched to English.",
		MsgAdmin = "Admin detected! Hopping server...",
		MsgStudioHop = "Note: Server teleport is limited in Studio Play.",
		MsgCopied = "Copied to clipboard.",
		MsgNoClipBoard = "Executor clipboard function unavailable.",
		MsgPanic = "Panic Killswitch triggered! All active mods reset.",
		MsgPreset = "Preset applied.",
		MsgFreeCamTp = "Teleported to FreeCam position.",
	},
}

local currentLang = "한국어"
local function tr(key: string): string
	local map = TEXT[currentLang] or TEXT["English"]
	return map[key] or TEXT["English"][key] or key
end

-------------------------------------------------------------------------
-- 2. PALETTE & FONT (HANGUL-SAFE MONOSPACE)
-------------------------------------------------------------------------
local FONT = Enum.Font.RobotoMono
local RED_LINE = Color3.fromRGB(205, 24, 34)
local BG_OUTER = Color3.fromRGB(22, 22, 24)
local BG_INNER = Color3.fromRGB(16, 16, 18)
local BG_CTRL = Color3.fromRGB(28, 28, 32)
local LINE_DIM = Color3.fromRGB(58, 58, 64)
local TXT_WHITE = Color3.fromRGB(228, 228, 232)
local TXT_GRAY = Color3.fromRGB(156, 156, 164)
local SILENT_COL = Color3.fromRGB(80, 235, 165)

type ToggleCtrl = {Get: () -> boolean, Set: (boolean) -> (), SetText: (string) -> ()}
type SliderCtrl = {Get: () -> number, Set: (number) -> (), SetText: (string) -> ()}
type DropdownCtrl = {Get: () -> string, Set: (string) -> (), SetOptions: ({string}) -> (), SetText: (string) -> ()}
type InputCtrl = {Get: () -> string, Set: (string) -> (), SetText: (string) -> ()}

local Toggles: {[string]: ToggleCtrl} = {}
local Sliders: {[string]: SliderCtrl} = {}
local Dropdowns: {[string]: DropdownCtrl} = {}
local Inputs: {[string]: InputCtrl} = {}
local Buttons: {[string]: {SetText: (string) -> ()}} = {}
local refreshTexts: () -> () = function() end
local applyThemeColors: () -> () = function() end

local defaultGravity = Workspace.Gravity
local origAmbient = Lighting.Ambient
local origBrightness = Lighting.Brightness
local origFogEnd = Lighting.FogEnd

local blurFx: BlurEffect = (Lighting:FindFirstChild("HubMotionBlur") :: BlurEffect?) or Instance.new("BlurEffect")
blurFx.Name = "HubMotionBlur"
blurFx.Size = 0
blurFx.Parent = Lighting

local prevCamLook: Vector3? = nil
local curBlurSize = 0
local flyBV: BodyVelocity? = nil
local flyBG: BodyGyro? = nil
local spinAngle = 0
local orbitAngle = 0
local cineAngle = 0
local freeCamPos: Vector3? = nil
local lastSafePos: Vector3? = nil
local spawnSafePos: Vector3? = nil
local hopBusy = false
local windowVisible = true
local scriptActive = true
local rgbHue = 0
local zoomPulseTimer = 0
local stickyTargetId: string? = nil

-- Extra 30 states
local savedWaypoint: Vector3? = nil
local positionHistory: {Vector3} = {}
local historyTimer = 0
local moveRampTime = 0
local lastHitId: string? = nil
local knownTargetIds: {[string]: boolean} = {}
local killFeedLines: {string} = {}
local mapOrigTransparency: {[BasePart]: number} = {}

if LocalPlayer.Character then
	local r = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	if r and r:IsA("BasePart") then
		spawnSafePos = r.Position
	end
end

-------------------------------------------------------------------------
-- 3. OVERLAYS (WATERMARK, KEYBIND, RADAR, TARGET CARD, HITMARKER, ESP)
-------------------------------------------------------------------------
local pGui = LocalPlayer:WaitForChild("PlayerGui")
for _, name in ipairs({"InformantOverlays", "InformantMainGui"}) do
	local old = pGui:FindFirstChild(name)
	if old then old:Destroy() end
end

local OverlayGui = Instance.new("ScreenGui")
OverlayGui.Name = "InformantOverlays"
OverlayGui.ResetOnSpawn = false
OverlayGui.IgnoreGuiInset = true
OverlayGui.DisplayOrder = 500
OverlayGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
OverlayGui.Parent = pGui

local NotifyStack = Instance.new("Frame")
NotifyStack.BackgroundTransparency = 1
NotifyStack.AnchorPoint = Vector2.new(1, 1)
NotifyStack.Position = UDim2.new(1, -14, 1, -14)
NotifyStack.Size = UDim2.fromOffset(300, 170)
NotifyStack.ZIndex = 80
NotifyStack.Parent = OverlayGui

local NotifyLayout = Instance.new("UIListLayout")
NotifyLayout.SortOrder = Enum.SortOrder.LayoutOrder
NotifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotifyLayout.Padding = UDim.new(0, 5)
NotifyLayout.Parent = NotifyStack

local function notify(msg: string, duration: number?)
	if not scriptActive then return end
	local card = Instance.new("Frame")
	card.BackgroundColor3 = BG_INNER
	card.BorderColor3 = RED_LINE
	card.BorderSizePixel = 1
	card.Size = UDim2.new(1, 0, 0, 30)
	card.ZIndex = 81
	card.Parent = NotifyStack

	local lbl = Instance.new("TextLabel")
	lbl.BackgroundTransparency = 1
	lbl.Font = FONT
	lbl.TextSize = 12
	lbl.TextColor3 = TXT_WHITE
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextTruncate = Enum.TextTruncate.AtEnd
	lbl.Position = UDim2.fromOffset(8, 0)
	lbl.Size = UDim2.new(1, -16, 1, 0)
	lbl.Text = msg
	lbl.ZIndex = 82
	lbl.Parent = card

	task.delay(duration or 2.3, function()
		if card and card.Parent then card:Destroy() end
	end)
end

-- Extra 1: KillFeed Box
local KillFeedFrame = Instance.new("Frame")
KillFeedFrame.BackgroundColor3 = BG_OUTER
KillFeedFrame.BorderColor3 = LINE_DIM
KillFeedFrame.BorderSizePixel = 1
KillFeedFrame.Position = UDim2.new(1, -250, 0, 44)
KillFeedFrame.Size = UDim2.fromOffset(236, 78)
KillFeedFrame.Visible = false
KillFeedFrame.ZIndex = 36
KillFeedFrame.Parent = OverlayGui

local killFeedLabel = Instance.new("TextLabel")
killFeedLabel.BackgroundTransparency = 1
killFeedLabel.Font = FONT
killFeedLabel.TextSize = 11
killFeedLabel.TextColor3 = TXT_WHITE
killFeedLabel.TextXAlignment = Enum.TextXAlignment.Left
killFeedLabel.TextYAlignment = Enum.TextYAlignment.Top
killFeedLabel.Position = UDim2.fromOffset(6, 5)
killFeedLabel.Size = UDim2.new(1, -12, 1, -10)
killFeedLabel.Text = ""
killFeedLabel.ZIndex = 37
killFeedLabel.Parent = KillFeedFrame

local function pushKillFeed(entry: string)
	table.insert(killFeedLines, 1, entry)
	while #killFeedLines > 4 do
		table.remove(killFeedLines)
	end
	killFeedLabel.Text = table.concat(killFeedLines, "\n")
end

local WatermarkFrame = Instance.new("Frame")
WatermarkFrame.BackgroundColor3 = BG_OUTER
WatermarkFrame.BorderColor3 = RED_LINE
WatermarkFrame.BorderSizePixel = 1
WatermarkFrame.AutomaticSize = Enum.AutomaticSize.XY
WatermarkFrame.Position = UDim2.new(0.06, 0, 0.011, 0)
WatermarkFrame.Visible = false
WatermarkFrame.ZIndex = 40
WatermarkFrame.Parent = OverlayGui

local wmLabel = Instance.new("TextLabel")
wmLabel.BackgroundTransparency = 1
wmLabel.Font = FONT
wmLabel.TextSize = 12
wmLabel.TextColor3 = TXT_WHITE
wmLabel.AutomaticSize = Enum.AutomaticSize.XY
wmLabel.ZIndex = 41
wmLabel.Parent = WatermarkFrame

local wmPad = Instance.new("UIPadding")
wmPad.PaddingTop = UDim.new(0, 4)
wmPad.PaddingBottom = UDim.new(0, 4)
wmPad.PaddingLeft = UDim.new(0, 8)
wmPad.PaddingRight = UDim.new(0, 8)
wmPad.Parent = WatermarkFrame

local KeybindIndFrame = Instance.new("Frame")
KeybindIndFrame.BackgroundColor3 = BG_OUTER
KeybindIndFrame.BorderColor3 = RED_LINE
KeybindIndFrame.BorderSizePixel = 1
KeybindIndFrame.Size = UDim2.fromOffset(195, 108)
KeybindIndFrame.Position = UDim2.new(0.5, 0, 0, 35)
KeybindIndFrame.Visible = false
KeybindIndFrame.ZIndex = 40
KeybindIndFrame.Parent = OverlayGui

local kbHeader = Instance.new("TextLabel")
kbHeader.BackgroundTransparency = 1
kbHeader.Font = FONT
kbHeader.TextSize = 12
kbHeader.TextColor3 = TXT_WHITE
kbHeader.TextXAlignment = Enum.TextXAlignment.Left
kbHeader.Position = UDim2.fromOffset(8, 4)
kbHeader.Size = UDim2.new(1, -16, 0, 16)
kbHeader.Text = "Keybinds"
kbHeader.ZIndex = 41
kbHeader.Parent = KeybindIndFrame

local kbBody = Instance.new("TextLabel")
kbBody.BackgroundTransparency = 1
kbBody.Font = FONT
kbBody.TextSize = 11
kbBody.TextColor3 = TXT_GRAY
kbBody.TextXAlignment = Enum.TextXAlignment.Left
kbBody.TextYAlignment = Enum.TextYAlignment.Top
kbBody.Position = UDim2.fromOffset(8, 22)
kbBody.Size = UDim2.new(1, -16, 1, -26)
kbBody.Text = ""
kbBody.ZIndex = 41
kbBody.Parent = KeybindIndFrame

-- Legend 1: Radar Minimap Overlay
local RadarFrame = Instance.new("Frame")
RadarFrame.BackgroundColor3 = BG_OUTER
RadarFrame.BorderColor3 = RED_LINE
RadarFrame.BorderSizePixel = 1
RadarFrame.Size = UDim2.fromOffset(150, 150)
RadarFrame.Position = UDim2.new(0, 16, 0, 55)
RadarFrame.Visible = false
RadarFrame.ClipsDescendants = true
RadarFrame.ZIndex = 35
RadarFrame.Parent = OverlayGui

local radarCrossH = Instance.new("Frame")
radarCrossH.BackgroundColor3 = LINE_DIM
radarCrossH.BorderSizePixel = 0
radarCrossH.Size = UDim2.new(1, 0, 0, 1)
radarCrossH.Position = UDim2.fromScale(0, 0.5)
radarCrossH.ZIndex = 36
radarCrossH.Parent = RadarFrame

local radarCrossV = Instance.new("Frame")
radarCrossV.BackgroundColor3 = LINE_DIM
radarCrossV.BorderSizePixel = 0
radarCrossV.Size = UDim2.new(0, 1, 1, 0)
radarCrossV.Position = UDim2.fromScale(0.5, 0)
radarCrossV.ZIndex = 36
radarCrossV.Parent = RadarFrame

local radarSelf = Instance.new("Frame")
radarSelf.AnchorPoint = Vector2.new(0.5, 0.5)
radarSelf.Position = UDim2.fromScale(0.5, 0.5)
radarSelf.Size = UDim2.fromOffset(6, 6)
radarSelf.BackgroundColor3 = TXT_WHITE
radarSelf.BorderSizePixel = 0
radarSelf.ZIndex = 38
radarSelf.Parent = RadarFrame

local radarDots: {[string]: Frame} = {}
local function getRadarDot(id: string): Frame
	if radarDots[id] then return radarDots[id] end
	local d = Instance.new("Frame")
	d.AnchorPoint = Vector2.new(0.5, 0.5)
	d.Size = UDim2.fromOffset(5, 5)
	d.BackgroundColor3 = RED_LINE
	d.BorderSizePixel = 0
	d.ZIndex = 37
	d.Parent = RadarFrame
	radarDots[id] = d
	return d
end

-- Legend 2: Target Info Card
local TargetCard = Instance.new("Frame")
TargetCard.BackgroundColor3 = BG_OUTER
TargetCard.BorderColor3 = RED_LINE
TargetCard.BorderSizePixel = 1
TargetCard.Size = UDim2.fromOffset(230, 68)
TargetCard.Position = UDim2.new(0.5, -115, 1, -115)
TargetCard.Visible = false
TargetCard.ZIndex = 35
TargetCard.Parent = OverlayGui

local tcName = Instance.new("TextLabel")
tcName.BackgroundTransparency = 1
tcName.Font = FONT
tcName.TextSize = 12
tcName.TextColor3 = TXT_WHITE
tcName.TextXAlignment = Enum.TextXAlignment.Left
tcName.Position = UDim2.fromOffset(8, 5)
tcName.Size = UDim2.new(1, -16, 0, 16)
tcName.ZIndex = 36
tcName.Parent = TargetCard

local tcDetail = Instance.new("TextLabel")
tcDetail.BackgroundTransparency = 1
tcDetail.Font = FONT
tcDetail.TextSize = 11
tcDetail.TextColor3 = TXT_GRAY
tcDetail.TextXAlignment = Enum.TextXAlignment.Left
tcDetail.Position = UDim2.fromOffset(8, 23)
tcDetail.Size = UDim2.new(1, -16, 0, 16)
tcDetail.ZIndex = 36
tcDetail.Parent = TargetCard

local tcHpBg = Instance.new("Frame")
tcHpBg.BackgroundColor3 = BG_CTRL
tcHpBg.BorderColor3 = LINE_DIM
tcHpBg.BorderSizePixel = 1
tcHpBg.Position = UDim2.fromOffset(8, 44)
tcHpBg.Size = UDim2.new(1, -16, 0, 12)
tcHpBg.ZIndex = 36
tcHpBg.Parent = TargetCard

local tcHpFill = Instance.new("Frame")
tcHpFill.BackgroundColor3 = SILENT_COL
tcHpFill.BorderSizePixel = 0
tcHpFill.Size = UDim2.fromScale(1, 1)
tcHpFill.ZIndex = 37
tcHpFill.Parent = tcHpBg

-- Legend 3: Lock-On Hit Marker (X cross)
local HitMarkerFrame = Instance.new("Frame")
HitMarkerFrame.AnchorPoint = Vector2.new(0.5, 0.5)
HitMarkerFrame.Position = UDim2.fromScale(0.5, 0.5)
HitMarkerFrame.Size = UDim2.fromOffset(22, 22)
HitMarkerFrame.BackgroundTransparency = 1
HitMarkerFrame.Visible = false
HitMarkerFrame.ZIndex = 22
HitMarkerFrame.Parent = OverlayGui

local hmDiag1 = Instance.new("Frame")
hmDiag1.AnchorPoint = Vector2.new(0.5, 0.5)
hmDiag1.Position = UDim2.fromScale(0.5, 0.5)
hmDiag1.Size = UDim2.fromOffset(18, 2)
hmDiag1.Rotation = 45
hmDiag1.BackgroundColor3 = SILENT_COL
hmDiag1.BorderSizePixel = 0
hmDiag1.ZIndex = 23
hmDiag1.Parent = HitMarkerFrame

local hmDiag2 = Instance.new("Frame")
hmDiag2.AnchorPoint = Vector2.new(0.5, 0.5)
hmDiag2.Position = UDim2.fromScale(0.5, 0.5)
hmDiag2.Size = UDim2.fromOffset(18, 2)
hmDiag2.Rotation = -45
hmDiag2.BackgroundColor3 = SILENT_COL
hmDiag2.BorderSizePixel = 0
hmDiag2.ZIndex = 23
hmDiag2.Parent = HitMarkerFrame

local FpsLabel = Instance.new("TextLabel")
FpsLabel.BackgroundColor3 = BG_OUTER
FpsLabel.BorderColor3 = LINE_DIM
FpsLabel.BorderSizePixel = 1
FpsLabel.Font = FONT
FpsLabel.TextSize = 12
FpsLabel.TextColor3 = SILENT_COL
FpsLabel.AutomaticSize = Enum.AutomaticSize.XY
FpsLabel.Position = UDim2.new(1, -240, 0, 10)
FpsLabel.Visible = false
FpsLabel.ZIndex = 25
FpsLabel.Parent = OverlayGui

local chH = Instance.new("Frame")
chH.AnchorPoint = Vector2.new(0.5, 0.5)
chH.Position = UDim2.fromScale(0.5, 0.5)
chH.Size = UDim2.fromOffset(16, 2)
chH.BackgroundColor3 = RED_LINE
chH.BorderSizePixel = 0
chH.Visible = false
chH.ZIndex = 14
chH.Parent = OverlayGui

local chV = Instance.new("Frame")
chV.AnchorPoint = Vector2.new(0.5, 0.5)
chV.Position = UDim2.fromScale(0.5, 0.5)
chV.Size = UDim2.fromOffset(2, 16)
chV.BackgroundColor3 = RED_LINE
chV.BorderSizePixel = 0
chV.Visible = false
chV.ZIndex = 14
chV.Parent = OverlayGui

local FOVRing = Instance.new("Frame")
FOVRing.AnchorPoint = Vector2.new(0.5, 0.5)
FOVRing.Position = UDim2.fromScale(0.5, 0.5)
FOVRing.Size = UDim2.fromOffset(300, 300)
FOVRing.BackgroundTransparency = 1
FOVRing.ZIndex = 12
FOVRing.Parent = OverlayGui
local fovRound = Instance.new("UICorner")
fovRound.CornerRadius = UDim.new(1, 0)
fovRound.Parent = FOVRing
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = RED_LINE
fovStroke.Thickness = 1.4
fovStroke.Parent = FOVRing

local silentLine = Instance.new("Frame")
silentLine.AnchorPoint = Vector2.new(0.5, 0.5)
silentLine.BackgroundColor3 = SILENT_COL
silentLine.BorderSizePixel = 0
silentLine.Visible = false
silentLine.ZIndex = 13
silentLine.Parent = OverlayGui

local lbT = Instance.new("Frame")
lbT.BackgroundColor3 = Color3.new(0, 0, 0)
lbT.BorderSizePixel = 0
lbT.Visible = false
lbT.ZIndex = 5
lbT.Parent = OverlayGui

local lbB = Instance.new("Frame")
lbB.BackgroundColor3 = Color3.new(0, 0, 0)
lbB.BorderSizePixel = 0
lbB.Visible = false
lbB.ZIndex = 5
lbB.Parent = OverlayGui

local lbL = Instance.new("Frame")
lbL.BackgroundColor3 = Color3.new(0, 0, 0)
lbL.BorderSizePixel = 0
lbL.Visible = false
lbL.ZIndex = 5
lbL.Parent = OverlayGui

local lbR = Instance.new("Frame")
lbR.BackgroundColor3 = Color3.new(0, 0, 0)
lbR.BorderSizePixel = 0
lbR.Visible = false
lbR.ZIndex = 5
lbR.Parent = OverlayGui

local scanOverlay = Instance.new("Frame")
scanOverlay.Size = UDim2.fromScale(1, 1)
scanOverlay.BackgroundColor3 = Color3.new(0, 0, 0)
scanOverlay.BackgroundTransparency = 0.86
scanOverlay.BorderSizePixel = 0
scanOverlay.Visible = false
scanOverlay.ZIndex = 5
scanOverlay.Parent = OverlayGui

local espLayer = Instance.new("Frame")
espLayer.Size = UDim2.fromScale(1, 1)
espLayer.BackgroundTransparency = 1
espLayer.ZIndex = 10
espLayer.Parent = OverlayGui

type EspItem = {
	Box: Frame,
	Stroke: UIStroke,
	Corners: {Frame},
	Tag: TextLabel,
	HpBg: Frame,
	HpBar: Frame,
	Skel: Frame,
	SkelLine: Frame,
	Snap: Frame,
	Arrow: TextLabel,
}
local espMap: {[string]: EspItem} = {}

local function getEsp(id: string): EspItem
	if espMap[id] then return espMap[id] end
	local box = Instance.new("Frame")
	box.BackgroundTransparency = 1
	box.Visible = false
	box.ZIndex = 11
	box.Parent = espLayer
	local st = Instance.new("UIStroke")
	st.Thickness = 1.3
	st.Parent = box

	local corners: {Frame} = {}
	for i = 1, 8 do
		local c = Instance.new("Frame")
		c.BorderSizePixel = 0
		c.Visible = false
		c.ZIndex = 12
		c.Parent = espLayer
		table.insert(corners, c)
	end

	local tg = Instance.new("TextLabel")
	tg.BackgroundTransparency = 1
	tg.Font = FONT
	tg.TextSize = 11
	tg.TextStrokeTransparency = 0.25
	tg.Visible = false
	tg.ZIndex = 12
	tg.Parent = espLayer

	local hbg = Instance.new("Frame")
	hbg.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	hbg.BorderSizePixel = 0
	hbg.Visible = false
	hbg.ZIndex = 11
	hbg.Parent = espLayer

	local hbr = Instance.new("Frame")
	hbr.Size = UDim2.fromScale(1, 1)
	hbr.BorderSizePixel = 0
	hbr.ZIndex = 12
	hbr.Parent = hbg

	local sk = Instance.new("Frame")
	sk.AnchorPoint = Vector2.new(0.5, 0.5)
	sk.Size = UDim2.fromOffset(5, 5)
	sk.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	sk.BorderSizePixel = 0
	sk.Visible = false
	sk.ZIndex = 12
	sk.Parent = espLayer
	local skc = Instance.new("UICorner")
	skc.CornerRadius = UDim.new(1, 0)
	skc.Parent = sk

	-- Extra 3: Skeleton Connector Line
	local skLine = Instance.new("Frame")
	skLine.AnchorPoint = Vector2.new(0.5, 0.5)
	skLine.BorderSizePixel = 0
	skLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	skLine.Visible = false
	skLine.ZIndex = 11
	skLine.Parent = espLayer

	local sn = Instance.new("Frame")
	sn.AnchorPoint = Vector2.new(0.5, 0.5)
	sn.BorderSizePixel = 0
	sn.Visible = false
	sn.ZIndex = 10
	sn.Parent = espLayer

	local arr = Instance.new("TextLabel")
	arr.AnchorPoint = Vector2.new(0.5, 0.5)
	arr.BackgroundTransparency = 1
	arr.Font = FONT
	arr.TextSize = 14
	arr.Text = "▲"
	arr.Visible = false
	arr.ZIndex = 14
	arr.Parent = espLayer

	local rec: EspItem = {
		Box = box,
		Stroke = st,
		Corners = corners,
		Tag = tg,
		HpBg = hbg,
		HpBar = hbr,
		Skel = sk,
		SkelLine = skLine,
		Snap = sn,
		Arrow = arr,
	}
	espMap[id] = rec
	return rec
end

local function hideEsp(it: EspItem)
	it.Box.Visible = false
	for _, c in ipairs(it.Corners) do c.Visible = false end
	it.Tag.Visible = false
	it.HpBg.Visible = false
	it.Skel.Visible = false
	it.SkelLine.Visible = false
	it.Snap.Visible = false
	it.Arrow.Visible = false
end

-------------------------------------------------------------------------
-- 4. GAMEPLAY / WORLD / COMBAT / TRIGGERBOT / LEGEND HELPERS
-------------------------------------------------------------------------
local function getAccent(): Color3
	if Toggles.RainbowRGB and Toggles.RainbowRGB.Get() then
		return Color3.fromHSV(rgbHue, 0.85, 1)
	end
	local preset = Dropdowns.ThemePreset and Dropdowns.ThemePreset.Get() or "Default"
	if preset == "Crimson" then
		return Color3.fromRGB(170, 20, 30)
	elseif preset == "Cobalt" then
		return Color3.fromRGB(45, 110, 235)
	elseif preset == "Emerald" then
		return Color3.fromRGB(35, 180, 110)
	end
	return RED_LINE
end

local function playHitSound()
	if not (Toggles.HitMarkerSoundOn and Toggles.HitMarkerSoundOn.Get()) then return end
	local s = Instance.new("Sound")
	s.SoundId = "rbxasset://sounds/electronicPing.wav"
	s.Volume = 0.35
	s.Parent = SoundService
	s:Play()
	s.Ended:Connect(function() s:Destroy() end)
end

-- Extra 9 & 10: Waypoint & Time Rewind
local function saveCurrentWaypoint()
	local ch = LocalPlayer.Character
	local rt = ch and ch:FindFirstChild("HumanoidRootPart")
	if rt and rt:IsA("BasePart") then
		savedWaypoint = rt.Position
		notify("Waypoint Saved")
	end
end

local function tpSavedWaypoint()
	if not savedWaypoint then return end
	local ch = LocalPlayer.Character
	local rt = ch and ch:FindFirstChild("HumanoidRootPart")
	if rt and rt:IsA("BasePart") then
		rt.AssemblyLinearVelocity = Vector3.zero
		rt.CFrame = CFrame.new(savedWaypoint + Vector3.new(0, 3, 0))
		notify("TP -> Waypoint")
	end
end

local function rewindPosition()
	if #positionHistory == 0 then return end
	local past = positionHistory[1]
	local ch = LocalPlayer.Character
	local rt = ch and ch:FindFirstChild("HumanoidRootPart")
	if rt and rt:IsA("BasePart") and past then
		rt.AssemblyLinearVelocity = Vector3.zero
		rt.CFrame = CFrame.new(past + Vector3.new(0, 2, 0))
		notify("Rewound Position")
	end
end

-- Extra 11: Map Transparency
local function applyMapTransparency(alpha: number)
	if alpha <= 0.01 then
		for part, origT in pairs(mapOrigTransparency) do
			if part and part.Parent then part.Transparency = origT end
		end
		table.clear(mapOrigTransparency)
		return
	end
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Anchored and obj.Size.Magnitude > 10 then
			local anc = obj:FindFirstAncestorOfClass("Model")
			if not anc or not anc:FindFirstChildOfClass("Humanoid") then
				if mapOrigTransparency[obj] == nil then
					mapOrigTransparency[obj] = obj.Transparency
				end
				obj.Transparency = math.clamp(alpha, 0, 0.95)
			end
		end
	end
end

-- Extra 28 & 29 & 30: Safezone Save / Snapshot / Full State Reset
local function saveCurrentSafezone()
	local ch = LocalPlayer.Character
	local rt = ch and ch:FindFirstChild("HumanoidRootPart")
	if rt and rt:IsA("BasePart") then
		spawnSafePos = rt.Position
		lastSafePos = rt.Position
		notify("Safezone Position Saved")
	end
end

local function fullStateReset()
	for _, c in pairs(Toggles) do c.Set(false) end
	stopFly()
	setFreeCam(false)
	setXRayWalls(false)
	applyMapTransparency(0)
	updateAirWalk(false, nil)
	updateObjectScanner(false)
	Workspace.Gravity = defaultGravity
	Lighting.Ambient = origAmbient
	Lighting.Brightness = origBrightness
	Lighting.FogEnd = origFogEnd
	blurFx.Size = 0
	if Toggles.WatermarkOn then Toggles.WatermarkOn.Set(true) end
	notify("Full State Reset")
end

local function copyClipboard(str: string)
	local ok = pcall(function()
		if setclipboard then
			setclipboard(str)
		else
			error("unavailable")
		end
	end)
	notify(ok and tr("MsgCopied") or tr("MsgNoClipBoard"))
end

local function hopServerNow()
	if hopBusy then return end
	hopBusy = true
	notify(tr("MsgAdmin"))
	if Toggles.AlertSound and Toggles.AlertSound.Get() then
		local s = Instance.new("Sound")
		s.SoundId = "rbxasset://sounds/electronicPing.wav"
		s.Parent = SoundService
		s:Play()
		s.Ended:Connect(function() s:Destroy() end)
	end
	task.wait(0.2)
	local ok = pcall(function()
		TeleportService:Teleport(game.PlaceId, LocalPlayer)
	end)
	if not ok then
		notify(tr("MsgStudioHop"))
		hopBusy = false
	end
end

local function checkAdmin(plr: Player)
	if plr == LocalPlayer or not scriptActive then return end
	if not (Toggles.AutoHop and Toggles.AutoHop.Get()) then return end
	local kwText = Inputs.AdminKeywords and Inputs.AdminKeywords.Get() or ""
	local nL = string.lower(plr.Name)
	local dL = string.lower(plr.DisplayName)
	for kw in string.gmatch(string.lower(kwText), "[^,%s]+") do
		if kw ~= "" and (string.find(nL, kw, 1, true) or string.find(dL, kw, 1, true)) then
			hopServerNow()
			break
		end
	end
end

Players.PlayerAdded:Connect(checkAdmin)
for _, p in ipairs(Players:GetPlayers()) do checkAdmin(p) end

local function isTeammate(plr: Player): boolean
	if not (Toggles.TeamCheck and Toggles.TeamCheck.Get()) then return false end
	if plr == LocalPlayer then return true end
	if LocalPlayer.Neutral or plr.Neutral then return false end
	return LocalPlayer.Team ~= nil and plr.Team == LocalPlayer.Team
end

local function stopFly()
	if flyBV then flyBV:Destroy() flyBV = nil end
	if flyBG then flyBG:Destroy() flyBG = nil end
end

local function ensureFly(rt: BasePart)
	if flyBV and flyBV.Parent == rt and flyBG and flyBG.Parent == rt then return end
	stopFly()
	local v = Instance.new("BodyVelocity")
	v.MaxForce = Vector3.new(1e6, 1e6, 1e6)
	v.Velocity = Vector3.zero
	v.Parent = rt
	flyBV = v

	local g = Instance.new("BodyGyro")
	g.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
	g.P = 80000
	g.CFrame = Camera.CFrame
	g.Parent = rt
	flyBG = g
end

local function setFreeCam(on: boolean)
	local ch = LocalPlayer.Character
	local rt = ch and ch:FindFirstChild("HumanoidRootPart")
	if on then
		freeCamPos = Camera.CFrame.Position
		Camera.CameraType = Enum.CameraType.Scriptable
		if rt and rt:IsA("BasePart") then rt.Anchored = true end
	else
		freeCamPos = nil
		Camera.CameraType = Enum.CameraType.Custom
		if rt and rt:IsA("BasePart") then rt.Anchored = false end
	end
end

-- Legend 4: Teleport to FreeCam position
local function teleportToFreeCam()
	local pos = freeCamPos or Camera.CFrame.Position
	if Toggles.FreeCam and Toggles.FreeCam.Get() then
		Toggles.FreeCam.Set(false)
	end
	local ch = LocalPlayer.Character
	local rt = ch and ch:FindFirstChild("HumanoidRootPart")
	if rt and rt:IsA("BasePart") then
		rt.Anchored = false
		rt.AssemblyLinearVelocity = Vector3.zero
		rt.CFrame = CFrame.new(pos + Vector3.new(0, 2, 0))
		notify(tr("MsgFreeCamTp"))
	end
end

-- Legend 8: Safezone Return / Reset
local function returnToSafezone()
	local targetPos = spawnSafePos or lastSafePos
	local ch = LocalPlayer.Character
	local rt = ch and ch:FindFirstChild("HumanoidRootPart")
	if rt and rt:IsA("BasePart") and targetPos then
		rt.Anchored = false
		rt.AssemblyLinearVelocity = Vector3.zero
		rt.CFrame = CFrame.new(targetPos + Vector3.new(0, 4, 0))
		notify("Safezone Returned")
	end
end

-- Legend 9: Object Scanner Highlight
local scanHighlights: {[Instance]: Highlight} = {}
local function updateObjectScanner(on: boolean)
	if not on then
		for inst, hl in pairs(scanHighlights) do
			if hl and hl.Parent then hl:Destroy() end
			scanHighlights[inst] = nil
		end
		return
	end
	local kw = string.lower(Inputs.ScanKeyword and Inputs.ScanKeyword.Get() or "chest")
	if kw == "" then return end
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if (obj:IsA("BasePart") or obj:IsA("Model")) and string.find(string.lower(obj.Name), kw, 1, true) then
			if not scanHighlights[obj] then
				local hl = Instance.new("Highlight")
				hl.FillColor = getAccent()
				hl.OutlineColor = Color3.new(1, 1, 1)
				hl.FillTransparency = 0.5
				hl.Parent = obj
				scanHighlights[obj] = hl
			end
		end
	end
end

local airPart: Part? = nil
local function updateAirWalk(on: boolean, root: BasePart?)
	if on and root then
		if not airPart or not airPart.Parent then
			local p = Instance.new("Part")
			p.Name = "InformantAirWalk"
			p.Size = Vector3.new(14, 1, 14)
			p.Anchored = true
			p.CanCollide = true
			p.Material = Enum.Material.ForceField
			p.Color = getAccent()
			p.Transparency = 0.65
			p.Parent = Workspace
			airPart = p
		end
		if airPart then
			airPart.Color = getAccent()
			airPart.CFrame = CFrame.new(root.Position.X, root.Position.Y - 3.6, root.Position.Z)
		end
	elseif airPart then
		airPart:Destroy()
		airPart = nil
	end
end

local function updateTrail(on: boolean, root: BasePart?)
	if not root then return end
	local existing = root:FindFirstChild("InformantTrail")
	if on then
		if not existing then
			local a0 = Instance.new("Attachment")
			a0.Name = "InformantTrailA0"
			a0.Position = Vector3.new(0, 1.5, 0)
			a0.Parent = root
			local a1 = Instance.new("Attachment")
			a1.Name = "InformantTrailA1"
			a1.Position = Vector3.new(0, -1.5, 0)
			a1.Parent = root

			local trl = Instance.new("Trail")
			trl.Name = "InformantTrail"
			trl.Attachment0 = a0
			trl.Attachment1 = a1
			trl.Lifetime = 0.75
			trl.LightEmission = 1
			trl.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 60, 60)),
				ColorSequenceKeypoint.new(0.33, Color3.fromRGB(60, 255, 120)),
				ColorSequenceKeypoint.new(0.66, Color3.fromRGB(60, 160, 255)),
				ColorSequenceKeypoint.new(1.0, Color3.fromRGB(230, 60, 255)),
			})
			trl.Parent = root
		end
	elseif existing then
		existing:Destroy()
		local a0 = root:FindFirstChild("InformantTrailA0")
		local a1 = root:FindFirstChild("InformantTrailA1")
		if a0 then a0:Destroy() end
		if a1 then a1:Destroy() end
	end
end

local cloneFolder = Instance.new("Folder")
cloneFolder.Name = "InformantClones"
cloneFolder.Parent = Workspace

local function spawnHologramClones()
	cloneFolder:ClearAllChildren()
	local ch = LocalPlayer.Character
	local rt = ch and ch:FindFirstChild("HumanoidRootPart")
	if not ch or not rt or not rt:IsA("BasePart") then return end
	ch.Archivable = true
	for i = 1, 4 do
		local c = ch:Clone()
		if c then
			for _, d in ipairs(c:GetDescendants()) do
				if d:IsA("BasePart") then
					d.Anchored = true
					d.CanCollide = false
					d.Material = Enum.Material.ForceField
					d.Color = getAccent()
					d.Transparency = 0.35
				elseif d:IsA("Script") or d:IsA("LocalScript") then
					d:Destroy()
				end
			end
			local ang = (math.pi * 2 / 4) * i
			c:PivotTo(rt.CFrame * CFrame.new(math.cos(ang) * 6, 0, math.sin(ang) * 6))
			c.Parent = cloneFolder
		end
	end
	notify("4 Clones Spawned")
end

local xrayOrig: {[BasePart]: number} = {}
local function setXRayWalls(on: boolean)
	if on then
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if obj:IsA("BasePart") and obj.Anchored and obj.Transparency < 0.6 and obj.Size.Magnitude > 8 then
				local anc = obj:FindFirstAncestorOfClass("Model")
				if not anc or not anc:FindFirstChildOfClass("Humanoid") then
					if xrayOrig[obj] == nil then xrayOrig[obj] = obj.Transparency end
					obj.Transparency = 0.68
				end
			end
		end
	else
		for part, origT in pairs(xrayOrig) do
			if part and part.Parent then part.Transparency = origT end
		end
		table.clear(xrayOrig)
	end
end

local chamsOrig: {[BasePart]: {Color: Color3, Material: Enum.Material, Transparency: number}} = {}
local hitboxOrig: {[BasePart]: {Size: Vector3, Transparency: number}} = {}

local function applyChams(model: Model, on: boolean, col: Color3)
	local alpha = Sliders.ChamsAlpha and Sliders.ChamsAlpha.Get() or 0.35
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then
			if on then
				if not chamsOrig[d] then
					chamsOrig[d] = {Color = d.Color, Material = d.Material, Transparency = d.Transparency}
				end
				d.Color = col
				d.Material = Enum.Material.Neon
				d.Transparency = math.clamp(alpha, 0.05, 0.9)
			elseif chamsOrig[d] then
				local o = chamsOrig[d]
				d.Color = o.Color
				d.Material = o.Material
				d.Transparency = o.Transparency
				chamsOrig[d] = nil
			end
		end
	end
end

local function applyHitbox(head: BasePart?, on: boolean, sz: number)
	if not head then return end
	if on then
		if not hitboxOrig[head] then
			hitboxOrig[head] = {Size = head.Size, Transparency = head.Transparency}
		end
		head.Size = Vector3.new(sz, sz, sz)
		head.Transparency = 0.55
		head.CanCollide = false
	elseif hitboxOrig[head] then
		local o = hitboxOrig[head]
		head.Size = o.Size
		head.Transparency = o.Transparency
		hitboxOrig[head] = nil
	end
end

local function applyResolution()
	local resMode = Dropdowns.ResMode and Dropdowns.ResMode.Get() or "Native"
	local resScale = Sliders.ResScale and Sliders.ResScale.Get() or 100
	local scanlinesOn = Toggles.Scanlines and Toggles.Scanlines.Get() or false

	local vp = Camera.ViewportSize
	local sc = math.clamp(resScale / 100, 0.45, 1.0)
	local w = vp.X * sc
	local h = vp.Y * sc
	if resMode == "16:9" then
		h = math.min(h, w * 9 / 16)
	elseif resMode == "4:3" then
		w = math.min(w, h * 4 / 3)
	elseif resMode == "21:9" then
		h = math.min(h, w * 9 / 21)
	end
	local px = math.max((vp.X - w) * 0.5, 0)
	local py = math.max((vp.Y - h) * 0.5, 0)

	lbT.Visible = py > 1
	lbB.Visible = py > 1
	lbL.Visible = px > 1
	lbR.Visible = px > 1
	if lbT.Visible then
		lbT.Size = UDim2.fromOffset(vp.X, py)
		lbT.Position = UDim2.fromOffset(0, 0)
		lbB.Size = UDim2.fromOffset(vp.X, py)
		lbB.Position = UDim2.fromOffset(0, vp.Y - py)
	end
	if lbL.Visible then
		lbL.Size = UDim2.fromOffset(px, vp.Y)
		lbL.Position = UDim2.fromOffset(0, 0)
		lbR.Size = UDim2.fromOffset(px, vp.Y)
		lbR.Position = UDim2.fromOffset(vp.X - px, 0)
	end
	local density = Sliders.ScanlineDensity and Sliders.ScanlineDensity.Get() or 0.86
	scanOverlay.BackgroundTransparency = math.clamp(1 - density * 0.35, 0.4, 0.95)
	scanOverlay.Visible = scanlinesOn
end

local function updateBlur(dt: number)
	local enabled = Toggles.MotionBlur and Toggles.MotionBlur.Get() or false
	local power = Sliders.BlurPower and Sliders.BlurPower.Get() or 1.5
	if not enabled then
		curBlurSize = 0
		blurFx.Size = 0
		prevCamLook = Camera.CFrame.LookVector
		return
	end
	local nowLook = Camera.CFrame.LookVector
	local vel = 0
	if prevCamLook then
		vel = math.acos(math.clamp(prevCamLook:Dot(nowLook), -1, 1)) / math.max(dt, 1e-4)
	end
	prevCamLook = nowLook
	local target = math.clamp(vel * power * 2.4, 0, 22)
	curBlurSize += (target - curBlurSize) * 0.25
	blurFx.Size = curBlurSize
end

local silentTargetPart: BasePart? = nil
local silentAimPos: Vector3? = nil

local function getPredictedPos(part: BasePart): Vector3
	if not (Toggles.Prediction and Toggles.Prediction.Get()) then return part.Position end
	local dist = (part.Position - Camera.CFrame.Position).Magnitude
	local leadTime = math.clamp(dist / 650, 0, 0.25)
	return part.Position + part.AssemblyLinearVelocity * leadTime
end

local function hasLineOfSight(fromPos: Vector3, toPart: BasePart, targetModel: Model): boolean
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local excl: {Instance} = {}
	if LocalPlayer.Character then table.insert(excl, LocalPlayer.Character) end
	params.FilterDescendantsInstances = excl
	local res = Workspace:Raycast(fromPos, toPart.Position - fromPos, params)
	if not res then return true end
	return res.Instance:IsDescendantOf(targetModel)
end

local hookedTools: {[Tool]: boolean} = {}
local currentTool: Tool? = nil
local autoFireCool = 0
local triggerFireCool = 0

local function tryFireTool(tool: Tool)
	if not tool or not tool.Parent then return end
	pcall(function() tool:Activate() end)
	local rem = tool:FindFirstChild("Fire")
		or tool:FindFirstChild("Shoot")
		or tool:FindFirstChild("FireRemote")
		or tool:FindFirstChildWhichIsA("RemoteEvent")
	if rem and rem:IsA("RemoteEvent") then
		pcall(function() rem:FireServer() end)
	end
	if Toggles.RecoilCompOn and Toggles.RecoilCompOn.Get() then
		Camera.CFrame = Camera.CFrame * CFrame.Angles(-0.008, 0, 0)
	end
end

local function tryAutoSwitchTool(char: Model)
	if not (Toggles.AutoWeaponSwitchOn and Toggles.AutoWeaponSwitchOn.Get()) then return end
	if currentTool and currentTool.Parent == char then return end
	local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
	if not bp then return end
	for _, item in ipairs(bp:GetChildren()) do
		if item:IsA("Tool") then
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum then
				hum:EquipTool(item)
				break
			end
		end
	end
end

local function onToolEquipped(tool: Tool)
	currentTool = tool
	if hookedTools[tool] then return end
	hookedTools[tool] = true
	tool.Activated:Connect(function()
		local silentOn = Toggles.SilentAim and Toggles.SilentAim.Get()
		local trigOn = Toggles.TriggerBot and Toggles.TriggerBot.Get()
		if (silentOn or trigOn or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) and silentAimPos then
			local char = LocalPlayer.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if root and root:IsA("BasePart") then
				local dir = silentAimPos - root.Position
				if dir.Magnitude > 0.05 then
					root.CFrame = CFrame.lookAt(root.Position, Vector3.new(silentAimPos.X, root.Position.Y, silentAimPos.Z))
				end
			end
		end
	end)
end

local function hookCharacterTools(char: Model)
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("Tool") then onToolEquipped(d) end
	end
	char.ChildAdded:Connect(function(child)
		if child:IsA("Tool") then onToolEquipped(child) end
	end)
end

if LocalPlayer.Character then hookCharacterTools(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(function(c)
	hookCharacterTools(c)
	local r = c:WaitForChild("HumanoidRootPart", 3)
	if r and r:IsA("BasePart") and not spawnSafePos then
		spawnSafePos = r.Position
	end
end)

-- Legend 6: Presets
local function applyLegitPreset()
	if Toggles.Aimbot then Toggles.Aimbot.Set(true) end
	if Toggles.TriggerBot then Toggles.TriggerBot.Set(false) end
	if Toggles.SilentAim then Toggles.SilentAim.Set(false) end
	if Toggles.SilentWallCheck then Toggles.SilentWallCheck.Set(true) end
	if Sliders.FOVRadius then Sliders.FOVRadius.Set(95) end
	if Sliders.AimSmooth then Sliders.AimSmooth.Set(0.22) end
	if Toggles.SpeedHack then Toggles.SpeedHack.Set(true) end
	if Sliders.WalkSpeed then Sliders.WalkSpeed.Set(22) end
	if Toggles.Spinbot then Toggles.Spinbot.Set(false) end
	notify(tr("MsgPreset") .. " (Legit)")
end

local function applyRagePreset()
	if Toggles.Aimbot then Toggles.Aimbot.Set(true) end
	if Toggles.TriggerBot then Toggles.TriggerBot.Set(true) end
	if Toggles.SilentAim then Toggles.SilentAim.Set(true) end
	if Toggles.SilentWallCheck then Toggles.SilentWallCheck.Set(false) end
	if Toggles.HitboxExpand then Toggles.HitboxExpand.Set(true) end
	if Sliders.HitboxSize then Sliders.HitboxSize.Set(8) end
	if Sliders.FOVRadius then Sliders.FOVRadius.Set(380) end
	if Sliders.AimSmooth then Sliders.AimSmooth.Set(0.95) end
	if Toggles.SpeedHack then Toggles.SpeedHack.Set(true) end
	if Sliders.WalkSpeed then Sliders.WalkSpeed.Set(68) end
	notify(tr("MsgPreset") .. " (Rage)")
end

-- Legend 10: Panic Killswitch
local function triggerPanicKillswitch()
	local disableIds = {
		"Aimbot", "SilentAim", "TriggerBot", "HitboxExpand", "AutoFire", "ESPEnabled",
		"Fly", "NoClip", "SpeedHack", "JumpHack", "SpiderClimb", "AirWalk",
		"AutoBhop", "OrbitTarget", "Spinbot", "MagnetPull", "FreeCam",
		"LowGravity", "RainbowTrail", "XRayWalls", "FullBright", "NoFog",
		"CineSpin", "Chams", "Earthquake", "ObjScannerOn", "RadarOn", "TargetCardOn",
	}
	for _, id in ipairs(disableIds) do
		if Toggles[id] and Toggles[id].Get() then
			Toggles[id].Set(false)
		end
	end
	stopFly()
	setFreeCam(false)
	setXRayWalls(false)
	updateAirWalk(false, nil)
	updateObjectScanner(false)
	Workspace.Gravity = defaultGravity
	Lighting.Ambient = origAmbient
	Lighting.Brightness = origBrightness
	Lighting.FogEnd = origFogEnd
	blurFx.Size = 0
	notify(tr("MsgPanic"))
end

-------------------------------------------------------------------------
-- 5. CONFIG STORE (MEMORY + FILE API IF PRESENT)
-------------------------------------------------------------------------
local memConfigs: {[string]: {[string]: any}} = {}
local CFG_FOLDER = "InformantHubSave"

local function ensureCfgFolder()
	pcall(function()
		if makefolder and isfolder and not isfolder(CFG_FOLDER) then
			makefolder(CFG_FOLDER)
		end
	end)
end

local function getConfigList(): {string}
	local out: {string} = {}
	local seen: {[string]: boolean} = {}
	for k in pairs(memConfigs) do
		seen[k] = true
		table.insert(out, k)
	end
	pcall(function()
		if listfiles and isfolder and isfolder(CFG_FOLDER) then
			for _, f in ipairs(listfiles(CFG_FOLDER)) do
				local nm = string.match(f, "([^/\\]+)%.json$")
				if nm and not seen[nm] then
					seen[nm] = true
					table.insert(out, nm)
				end
			end
		end
	end)
	table.sort(out)
	if #out == 0 then table.insert(out, "none") end
	return out
end

local function dumpConfig(): {[string]: any}
	local data: {[string]: any} = {lang = currentLang, t = {}, s = {}, d = {}, i = {}}
	for k, c in pairs(Toggles) do data.t[k] = c.Get() end
	for k, c in pairs(Sliders) do data.s[k] = c.Get() end
	for k, c in pairs(Dropdowns) do data.d[k] = c.Get() end
	for k, c in pairs(Inputs) do data.i[k] = c.Get() end
	return data
end

local function loadConfigData(data: {[string]: any})
	if typeof(data.lang) == "string" and TEXT[data.lang] then
		currentLang = data.lang
	end
	if typeof(data.t) == "table" then
		for k, v in pairs(data.t) do
			if Toggles[k] and typeof(v) == "boolean" then Toggles[k].Set(v) end
		end
	end
	if typeof(data.s) == "table" then
		for k, v in pairs(data.s) do
			if Sliders[k] and typeof(v) == "number" then Sliders[k].Set(v) end
		end
	end
	if typeof(data.d) == "table" then
		for k, v in pairs(data.d) do
			if Dropdowns[k] and typeof(v) == "string" then Dropdowns[k].Set(v) end
		end
	end
	if typeof(data.i) == "table" then
		for k, v in pairs(data.i) do
			if Inputs[k] and typeof(v) == "string" then Inputs[k].Set(v) end
		end
	end
	refreshTexts()
	applyThemeColors()
end

local function saveNamedConfig(rawName: string)
	local name = string.gsub(rawName, "^%s*(.-)%s*$", "%1")
	if name == "" then name = "default" end
	local d = dumpConfig()
	memConfigs[name] = d
	ensureCfgFolder()
	pcall(function()
		if writefile then
			writefile(CFG_FOLDER .. "/" .. name .. ".json", HttpService:JSONEncode(d))
		end
	end)
	if Dropdowns.ConfigSelect then
		Dropdowns.ConfigSelect.SetOptions(getConfigList())
		Dropdowns.ConfigSelect.Set(name)
	end
	notify("Saved: " .. name)
end

local function loadNamedConfig(rawName: string)
	local name = string.gsub(rawName, "^%s*(.-)%s*$", "%1")
	if name == "" or name == "none" then return end
	if memConfigs[name] then
		loadConfigData(memConfigs[name])
		notify("Loaded: " .. name)
		return
	end
	local ok = false
	pcall(function()
		if readfile and isfile then
			local p = CFG_FOLDER .. "/" .. name .. ".json"
			if isfile(p) then
				local decoded = HttpService:JSONDecode(readfile(p))
				memConfigs[name] = decoded
				loadConfigData(decoded)
				ok = true
			end
		end
	end)
	if ok then notify("Loaded: " .. name) end
end

local function deleteNamedConfig(rawName: string)
	local name = string.gsub(rawName, "^%s*(.-)%s*$", "%1")
	if name == "" or name == "none" then return end
	memConfigs[name] = nil
	pcall(function()
		if delfile and isfile then
			local p = CFG_FOLDER .. "/" .. name .. ".json"
			if isfile(p) then delfile(p) end
		end
	end)
	if Dropdowns.ConfigSelect then
		local list = getConfigList()
		Dropdowns.ConfigSelect.SetOptions(list)
		Dropdowns.ConfigSelect.Set(list[1])
	end
	notify("Deleted: " .. name)
end

-------------------------------------------------------------------------
-- 6. INFORMANT.WTF STYLE WINDOW & CONTROLS
-------------------------------------------------------------------------
local MainGui = Instance.new("ScreenGui")
MainGui.Name = "InformantMainGui"
MainGui.ResetOnSpawn = false
MainGui.IgnoreGuiInset = true
MainGui.DisplayOrder = 520
MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
MainGui.Parent = pGui

local OuterWin = Instance.new("Frame")
OuterWin.Name = "OuterWin"
OuterWin.Size = UDim2.fromOffset(670, 660)
OuterWin.Position = UDim2.new(0.5, -335, 0.5, -330)
OuterWin.BackgroundColor3 = BG_OUTER
OuterWin.BorderColor3 = RED_LINE
OuterWin.BorderSizePixel = 1
OuterWin.Active = true
OuterWin.Parent = MainGui

local DragBar = Instance.new("TextButton")
DragBar.Name = "DragBar"
DragBar.BackgroundColor3 = BG_OUTER
DragBar.BorderColor3 = LINE_DIM
DragBar.BorderSizePixel = 1
DragBar.Position = UDim2.fromOffset(6, 6)
DragBar.Size = UDim2.new(1, -12, 0, 22)
DragBar.Font = FONT
DragBar.TextSize = 12
DragBar.TextColor3 = TXT_WHITE
DragBar.TextXAlignment = Enum.TextXAlignment.Left
DragBar.Text = "  " .. tr("AppTitle")
DragBar.AutoButtonColor = false
DragBar.ZIndex = 6
DragBar.Parent = OuterWin

do
	local isDragging = false
	local dragOrigin = Vector2.zero
	local winOrigin = UDim2.new()

	DragBar.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then
			isDragging = true
			dragOrigin = inp.Position
			winOrigin = OuterWin.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(inp)
		if isDragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = inp.Position - dragOrigin
			OuterWin.Position = UDim2.new(
				winOrigin.X.Scale,
				winOrigin.X.Offset + delta.X,
				winOrigin.Y.Scale,
				winOrigin.Y.Offset + delta.Y
			)
		end
	end)

	UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then
			isDragging = false
		end
	end)
end

local InnerBody = Instance.new("Frame")
InnerBody.BackgroundColor3 = BG_INNER
InnerBody.BorderColor3 = LINE_DIM
InnerBody.BorderSizePixel = 1
InnerBody.Position = UDim2.fromOffset(6, 33)
InnerBody.Size = UDim2.new(1, -12, 1, -39)
InnerBody.Parent = OuterWin

local TabStrip = Instance.new("Frame")
TabStrip.BackgroundTransparency = 1
TabStrip.Position = UDim2.fromOffset(8, 6)
TabStrip.Size = UDim2.new(1, -16, 0, 22)
TabStrip.ZIndex = 5
TabStrip.Parent = InnerBody

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabLayout.Padding = UDim.new(0, 0)
TabLayout.Parent = TabStrip

type TabRecord = {Btn: TextButton, TopLine: Frame, Page: Frame, Key: string}
local allTabs: {TabRecord} = {}
local currentTabKey = ""

local function setActiveTab(key: string)
	currentTabKey = key
	local acc = getAccent()
	for _, t in ipairs(allTabs) do
		local selected = (t.Key == key)
		t.Page.Visible = selected
		t.TopLine.Visible = selected
		t.TopLine.BackgroundColor3 = acc
		t.Btn.BackgroundColor3 = selected and BG_INNER or BG_OUTER
		t.Btn.TextColor3 = selected and TXT_WHITE or TXT_GRAY
	end
end

local function makeTab(key: string): Frame
	local btn = Instance.new("TextButton")
	btn.Font = FONT
	btn.TextSize = 12
	btn.Size = UDim2.fromOffset(105, 22)
	btn.BorderColor3 = LINE_DIM
	btn.BorderSizePixel = 1
	btn.AutoButtonColor = false
	btn.Text = tr(key)
	btn.ZIndex = 6
	btn.Parent = TabStrip

	local topLine = Instance.new("Frame")
	topLine.BorderSizePixel = 0
	topLine.Size = UDim2.new(1, 0, 0, 2)
	topLine.Position = UDim2.new(0, 0, 0, 0)
	topLine.BackgroundColor3 = RED_LINE
	topLine.Visible = false
	topLine.ZIndex = 7
	topLine.Parent = btn

	local page = Instance.new("Frame")
	page.BackgroundTransparency = 1
	page.Position = UDim2.fromOffset(8, 32)
	page.Size = UDim2.new(1, -16, 1, -40)
	page.Visible = false
	page.Parent = InnerBody

	local leftScroll = Instance.new("ScrollingFrame")
	leftScroll.Name = "LeftScroll"
	leftScroll.BackgroundTransparency = 1
	leftScroll.BorderSizePixel = 0
	leftScroll.Position = UDim2.fromOffset(0, 0)
	leftScroll.Size = UDim2.new(0.5, -5, 1, 0)
	leftScroll.ScrollBarThickness = 2
	leftScroll.ScrollBarImageColor3 = RED_LINE
	leftScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	leftScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	leftScroll.Parent = page

	local leftList = Instance.new("UIListLayout")
	leftList.SortOrder = Enum.SortOrder.LayoutOrder
	leftList.Padding = UDim.new(0, 8)
	leftList.Parent = leftScroll

	local rightScroll = Instance.new("ScrollingFrame")
	rightScroll.Name = "RightScroll"
	rightScroll.BackgroundTransparency = 1
	rightScroll.BorderSizePixel = 0
	rightScroll.Position = UDim2.new(0.5, 5, 0, 0)
	rightScroll.Size = UDim2.new(0.5, -5, 1, 0)
	rightScroll.ScrollBarThickness = 2
	rightScroll.ScrollBarImageColor3 = RED_LINE
	rightScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	rightScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	rightScroll.Parent = page

	local rightList = Instance.new("UIListLayout")
	rightList.SortOrder = Enum.SortOrder.LayoutOrder
	rightList.Padding = UDim.new(0, 8)
	rightList.Parent = rightScroll

	local rec: TabRecord = {Btn = btn, TopLine = topLine, Page = page, Key = key}
	table.insert(allTabs, rec)

	btn.MouseButton1Click:Connect(function()
		setActiveTab(key)
	end)

	if currentTabKey == "" then
		setActiveTab(key)
	end

	return page
end

local function makeSection(page: Frame, side: "L" | "R", titleKey: string)
	local host = page:FindFirstChild(side == "L" and "LeftScroll" or "RightScroll") :: ScrollingFrame

	local secFrame = Instance.new("Frame")
	secFrame.BackgroundColor3 = BG_OUTER
	secFrame.BorderColor3 = LINE_DIM
	secFrame.BorderSizePixel = 1
	secFrame.Size = UDim2.new(1, -4, 0, 0)
	secFrame.AutomaticSize = Enum.AutomaticSize.Y
	secFrame.Parent = host

	local headRow = Instance.new("Frame")
	headRow.BackgroundTransparency = 1
	headRow.Position = UDim2.fromOffset(6, 4)
	headRow.Size = UDim2.new(1, -12, 0, 16)
	headRow.Parent = secFrame

	local dashL = Instance.new("Frame")
	dashL.BackgroundColor3 = LINE_DIM
	dashL.BorderSizePixel = 0
	dashL.Position = UDim2.new(0, 0, 0.5, 0)
	dashL.Size = UDim2.new(0, 14, 0, 1)
	dashL.Parent = headRow

	local headLbl = Instance.new("TextLabel")
	headLbl.BackgroundTransparency = 1
	headLbl.Font = FONT
	headLbl.TextSize = 12
	headLbl.TextColor3 = TXT_WHITE
	headLbl.AutomaticSize = Enum.AutomaticSize.X
	headLbl.Position = UDim2.fromOffset(18, 0)
	headLbl.Size = UDim2.new(0, 0, 1, 0)
	headLbl.Text = " " .. tr(titleKey) .. " "
	headLbl.Parent = headRow

	local dashR = Instance.new("Frame")
	dashR.BackgroundColor3 = LINE_DIM
	dashR.BorderSizePixel = 0
	dashR.Position = UDim2.new(0, 20, 0.5, 0)
	dashR.Size = UDim2.new(1, -20, 0, 1)
	dashR.Parent = headRow

	local function syncDash()
		local tw = headLbl.TextBounds.X + 22
		dashR.Position = UDim2.new(0, tw, 0.5, 0)
		dashR.Size = UDim2.new(1, -tw, 0, 1)
	end
	headLbl:GetPropertyChangedSignal("TextBounds"):Connect(syncDash)
	syncDash()

	local body = Instance.new("Frame")
	body.BackgroundTransparency = 1
	body.Position = UDim2.fromOffset(8, 24)
	body.Size = UDim2.new(1, -16, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.Parent = secFrame

	local padB = Instance.new("UIPadding")
	padB.PaddingBottom = UDim.new(0, 8)
	padB.Parent = body

	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 5)
	layout.Parent = body

	return {
		SetTitle = function(newKey: string)
			headLbl.Text = " " .. tr(newKey) .. " "
			syncDash()
		end,
		AddToggle = function(id: string, textKey: string, defVal: boolean, cb: ((boolean) -> ())?): ToggleCtrl
			local cur = defVal
			local row = Instance.new("TextButton")
			row.BackgroundTransparency = 1
			row.Size = UDim2.new(1, 0, 0, 18)
			row.AutoButtonColor = false
			row.Text = ""
			row.Parent = body

			local box = Instance.new("Frame")
			box.Size = UDim2.fromOffset(12, 12)
			box.Position = UDim2.fromOffset(0, 3)
			box.BorderColor3 = LINE_DIM
			box.BorderSizePixel = 1
			box.BackgroundColor3 = cur and getAccent() or BG_CTRL
			box.Parent = row

			local tick = Instance.new("TextLabel")
			tick.BackgroundTransparency = 1
			tick.Font = FONT
			tick.TextSize = 11
			tick.TextColor3 = TXT_WHITE
			tick.Size = UDim2.fromScale(1, 1)
			tick.Text = cur and "x" or ""
			tick.Parent = box

			local lbl = Instance.new("TextLabel")
			lbl.BackgroundTransparency = 1
			lbl.Font = FONT
			lbl.TextSize = 12
			lbl.TextColor3 = cur and TXT_WHITE or TXT_GRAY
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Position = UDim2.fromOffset(18, 0)
			lbl.Size = UDim2.new(1, -18, 1, 0)
			lbl.Text = tr(textKey)
			lbl.Parent = row

			local function setVal(v: boolean)
				cur = v
				box.BackgroundColor3 = cur and getAccent() or BG_CTRL
				tick.Text = cur and "x" or ""
				lbl.TextColor3 = cur and TXT_WHITE or TXT_GRAY
				if cb then cb(cur) end
			end

			row.MouseButton1Click:Connect(function()
				setVal(not cur)
			end)

			local ctrl: ToggleCtrl = {
				Get = function() return cur end,
				Set = setVal,
				SetText = function(t: string) lbl.Text = t end,
			}
			Toggles[id] = ctrl
			return ctrl
		end,
		AddSlider = function(id: string, textKey: string, minV: number, maxV: number, defV: number, dec: number, suffix: string?, cb: ((number) -> ())?): SliderCtrl
			local mult = 10 ^ math.max(dec, 0)
			local function rnd(n: number): number
				return math.clamp(math.floor(n * mult + 0.5) / mult, minV, maxV)
			end
			local function fmtVal(n: number): string
				local f = dec > 0 and ("%." .. tostring(dec) .. "f") or "%d"
				return string.format(f, n) .. (suffix or "")
			end

			local cur = rnd(defV)
			local wrap = Instance.new("Frame")
			wrap.BackgroundTransparency = 1
			wrap.Size = UDim2.new(1, 0, 0, 32)
			wrap.Parent = body

			local top = Instance.new("Frame")
			top.BackgroundTransparency = 1
			top.Size = UDim2.new(1, 0, 0, 16)
			top.Parent = wrap

			local titleLbl = Instance.new("TextLabel")
			titleLbl.BackgroundTransparency = 1
			titleLbl.Font = FONT
			titleLbl.TextSize = 12
			titleLbl.TextColor3 = TXT_GRAY
			titleLbl.TextXAlignment = Enum.TextXAlignment.Left
			titleLbl.Size = UDim2.new(0.58, 0, 1, 0)
			titleLbl.Text = tr(textKey)
			titleLbl.Parent = top

			local numLbl = Instance.new("TextLabel")
			numLbl.BackgroundTransparency = 1
			numLbl.Font = FONT
			numLbl.TextSize = 12
			numLbl.TextColor3 = TXT_WHITE
			numLbl.TextXAlignment = Enum.TextXAlignment.Right
			numLbl.Position = UDim2.new(0.58, 0, 0, 0)
			numLbl.Size = UDim2.new(0.42, -28, 1, 0)
			numLbl.Text = fmtVal(cur)
			numLbl.Parent = top

			local btnPlus = Instance.new("TextButton")
			btnPlus.Font = FONT
			btnPlus.TextSize = 12
			btnPlus.TextColor3 = TXT_WHITE
			btnPlus.BackgroundTransparency = 1
			btnPlus.Size = UDim2.fromOffset(12, 16)
			btnPlus.Position = UDim2.new(1, -24, 0, 0)
			btnPlus.Text = "+"
			btnPlus.Parent = top

			local btnMinus = Instance.new("TextButton")
			btnMinus.Font = FONT
			btnMinus.TextSize = 12
			btnMinus.TextColor3 = TXT_WHITE
			btnMinus.BackgroundTransparency = 1
			btnMinus.Size = UDim2.fromOffset(12, 16)
			btnMinus.Position = UDim2.new(1, -12, 0, 0)
			btnMinus.Text = "-"
			btnMinus.Parent = top

			local barBg = Instance.new("TextButton")
			barBg.BackgroundColor3 = BG_CTRL
			barBg.BorderColor3 = LINE_DIM
			barBg.BorderSizePixel = 1
			barBg.Position = UDim2.fromOffset(0, 19)
			barBg.Size = UDim2.new(1, 0, 0, 9)
			barBg.Text = ""
			barBg.AutoButtonColor = false
			barBg.Parent = wrap

			local barFill = Instance.new("Frame")
			barFill.BackgroundColor3 = getAccent()
			barFill.BorderSizePixel = 0
			barFill.Size = UDim2.new((cur - minV) / math.max(maxV - minV, 1e-6), 0, 1, 0)
			barFill.Parent = barBg

			local function setVal(n: number)
				cur = rnd(n)
				local r = math.clamp((cur - minV) / math.max(maxV - minV, 1e-6), 0, 1)
				barFill.Size = UDim2.new(r, 0, 1, 0)
				barFill.BackgroundColor3 = getAccent()
				numLbl.Text = fmtVal(cur)
				if cb then cb(cur) end
			end

			local step = dec > 0 and (1 / mult) or 1
			btnPlus.MouseButton1Click:Connect(function() setVal(cur + step) end)
			btnMinus.MouseButton1Click:Connect(function() setVal(cur - step) end)

			local draggingSlider = false
			local function updateByX(x: number)
				local rel = math.clamp((x - barBg.AbsolutePosition.X) / math.max(barBg.AbsoluteSize.X, 1), 0, 1)
				setVal(minV + rel * (maxV - minV))
			end

			barBg.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 then
					draggingSlider = true
					updateByX(inp.Position.X)
				end
			end)
			UserInputService.InputChanged:Connect(function(inp)
				if draggingSlider and inp.UserInputType == Enum.UserInputType.MouseMovement then
					updateByX(inp.Position.X)
				end
			end)
			UserInputService.InputEnded:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 then
					draggingSlider = false
				end
			end)

			local ctrl: SliderCtrl = {
				Get = function() return cur end,
				Set = setVal,
				SetText = function(t: string) titleLbl.Text = t end,
			}
			Sliders[id] = ctrl
			return ctrl
		end,
		AddButton = function(id: string, textKey: string, cb: () -> ())
			local b = Instance.new("TextButton")
			b.Font = FONT
			b.TextSize = 12
			b.TextColor3 = TXT_WHITE
			b.BackgroundColor3 = BG_CTRL
			b.BorderColor3 = LINE_DIM
			b.BorderSizePixel = 1
			b.Size = UDim2.new(1, 0, 0, 21)
			b.Text = tr(textKey)
			b.Parent = body
			b.MouseButton1Click:Connect(cb)
			local rec = {SetText = function(t: string) b.Text = t end}
			Buttons[id] = rec
			return rec
		end,
		AddGrid2x2 = function(k1: string, cb1: () -> (), k2: string, cb2: () -> (), k3: string, cb3: () -> (), k4: string, cb4: () -> ())
			local grid = Instance.new("Frame")
			grid.BackgroundTransparency = 1
			grid.Size = UDim2.new(1, 0, 0, 46)
			grid.Parent = body

			local function mkBtn(txtKey: string, xScale: number, xOff: number, yOff: number, fn: () -> ())
				local btn = Instance.new("TextButton")
				btn.Font = FONT
				btn.TextSize = 12
				btn.TextColor3 = TXT_WHITE
				btn.BackgroundColor3 = BG_CTRL
				btn.BorderColor3 = LINE_DIM
				btn.BorderSizePixel = 1
				btn.Size = UDim2.new(0.5, -3, 0, 21)
				btn.Position = UDim2.new(xScale, xOff, 0, yOff)
				btn.Text = tr(txtKey)
				btn.Parent = grid
				btn.MouseButton1Click:Connect(fn)
				return btn
			end

			mkBtn(k1, 0, 0, 0, cb1)
			mkBtn(k2, 0.5, 3, 0, cb2)
			mkBtn(k3, 0, 0, 25, cb3)
			mkBtn(k4, 0.5, 3, 25, cb4)
		end,
		AddInput = function(id: string, textKey: string, defVal: string, cb: ((string) -> ())?): InputCtrl
			local wrap = Instance.new("Frame")
			wrap.BackgroundTransparency = 1
			wrap.Size = UDim2.new(1, 0, 0, 36)
			wrap.Parent = body

			local lbl = Instance.new("TextLabel")
			lbl.BackgroundTransparency = 1
			lbl.Font = FONT
			lbl.TextSize = 12
			lbl.TextColor3 = TXT_GRAY
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Size = UDim2.new(1, 0, 0, 14)
			lbl.Text = tr(textKey)
			lbl.Parent = wrap

			local box = Instance.new("TextBox")
			box.Font = FONT
			box.TextSize = 12
			box.TextColor3 = TXT_WHITE
			box.BackgroundColor3 = BG_CTRL
			box.BorderColor3 = LINE_DIM
			box.BorderSizePixel = 1
			box.TextXAlignment = Enum.TextXAlignment.Left
			box.ClearTextOnFocus = false
			box.Position = UDim2.fromOffset(0, 16)
			box.Size = UDim2.new(1, 0, 0, 20)
			box.Text = defVal
			box.Parent = wrap

			local p = Instance.new("UIPadding")
			p.PaddingLeft = UDim.new(0, 6)
			p.PaddingRight = UDim.new(0, 6)
			p.Parent = box

			box.FocusLost:Connect(function()
				if cb then cb(box.Text) end
			end)

			local ctrl: InputCtrl = {
				Get = function() return box.Text end,
				Set = function(s: string)
					box.Text = s
					if cb then cb(s) end
				end,
				SetText = function(t: string) lbl.Text = t end,
			}
			Inputs[id] = ctrl
			return ctrl
		end,
		AddDropdown = function(id: string, textKey: string, itemsList: {string}, defIdx: number, cb: ((string) -> ())?): DropdownCtrl
			local opts = table.clone(itemsList)
			local idx = math.clamp(defIdx, 1, math.max(#opts, 1))
			local cur = opts[idx] or ""

			local wrap = Instance.new("Frame")
			wrap.BackgroundTransparency = 1
			wrap.Size = UDim2.new(1, 0, 0, 36)
			wrap.ZIndex = 10
			wrap.Parent = body

			local lbl = Instance.new("TextLabel")
			lbl.BackgroundTransparency = 1
			lbl.Font = FONT
			lbl.TextSize = 12
			lbl.TextColor3 = TXT_GRAY
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Size = UDim2.new(1, 0, 0, 14)
			lbl.Text = tr(textKey)
			lbl.ZIndex = 10
			lbl.Parent = wrap

			local ddBtn = Instance.new("TextButton")
			ddBtn.Font = FONT
			ddBtn.TextSize = 12
			ddBtn.TextColor3 = TXT_WHITE
			ddBtn.BackgroundColor3 = BG_CTRL
			ddBtn.BorderColor3 = LINE_DIM
			ddBtn.BorderSizePixel = 1
			ddBtn.TextXAlignment = Enum.TextXAlignment.Left
			ddBtn.Position = UDim2.fromOffset(0, 16)
			ddBtn.Size = UDim2.new(1, 0, 0, 20)
			ddBtn.Text = "  " .. cur .. " +"
			ddBtn.ZIndex = 11
			ddBtn.Parent = wrap

			local pop = Instance.new("Frame")
			pop.BackgroundColor3 = BG_OUTER
			pop.BorderColor3 = RED_LINE
			pop.BorderSizePixel = 1
			pop.Position = UDim2.fromOffset(0, 37)
			pop.Size = UDim2.new(1, 0, 0, math.max(#opts, 1) * 20)
			pop.Visible = false
			pop.ZIndex = 50
			pop.Parent = wrap

			local popLayout = Instance.new("UIListLayout")
			popLayout.SortOrder = Enum.SortOrder.LayoutOrder
			popLayout.Parent = pop

			local function rebuild()
				for _, ch in ipairs(pop:GetChildren()) do
					if ch:IsA("TextButton") then ch:Destroy() end
				end
				pop.Size = UDim2.new(1, 0, 0, math.max(#opts, 1) * 20)
				for _, opt in ipairs(opts) do
					local ib = Instance.new("TextButton")
					ib.Font = FONT
					ib.TextSize = 12
					ib.TextColor3 = (opt == cur) and RED_LINE or TXT_WHITE
					ib.BackgroundColor3 = BG_OUTER
					ib.BorderSizePixel = 0
					ib.TextXAlignment = Enum.TextXAlignment.Left
					ib.Size = UDim2.new(1, 0, 0, 20)
					ib.Text = "  " .. opt
					ib.ZIndex = 51
					ib.Parent = pop
					ib.MouseButton1Click:Connect(function()
						cur = opt
						ddBtn.Text = "  " .. cur .. " +"
						pop.Visible = false
						rebuild()
						if cb then cb(cur) end
					end)
				end
			end

			rebuild()
			ddBtn.MouseButton1Click:Connect(function()
				pop.Visible = not pop.Visible
			end)

			local ctrl: DropdownCtrl = {
				Get = function() return cur end,
				Set = function(v: string)
					cur = v
					ddBtn.Text = "  " .. cur .. " +"
					rebuild()
					if cb then cb(cur) end
				end,
				SetOptions = function(newList: {string})
					opts = table.clone(newList)
					if not table.find(opts, cur) then
						cur = opts[1] or ""
						ddBtn.Text = "  " .. cur .. " +"
					end
					rebuild()
				end,
				SetText = function(t: string) lbl.Text = t end,
			}
			Dropdowns[id] = ctrl
			return ctrl
		end,
		AddLine = function(txt: string)
			local l = Instance.new("TextLabel")
			l.BackgroundTransparency = 1
			l.Font = FONT
			l.TextSize = 12
			l.TextColor3 = TXT_GRAY
			l.TextXAlignment = Enum.TextXAlignment.Left
			l.Size = UDim2.new(1, 0, 0, 15)
			l.Text = txt
			l.Parent = body
			return l
		end,
	}
end

-------------------------------------------------------------------------
-- 7. CREATE TABS & SECTIONS
-------------------------------------------------------------------------
local pCombat = makeTab("TabCombat")
local pMove = makeTab("TabMove")
local pVis = makeTab("TabVisuals")
local pSet = makeTab("TabSettings")

-- Tab 1: Combat & ESP
local sComb = makeSection(pCombat, "L", "SecCombat")
sComb.AddToggle("TeamCheck", "TeamCheck", true)
sComb.AddToggle("Aimbot", "Aimbot", true)
sComb.AddToggle("TriggerBot", "TriggerBot", false)
sComb.AddSlider("TriggerDelay", "TriggerDelay", 0.02, 0.80, 0.08, 2, "s")
sComb.AddToggle("SilentAim", "SilentAim", true)
sComb.AddDropdown("AimPart", "AimPart", { "Head", "HumanoidRootPart", "Closest" }, 1)
sComb.AddToggle("StickyLock", "StickyLock", false)
sComb.AddToggle("Prediction", "Prediction", true)
sComb.AddToggle("SilentWallCheck", "SilentWallCheck", false)
sComb.AddToggle("HitboxExpand", "HitboxExpand", false)
sComb.AddSlider("HitboxSize", "HitboxSize", 2, 12, 4, 1, "st")
sComb.AddToggle("AutoFire", "AutoFire", false)
sComb.AddToggle("ShowSilentLine", "ShowSilentLine", true)
sComb.AddToggle("ShowFOV", "ShowFOV", true)
sComb.AddSlider("FOVRadius", "FOVRadius", 30, 450, 150, 0, "px")
sComb.AddSlider("AimSmooth", "AimSmooth", 0.05, 1, 0.35, 2)
-- Extra 1, 2, 5, 6, 7, 8
sComb.AddToggle("KillFeedOn", "KillFeedOn", true, function(v) KillFeedFrame.Visible = v end)
sComb.AddSlider("MaxTargetDist", "MaxTargetDist", 50, 2000, 600, 0, "m")
sComb.AddToggle("HeadPriorityOn", "HeadPriorityOn", true)
sComb.AddToggle("RespawnAlertOn", "RespawnAlertOn", false)
sComb.AddToggle("RecoilCompOn", "RecoilCompOn", false)
sComb.AddToggle("AutoWeaponSwitchOn", "AutoWeaponSwitchOn", false)

local sEsp = makeSection(pCombat, "R", "SecEsp")
sEsp.AddToggle("TargetNPC", "TargetNPC", true)
sEsp.AddToggle("ESPEnabled", "ESPEnabled", true)
sEsp.AddToggle("ESPBox", "ESPBox", true)
sEsp.AddToggle("ESPCorner", "ESPCorner", false)
sEsp.AddToggle("ESPName", "ESPName", true)
sEsp.AddToggle("ESPHealth", "ESPHealth", true)
sEsp.AddToggle("ESPSkeleton", "ESPSkeleton", true)
sEsp.AddToggle("ESPSnapline", "ESPSnapline", false)
sEsp.AddToggle("ESPOffscreen", "ESPOffscreen", true)
-- Extra 3, 4
sEsp.AddToggle("ESPSkeletonLine", "ESPSkeletonLine", false)
sEsp.AddToggle("ESPTracerOn", "ESPTracerOn", false)

-- Tab 2: Movement & World
local sMove = makeSection(pMove, "L", "SecMove")
sMove.AddToggle("Fly", "Fly", false, function(v) if not v then stopFly() end end)
sMove.AddSlider("FlySpeed", "FlySpeed", 15, 250, 65, 0)
sMove.AddToggle("NoClip", "NoClip", false)
sMove.AddToggle("InfJump", "InfJump", true)
sMove.AddToggle("ClickTP", "ClickTP", true)
sMove.AddToggle("DashBoost", "DashBoost", true)
sMove.AddSlider("DashPower", "DashPower", 40, 220, 95, 0)
sMove.AddToggle("SpeedHack", "SpeedHack", false)
sMove.AddSlider("WalkSpeed", "WalkSpeed", 16, 160, 36, 0)
sMove.AddToggle("JumpHack", "JumpHack", false)
sMove.AddSlider("JumpPower", "JumpPower", 35, 240, 80, 0)
sMove.AddToggle("SpiderClimb", "SpiderClimb", false)
sMove.AddToggle("AirWalk", "AirWalk", false, function(v) if not v then updateAirWalk(false, nil) end end)
sMove.AddToggle("AutoBhop", "AutoBhop", false)
sMove.AddToggle("AntiVoid", "AntiVoid", true)
sMove.AddToggle("OrbitTarget", "OrbitTarget", false)
sMove.AddSlider("OrbitRadius", "OrbitRadius", 3, 25, 8, 0)
sMove.AddToggle("Spinbot", "Spinbot", false)
sMove.AddSlider("SpinSpeed", "SpinSpeed", 5, 100, 25, 0)
-- Extra 9, 10, 13, 14, 15, 16
sMove.AddButton("SaveWaypointBtn", "SaveWaypointBtn", saveCurrentWaypoint)
sMove.AddButton("TpWaypointBtn", "TpWaypointBtn", tpSavedWaypoint)
sMove.AddButton("TimeRewindBtn", "TimeRewindBtn", rewindPosition)
sMove.AddToggle("JumpBoostPadOn", "JumpBoostPadOn", false)
sMove.AddToggle("SpeedRampOn", "SpeedRampOn", false)
sMove.AddToggle("FloatModeOn", "FloatModeOn", false)
sMove.AddToggle("FallBrakeOn", "FallBrakeOn", false)

local sWorld = makeSection(pMove, "R", "SecWorld")
sWorld.AddToggle("MagnetPull", "MagnetPull", false)
sWorld.AddToggle("FreeCam", "FreeCam", false, setFreeCam)
sWorld.AddToggle("LowGravity", "LowGravity", false, function(v)
	Workspace.Gravity = v and 45 or defaultGravity
end)
sWorld.AddToggle("RainbowTrail", "RainbowTrail", false)
sWorld.AddButton("GhostClones", "GhostClones", spawnHologramClones)
sWorld.AddSlider("CharScale", "CharScale", 0.4, 3, 1, 1, "x", function(sc)
	local ch = LocalPlayer.Character
	if ch then ch:ScaleTo(sc) end
end)
sWorld.AddToggle("ClickExplode", "ClickExplode", false)
sWorld.AddToggle("XRayWalls", "XRayWalls", false, setXRayWalls)
sWorld.AddToggle("FullBright", "FullBright", false, function(v)
	if v then
		Lighting.Ambient = Color3.new(1, 1, 1)
		Lighting.Brightness = 3
	else
		Lighting.Ambient = origAmbient
		Lighting.Brightness = origBrightness
	end
end)
sWorld.AddToggle("NoFog", "NoFog", false, function(v)
	Lighting.FogEnd = v and 1e6 or origFogEnd
end)
sWorld.AddSlider("TimeHour", "TimeHour", 0, 24, 14, 0, "h", function(hr)
	Lighting.ClockTime = hr
end)
sWorld.AddToggle("CineSpin", "CineSpin", false)
-- Extra 11, 12, 17, 18
sWorld.AddSlider("MapTransparency", "MapTransparency", 0, 0.9, 0, 2, "", applyMapTransparency)
sWorld.AddSlider("CustomGravityVal", "CustomGravityVal", 0, 300, 196.2, 1)
sWorld.AddToggle("LootMagnetOn", "LootMagnetOn", false)
sWorld.AddToggle("DayNightCycleOn", "DayNightCycleOn", false)

-- Tab 3: Visuals & 10 Legend Features
local sHud = makeSection(pVis, "L", "SecHud")
sHud.AddToggle("Crosshair", "Crosshair", false)
sHud.AddToggle("FpsHud", "FpsHud", false)
sHud.AddSlider("CamFOV", "CamFOV", 50, 120, 70, 0, "°")
sHud.AddToggle("CamZoom", "CamZoom", true)
sHud.AddToggle("RainbowRGB", "RainbowRGB", false)
sHud.AddToggle("Earthquake", "Earthquake", false)
sHud.AddSlider("ShakePower", "ShakePower", 0.1, 2.0, 0.45, 2)
sHud.AddToggle("Chams", "Chams", false)
sHud.AddToggle("MotionBlur", "MotionBlur", true)
sHud.AddSlider("BlurPower", "BlurPower", 0.2, 4, 1.5, 1, "x")
sHud.AddDropdown("ResMode", "ResMode", { "Native", "16:9", "4:3", "21:9" }, 1, applyResolution)
sHud.AddSlider("ResScale", "ResScale", 50, 100, 100, 0, "%", applyResolution)
sHud.AddToggle("Scanlines", "Scanlines", false, applyResolution)
-- Extra 22, 23, 24, 25, 26
sHud.AddSlider("CrosshairScale", "CrosshairScale", 8, 40, 16, 0, "px")
sHud.AddToggle("FpsGraphHudOn", "FpsGraphHudOn", false)
sHud.AddSlider("ShakeFreq", "ShakeFreq", 1, 30, 12, 0, "hz")
sHud.AddSlider("ChamsAlpha", "ChamsAlpha", 0.05, 0.9, 0.35, 2)
sHud.AddSlider("ScanlineDensity", "ScanlineDensity", 0.1, 1.0, 0.86, 2, "", applyResolution)

local sLegend = makeSection(pVis, "R", "SecLegend")
sLegend.AddToggle("RadarOn", "RadarOn", true, function(v) RadarFrame.Visible = v end)
sLegend.AddToggle("TargetCardOn", "TargetCardOn", true, function(v) if not v then TargetCard.Visible = false end end)
sLegend.AddToggle("HitMarkerOn", "HitMarkerOn", true)
sLegend.AddButton("FreeCamTpBtn", "FreeCamTpBtn", teleportToFreeCam)
sLegend.AddButton("ZoomPulseBtn", "ZoomPulseBtn", function() zoomPulseTimer = 1.2 end)
sLegend.AddButton("PresetLegitBtn", "PresetLegitBtn", applyLegitPreset)
sLegend.AddButton("PresetRageBtn", "PresetRageBtn", applyRagePreset)
sLegend.AddToggle("SpoofHudOn", "SpoofHudOn", false)
sLegend.AddButton("SafeResetBtn", "SafeResetBtn", returnToSafezone)
sLegend.AddToggle("ObjScannerOn", "ObjScannerOn", false, updateObjectScanner)
sLegend.AddInput("ScanKeyword", "ScanKeyword", "chest,coin,key,drop")
sLegend.AddButton("PanicKillBtn", "PanicKillBtn", triggerPanicKillswitch)
-- Extra 19, 20, 21, 28
sLegend.AddSlider("RadarZoom", "RadarZoom", 1.0, 5.0, 2.2, 1, "x")
sLegend.AddToggle("TargetStatsExOn", "TargetStatsExOn", true)
sLegend.AddToggle("HitMarkerSoundOn", "HitMarkerSoundOn", false)
sLegend.AddButton("SaveSafezoneBtn", "SaveSafezoneBtn", saveCurrentSafezone)

-- Tab 4: Settings
local sSetMain = makeSection(pSet, "L", "SecMain")
sSetMain.AddDropdown("Language", "Language", { "한국어", "English" }, 1, function(val)
	if TEXT[val] then
		currentLang = val
		refreshTexts()
		notify(tr("MsgLang"))
	end
end)
local openCloseLine = sSetMain.AddLine(tr("OpenClose") .. "       [RSHIFT]")
sSetMain.AddToggle("DisableMoveOpen", "DisableMoveOpen", false)
sSetMain.AddToggle("AutoHop", "AutoHop", true)
sSetMain.AddToggle("AlertSound", "AlertSound", true)
sSetMain.AddInput("AdminKeywords", "AdminKeywords", "admin,mod,dev,owner,staff")
sSetMain.AddButton("CopyJobId", "CopyJobId", function() copyClipboard(tostring(game.JobId)) end)
sSetMain.AddButton("CopyJoinScript", "CopyJoinScript", function()
	copyClipboard(string.format('game:GetService("TeleportService"):TeleportToPlaceInstance(%d, "%s", game:GetService("Players").LocalPlayer)', game.PlaceId, game.JobId))
end)
sSetMain.AddButton("RejoinServer", "RejoinServer", function()
	TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)
sSetMain.AddButton("RejoinGame", "RejoinGame", function()
	TeleportService:Teleport(game.PlaceId, LocalPlayer)
end)
sSetMain.AddButton("HopNow", "HopNow", hopServerNow)
-- Extra 27, 29, 30
sSetMain.AddToggle("KeybindExpandOn", "KeybindExpandOn", false)
sSetMain.AddButton("AutoConfigBackupBtn", "AutoConfigBackupBtn", function()
	saveNamedConfig("snapshot_" .. tostring(os.time()))
end)
sSetMain.AddButton("FullStateResetBtn", "FullStateResetBtn", fullStateReset)
sSetMain.AddButton("Unload", "Unload", function()
	scriptActive = false
	windowVisible = false
	stopFly()
	setFreeCam(false)
	setXRayWalls(false)
	applyMapTransparency(0)
	updateAirWalk(false, nil)
	updateObjectScanner(false)
	cloneFolder:Destroy()
	Workspace.Gravity = defaultGravity
	Lighting.Ambient = origAmbient
	Lighting.Brightness = origBrightness
	Lighting.FogEnd = origFogEnd
	blurFx.Size = 0
	OverlayGui:Destroy()
	MainGui:Destroy()
end)

local sSetKey = makeSection(pSet, "L", "SecKeybinds")
sSetKey.AddToggle("KeybindInd", "KeybindInd", false, function(v)
	KeybindIndFrame.Visible = v
end)
sSetKey.AddSlider("KbPosX", "PosX", 0, 1, 0.5, 2, "", function(x)
	local py = Sliders.KbPosY and Sliders.KbPosY.Get() or 35
	KeybindIndFrame.Position = UDim2.new(x, 0, 0, py)
end)
sSetKey.AddSlider("KbPosY", "PosY", 0, 300, 35, 0, "", function(y)
	local px = Sliders.KbPosX and Sliders.KbPosX.Get() or 0.5
	KeybindIndFrame.Position = UDim2.new(px, 0, 0, y)
end)

local sSetWm = makeSection(pSet, "L", "SecWatermark")
sSetWm.AddToggle("WatermarkOn", "WatermarkOn", true, function(v)
	WatermarkFrame.Visible = v
end)
sSetWm.AddDropdown("WatermarkPos", "WatermarkPos", { "Custom", "TopLeft", "TopRight", "BottomLeft" }, 1, function(mode)
	if mode == "TopLeft" then
		WatermarkFrame.Position = UDim2.new(0, 10, 0, 10)
	elseif mode == "TopRight" then
		WatermarkFrame.Position = UDim2.new(1, -180, 0, 10)
	elseif mode == "BottomLeft" then
		WatermarkFrame.Position = UDim2.new(0, 10, 1, -36)
	else
		local cx = (Sliders.WmCustomX and Sliders.WmCustomX.Get() or 6) / 100
		local cy = (Sliders.WmCustomY and Sliders.WmCustomY.Get() or 1.1) / 100
		WatermarkFrame.Position = UDim2.new(cx, 0, cy, 0)
	end
end)
sSetWm.AddSlider("WmCustomX", "CustomX", 0, 90, 6, 1, "%", function(x)
	if Dropdowns.WatermarkPos and Dropdowns.WatermarkPos.Get() == "Custom" then
		local cy = (Sliders.WmCustomY and Sliders.WmCustomY.Get() or 1.1) / 100
		WatermarkFrame.Position = UDim2.new(x / 100, 0, cy, 0)
	end
end)
sSetWm.AddSlider("WmCustomY", "CustomY", 0, 90, 1.1, 1, "%", function(y)
	if Dropdowns.WatermarkPos and Dropdowns.WatermarkPos.Get() == "Custom" then
		local cx = (Sliders.WmCustomX and Sliders.WmCustomX.Get() or 6) / 100
		WatermarkFrame.Position = UDim2.new(cx, 0, y / 100, 0)
	end
end)

local sSetTheme = makeSection(pSet, "L", "SecTheme")
sSetTheme.AddDropdown("ThemePreset", "ThemePreset", { "Default", "Crimson", "Cobalt", "Emerald" }, 1, function()
	applyThemeColors()
end)

local sSetCfg = makeSection(pSet, "R", "SecConfig")
sSetCfg.AddInput("ConfigName", "ConfigName", "")
sSetCfg.AddDropdown("ConfigSelect", "ConfigSelect", getConfigList(), 1)
sSetCfg.AddGrid2x2(
	"BtnLoad", function()
		local sel = Dropdowns.ConfigSelect and Dropdowns.ConfigSelect.Get() or "none"
		loadNamedConfig(sel)
	end,
	"BtnSave", function()
		local nm = Inputs.ConfigName and Inputs.ConfigName.Get() or ""
		if nm == "" and Dropdowns.ConfigSelect then nm = Dropdowns.ConfigSelect.Get() end
		saveNamedConfig(nm)
	end,
	"BtnCreate", function()
		local nm = Inputs.ConfigName and Inputs.ConfigName.Get() or "cfg_1"
		saveNamedConfig(nm)
	end,
	"BtnDelete", function()
		local sel = Dropdowns.ConfigSelect and Dropdowns.ConfigSelect.Get() or "none"
		deleteNamedConfig(sel)
	end
)

local sSetCred = makeSection(pSet, "R", "SecCredits")
sSetCred.AddLine("Owners/Developers")
sSetCred.AddLine("  xz#1111")
sSetCred.AddLine("  goof#1000")
sSetCred.AddLine("Helpers")
sSetCred.AddLine("  encode#9999")
sSetCred.AddLine("  Vault#5434")

-------------------------------------------------------------------------
-- 8. TEXT & COLOR SYNCHRONIZATION
-------------------------------------------------------------------------
applyThemeColors = function()
	local acc = getAccent()
	OuterWin.BorderColor3 = acc
	WatermarkFrame.BorderColor3 = acc
	KeybindIndFrame.BorderColor3 = acc
	RadarFrame.BorderColor3 = acc
	TargetCard.BorderColor3 = acc
	fovStroke.Color = acc
	chH.BackgroundColor3 = acc
	chV.BackgroundColor3 = acc
	setActiveTab(currentTabKey)
end

refreshTexts = function()
	DragBar.Text = "  " .. tr("AppTitle")
	wmLabel.Text = tr("AppTitle") .. " [" .. currentLang .. "]"
	openCloseLine.Text = tr("OpenClose") .. "       [RSHIFT]"

	for _, t in ipairs(allTabs) do
		t.Btn.Text = tr(t.Key)
	end

	sComb.SetTitle("SecCombat")
	sEsp.SetTitle("SecEsp")
	sMove.SetTitle("SecMove")
	sWorld.SetTitle("SecWorld")
	sHud.SetTitle("SecHud")
	sLegend.SetTitle("SecLegend")
	sSetMain.SetTitle("SecMain")
	sSetKey.SetTitle("SecKeybinds")
	sSetWm.SetTitle("SecWatermark")
	sSetTheme.SetTitle("SecTheme")
	sSetCfg.SetTitle("SecConfig")
	sSetCred.SetTitle("SecCredits")

	local tKeys: {[string]: string} = {
		TeamCheck = "TeamCheck", Aimbot = "Aimbot", TriggerBot = "TriggerBot", SilentAim = "SilentAim", StickyLock = "StickyLock",
		Prediction = "Prediction", SilentWallCheck = "SilentWallCheck", HitboxExpand = "HitboxExpand",
		AutoFire = "AutoFire", ShowSilentLine = "ShowSilentLine", ShowFOV = "ShowFOV",
		KillFeedOn = "KillFeedOn", HeadPriorityOn = "HeadPriorityOn", RespawnAlertOn = "RespawnAlertOn",
		RecoilCompOn = "RecoilCompOn", AutoWeaponSwitchOn = "AutoWeaponSwitchOn",
		TargetNPC = "TargetNPC", ESPEnabled = "ESPEnabled", ESPBox = "ESPBox", ESPCorner = "ESPCorner",
		ESPName = "ESPName", ESPHealth = "ESPHealth", ESPSkeleton = "ESPSkeleton",
		ESPSnapline = "ESPSnapline", ESPOffscreen = "ESPOffscreen",
		ESPSkeletonLine = "ESPSkeletonLine", ESPTracerOn = "ESPTracerOn",
		Fly = "Fly", NoClip = "NoClip", InfJump = "InfJump", ClickTP = "ClickTP", DashBoost = "DashBoost", SpeedHack = "SpeedHack",
		JumpHack = "JumpHack", SpiderClimb = "SpiderClimb", AirWalk = "AirWalk", AutoBhop = "AutoBhop",
		AntiVoid = "AntiVoid", OrbitTarget = "OrbitTarget", Spinbot = "Spinbot",
		JumpBoostPadOn = "JumpBoostPadOn", SpeedRampOn = "SpeedRampOn", FloatModeOn = "FloatModeOn", FallBrakeOn = "FallBrakeOn",
		MagnetPull = "MagnetPull", FreeCam = "FreeCam", LowGravity = "LowGravity", RainbowTrail = "RainbowTrail",
		ClickExplode = "ClickExplode", XRayWalls = "XRayWalls", FullBright = "FullBright",
		NoFog = "NoFog", CineSpin = "CineSpin", LootMagnetOn = "LootMagnetOn", DayNightCycleOn = "DayNightCycleOn",
		Crosshair = "Crosshair", FpsHud = "FpsHud", CamZoom = "CamZoom", RainbowRGB = "RainbowRGB",
		Earthquake = "Earthquake", Chams = "Chams", MotionBlur = "MotionBlur", Scanlines = "Scanlines",
		FpsGraphHudOn = "FpsGraphHudOn", TargetStatsExOn = "TargetStatsExOn", HitMarkerSoundOn = "HitMarkerSoundOn",
		KeybindExpandOn = "KeybindExpandOn",
		RadarOn = "RadarOn", TargetCardOn = "TargetCardOn", HitMarkerOn = "HitMarkerOn", SpoofHudOn = "SpoofHudOn",
		ObjScannerOn = "ObjScannerOn", DisableMoveOpen = "DisableMoveOpen", AutoHop = "AutoHop",
		AlertSound = "AlertSound", KeybindInd = "KeybindInd", WatermarkOn = "WatermarkOn",
	}
	for id, k in pairs(tKeys) do
		if Toggles[id] then Toggles[id].SetText(tr(k)) end
	end

	local sKeys: {[string]: string} = {
		TriggerDelay = "TriggerDelay", HitboxSize = "HitboxSize", FOVRadius = "FOVRadius", AimSmooth = "AimSmooth",
		MaxTargetDist = "MaxTargetDist",
		FlySpeed = "FlySpeed", DashPower = "DashPower", WalkSpeed = "WalkSpeed",
		JumpPower = "JumpPower", OrbitRadius = "OrbitRadius", SpinSpeed = "SpinSpeed",
		CharScale = "CharScale", TimeHour = "TimeHour", CamFOV = "CamFOV",
		MapTransparency = "MapTransparency", CustomGravityVal = "CustomGravityVal",
		ShakePower = "ShakePower", BlurPower = "BlurPower", ResScale = "ResScale",
		CrosshairScale = "CrosshairScale", ShakeFreq = "ShakeFreq", ChamsAlpha = "ChamsAlpha",
		ScanlineDensity = "ScanlineDensity", RadarZoom = "RadarZoom",
		KbPosX = "PosX", KbPosY = "PosY", WmCustomX = "CustomX", WmCustomY = "CustomY",
	}
	for id, k in pairs(sKeys) do
		if Sliders[id] then Sliders[id].SetText(tr(k)) end
	end

	local bKeys: {[string]: string} = {
		GhostClones = "GhostClones", FreeCamTpBtn = "FreeCamTpBtn", ZoomPulseBtn = "ZoomPulseBtn",
		PresetLegitBtn = "PresetLegitBtn", PresetRageBtn = "PresetRageBtn", SafeResetBtn = "SafeResetBtn",
		SaveWaypointBtn = "SaveWaypointBtn", TpWaypointBtn = "TpWaypointBtn", TimeRewindBtn = "TimeRewindBtn",
		SaveSafezoneBtn = "SaveSafezoneBtn", AutoConfigBackupBtn = "AutoConfigBackupBtn", FullStateResetBtn = "FullStateResetBtn",
		PanicKillBtn = "PanicKillBtn", CopyJobId = "CopyJobId", CopyJoinScript = "CopyJoinScript",
		RejoinServer = "RejoinServer", RejoinGame = "RejoinGame", HopNow = "HopNow", Unload = "Unload",
	}
	for id, k in pairs(bKeys) do
		if Buttons[id] then Buttons[id].SetText(tr(k)) end
	end

	if Dropdowns.Language then Dropdowns.Language.SetText(tr("Language")) end
	if Dropdowns.AimPart then Dropdowns.AimPart.SetText(tr("AimPart")) end
	if Dropdowns.ResMode then Dropdowns.ResMode.SetText(tr("ResMode")) end
	if Dropdowns.WatermarkPos then Dropdowns.WatermarkPos.SetText(tr("WatermarkPos")) end
	if Dropdowns.ThemePreset then Dropdowns.ThemePreset.SetText(tr("ThemePreset")) end
	if Dropdowns.ConfigSelect then Dropdowns.ConfigSelect.SetText(tr("ConfigSelect")) end
	if Inputs.AdminKeywords then Inputs.AdminKeywords.SetText(tr("AdminKeywords")) end
	if Inputs.ScanKeyword then Inputs.ScanKeyword.SetText(tr("ScanKeyword")) end
	if Inputs.ConfigName then Inputs.ConfigName.SetText(tr("ConfigName")) end
end

refreshTexts()
applyThemeColors()
WatermarkFrame.Visible = true
RadarFrame.Visible = true

-------------------------------------------------------------------------
-- 9. INPUTS & RUNTIME LOOP
-------------------------------------------------------------------------
UserInputService.JumpRequest:Connect(function()
	if not scriptActive then return end
	if Toggles.InfJump and Toggles.InfJump.Get() then
		local ch = LocalPlayer.Character
		local h = ch and ch:FindFirstChildOfClass("Humanoid")
		if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
	if Toggles.JumpBoostPadOn and Toggles.JumpBoostPadOn.Get() then
		local ch = LocalPlayer.Character
		local rt = ch and ch:FindFirstChild("HumanoidRootPart")
		if rt and rt:IsA("BasePart") then
			rt.AssemblyLinearVelocity = Vector3.new(rt.AssemblyLinearVelocity.X, 75, rt.AssemblyLinearVelocity.Z)
		end
	end
end)

Mouse.Button1Down:Connect(function()
	if not scriptActive then return end
	local hit = Mouse.Hit
	if not hit then return end
	if (Toggles.ClickTP and Toggles.ClickTP.Get()) and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
		local ch = LocalPlayer.Character
		local rt = ch and ch:FindFirstChild("HumanoidRootPart")
		if rt and rt:IsA("BasePart") then
			rt.CFrame = CFrame.new(hit.Position + Vector3.new(0, 3.2, 0))
		end
	elseif (Toggles.ClickExplode and Toggles.ClickExplode.Get()) and (UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)) then
		local ex = Instance.new("Explosion")
		ex.Position = hit.Position
		ex.BlastRadius = 14
		ex.BlastPressure = 0
		ex.Parent = Workspace
	end
end)

UserInputService.InputBegan:Connect(function(inp, gp)
	if not scriptActive then return end
	if inp.KeyCode == Enum.KeyCode.RightShift and UserInputService:GetFocusedTextBox() == nil then
		windowVisible = not windowVisible
		OuterWin.Visible = windowVisible
		return
	end
	if inp.KeyCode == Enum.KeyCode.End and UserInputService:GetFocusedTextBox() == nil then
		triggerPanicKillswitch()
		return
	end
	if gp then return end

	if inp.KeyCode == Enum.KeyCode.F and Toggles.Fly then
		Toggles.Fly.Set(not Toggles.Fly.Get())
		if not Toggles.Fly.Get() then stopFly() end
	elseif inp.KeyCode == Enum.KeyCode.N and Toggles.NoClip then
		Toggles.NoClip.Set(not Toggles.NoClip.Get())
	elseif inp.KeyCode == Enum.KeyCode.V and Toggles.FreeCam then
		Toggles.FreeCam.Set(not Toggles.FreeCam.Get())
	elseif inp.KeyCode == Enum.KeyCode.Q and (Toggles.DashBoost and Toggles.DashBoost.Get()) and not (Toggles.FreeCam and Toggles.FreeCam.Get()) then
		local ch = LocalPlayer.Character
		local rt = ch and ch:FindFirstChild("HumanoidRootPart")
		if rt and rt:IsA("BasePart") then
			local pow = Sliders.DashPower and Sliders.DashPower.Get() or 95
			rt.AssemblyLinearVelocity = Camera.CFrame.LookVector * pow + Vector3.new(0, 18, 0)
		end
	end
end)

RunService.RenderStepped:Connect(function(dt: number)
	if not scriptActive then return end
	updateBlur(dt)
	autoFireCool = math.max(0, autoFireCool - dt)
	triggerFireCool = math.max(0, triggerFireCool - dt)

	if Toggles.DayNightCycleOn and Toggles.DayNightCycleOn.Get() then
		Lighting.ClockTime = (Lighting.ClockTime + dt * 0.4) % 24
	end

	local acc = getAccent()
	if Toggles.RainbowRGB and Toggles.RainbowRGB.Get() then
		rgbHue = (rgbHue + dt * 0.25) % 1
		acc = Color3.fromHSV(rgbHue, 0.85, 1)
		OuterWin.BorderColor3 = acc
		WatermarkFrame.BorderColor3 = acc
		KeybindIndFrame.BorderColor3 = acc
		RadarFrame.BorderColor3 = acc
		TargetCard.BorderColor3 = acc
	end

	if KeybindIndFrame.Visible then
		local lines: {string} = {}
		if Toggles.Fly and Toggles.Fly.Get() then table.insert(lines, "[F] Fly") end
		if Toggles.NoClip and Toggles.NoClip.Get() then table.insert(lines, "[N] NoClip") end
		if Toggles.TriggerBot and Toggles.TriggerBot.Get() then table.insert(lines, "[AUTO] TriggerBot") end
		if Toggles.FreeCam and Toggles.FreeCam.Get() then table.insert(lines, "[V] FreeCam") end
		if Toggles.DashBoost and Toggles.DashBoost.Get() then table.insert(lines, "[Q] Dash") end
		if Toggles.CamZoom and Toggles.CamZoom.Get() then table.insert(lines, "[C] Zoom") end
		if Toggles.Aimbot and Toggles.Aimbot.Get() then table.insert(lines, "[RMB] Aimbot") end
		if Toggles.KeybindExpandOn and Toggles.KeybindExpandOn.Get() then
			table.insert(lines, "[Ctrl+Click] ClickTP")
			table.insert(lines, "[Alt+Click] Explode")
		end
		table.insert(lines, "[End] Panic")
		kbBody.Text = table.concat(lines, "\n")
	end

	local ch = LocalPlayer.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	local root = ch and (ch:FindFirstChild("HumanoidRootPart") :: BasePart?)

	if root then
		historyTimer += dt
		if historyTimer >= 0.25 then
			historyTimer = 0
			table.insert(positionHistory, 1, root.Position)
			while #positionHistory > 20 do
				table.remove(positionHistory)
			end
		end
	end

	if windowVisible and (Toggles.DisableMoveOpen and Toggles.DisableMoveOpen.Get()) and hum then
		hum.WalkSpeed = 0
	end

	local zoomOn = Toggles.CamZoom and Toggles.CamZoom.Get()
	local zoomHeld = zoomOn and UserInputService:IsKeyDown(Enum.KeyCode.C)
	local baseFov = Sliders.CamFOV and Sliders.CamFOV.Get() or 70
	if zoomPulseTimer > 0 then
		zoomPulseTimer = math.max(0, zoomPulseTimer - dt)
		local pulseWave = math.sin((zoomPulseTimer / 1.2) * math.pi)
		Camera.FieldOfView = baseFov - pulseWave * 32
	else
		Camera.FieldOfView = zoomHeld and 22 or baseFov
	end

	if Toggles.Earthquake and Toggles.Earthquake.Get() then
		local pwr = Sliders.ShakePower and Sliders.ShakePower.Get() or 0.45
		local freq = Sliders.ShakeFreq and Sliders.ShakeFreq.Get() or 12
		local wave = math.sin(os.clock() * freq * math.pi * 2)
		local shake = Vector3.new((math.random() - 0.5) * pwr * wave, (math.random() - 0.5) * pwr, (math.random() - 0.5) * pwr * wave)
		Camera.CFrame = Camera.CFrame * CFrame.new(shake)
	end

	local freeCamOn = Toggles.FreeCam and Toggles.FreeCam.Get()
	local flySpeed = Sliders.FlySpeed and Sliders.FlySpeed.Get() or 65
	if freeCamOn and freeCamPos then
		local delta = UserInputService:GetMouseDelta()
		local pitch, yaw, _ = Camera.CFrame:ToEulerAnglesYXZ()
		yaw -= delta.X * 0.003
		pitch = math.clamp(pitch - delta.Y * 0.003, -1.45, 1.45)
		local rot = CFrame.fromEulerAnglesYXZ(pitch, yaw, 0)
		local mv = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then mv += rot.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then mv -= rot.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then mv += rot.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then mv -= rot.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.E) or UserInputService:IsKeyDown(Enum.KeyCode.Space) then mv += Vector3.yAxis end
		if UserInputService:IsKeyDown(Enum.KeyCode.Q) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then mv -= Vector3.yAxis end
		if mv.Magnitude > 0 then
			freeCamPos += mv.Unit * (flySpeed * dt)
		end
		Camera.CFrame = CFrame.new(freeCamPos) * rot
	end

	FpsLabel.Visible = Toggles.FpsHud and Toggles.FpsHud.Get() or false
	if FpsLabel.Visible then
		local fps = math.floor(1 / math.max(dt, 1e-4) + 0.5)
		local ping = 0
		pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
		local extraTxt = ""
		if Toggles.FpsGraphHudOn and Toggles.FpsGraphHudOn.Get() then
			extraTxt = string.format(" | DT: %.1fms", dt * 1000)
		end
		if Toggles.SpoofHudOn and Toggles.SpoofHudOn.Get() then
			FpsLabel.Text = string.format(" [DEV] FPS: %d | PING: 12ms%s | %s ", fps, extraTxt, currentLang)
		else
			FpsLabel.Text = string.format(" FPS: %d | PING: %dms%s ", fps, ping, extraTxt)
		end
	end

	local chOn = Toggles.Crosshair and Toggles.Crosshair.Get() or false
	local chLen = Sliders.CrosshairScale and Sliders.CrosshairScale.Get() or 16
	chH.Visible = chOn
	chV.Visible = chOn
	chH.Size = UDim2.fromOffset(chLen, 2)
	chV.Size = UDim2.fromOffset(2, chLen)
	chH.BackgroundColor3 = acc
	chV.BackgroundColor3 = acc

	local fovRadius = Sliders.FOVRadius and Sliders.FOVRadius.Get() or 150
	FOVRing.Visible = Toggles.ShowFOV and Toggles.ShowFOV.Get() or false
	FOVRing.Size = UDim2.fromOffset(fovRadius * 2, fovRadius * 2)
	fovStroke.Color = acc

	if ch then
		hookCharacterTools(ch)
		tryAutoSwitchTool(ch)
	end

	updateTrail(Toggles.RainbowTrail and Toggles.RainbowTrail.Get() or false, root)
	updateAirWalk(Toggles.AirWalk and Toggles.AirWalk.Get() or false, root)

	if hum and not (windowVisible and (Toggles.DisableMoveOpen and Toggles.DisableMoveOpen.Get())) then
		if hum.MoveDirection.Magnitude > 0.1 then
			moveRampTime += dt
		else
			moveRampTime = 0
		end
		if Toggles.SpeedHack and Toggles.SpeedHack.Get() then
			local baseSpd = Sliders.WalkSpeed and Sliders.WalkSpeed.Get() or 36
			if Toggles.SpeedRampOn and Toggles.SpeedRampOn.Get() then
				baseSpd += math.min(moveRampTime * 8, 45)
			end
			hum.WalkSpeed = baseSpd
		end
		if Toggles.JumpHack and Toggles.JumpHack.Get() then
			hum.UseJumpPower = true
			hum.JumpPower = Sliders.JumpPower and Sliders.JumpPower.Get() or 80
		end
		if (Toggles.AutoBhop and Toggles.AutoBhop.Get()) and hum.FloorMaterial ~= Enum.Material.Air and hum.MoveDirection.Magnitude > 0.1 then
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end

	local flyOn = Toggles.Fly and Toggles.Fly.Get() or false
	if root and not freeCamOn then
		if Toggles.FloatModeOn and Toggles.FloatModeOn.Get() then
			root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z)
		end
		if (Toggles.FallBrakeOn and Toggles.FallBrakeOn.Get()) and root.AssemblyLinearVelocity.Y < -45 then
			root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, -22, root.AssemblyLinearVelocity.Z)
		end
		if hum and hum.FloorMaterial ~= Enum.Material.Air and root.Position.Y > -40 then
			lastSafePos = root.Position
		elseif (Toggles.AntiVoid and Toggles.AntiVoid.Get()) and root.Position.Y < -110 and lastSafePos then
			root.AssemblyLinearVelocity = Vector3.zero
			root.CFrame = CFrame.new(lastSafePos + Vector3.new(0, 5, 0))
		end

		if (Toggles.SpiderClimb and Toggles.SpiderClimb.Get()) and hum and hum.MoveDirection.Magnitude > 0.1 then
			local wp = RaycastParams.new()
			wp.FilterType = Enum.RaycastFilterType.Exclude
			wp.FilterDescendantsInstances = {ch :: Instance}
			local wHit = Workspace:Raycast(root.Position, root.CFrame.LookVector * 3.2, wp)
			if wHit then
				root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 34, root.AssemblyLinearVelocity.Z)
			end
		end

		if (Toggles.NoClip and Toggles.NoClip.Get()) and ch then
			for _, d in ipairs(ch:GetDescendants()) do
				if d:IsA("BasePart") then d.CanCollide = false end
			end
		end
		if (Toggles.Spinbot and Toggles.Spinbot.Get()) and not flyOn then
			local spSpd = Sliders.SpinSpeed and Sliders.SpinSpeed.Get() or 25
			spinAngle += dt * spSpd
			root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, spinAngle, 0)
		end
		if flyOn then
			ensureFly(root)
			local mv = Vector3.zero
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then mv += Camera.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then mv -= Camera.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then mv += Camera.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then mv -= Camera.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) or UserInputService:IsKeyDown(Enum.KeyCode.E) then mv += Vector3.yAxis end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.Q) then mv -= Vector3.yAxis end
			if flyBV then flyBV.Velocity = mv.Magnitude > 0 and (mv.Unit * flySpeed) or Vector3.zero end
			if flyBG then flyBG.CFrame = Camera.CFrame end
		end
	end

	type Tgt = {id: string, name: string, model: Model, hum: Humanoid, root: BasePart, head: BasePart?, isPlayer: boolean}
	local targets: {Tgt} = {}
	local maxDist = Sliders.MaxTargetDist and Sliders.MaxTargetDist.Get() or 600
	local originPos = root and root.Position or Camera.CFrame.Position
	local currentIds: {[string]: boolean} = {}

	for _, pl in ipairs(Players:GetPlayers()) do
		if pl ~= LocalPlayer and pl.Character and not isTeammate(pl) then
			local m = pl.Character
			local h = m:FindFirstChildOfClass("Humanoid")
			local r = m:FindFirstChild("HumanoidRootPart")
			local hd = m:FindFirstChild("Head")
			if h and h.Health > 0 and r and r:IsA("BasePart") and (r.Position - originPos).Magnitude <= maxDist then
				local tid = "p_" .. pl.UserId
				currentIds[tid] = true
				if (Toggles.RespawnAlertOn and Toggles.RespawnAlertOn.Get()) and not knownTargetIds[tid] then
					notify("Respawn: " .. pl.DisplayName)
				end
				knownTargetIds[tid] = true
				table.insert(targets, {id = tid, name = pl.DisplayName, model = m, hum = h, root = r, head = (hd and hd:IsA("BasePart")) and hd or nil, isPlayer = true})
			end
		end
	end
	if Toggles.TargetNPC and Toggles.TargetNPC.Get() then
		for _, obj in ipairs(Workspace:GetChildren()) do
			if obj:IsA("Model") and obj ~= ch and not Players:GetPlayerFromCharacter(obj) then
				local h = obj:FindFirstChildOfClass("Humanoid")
				local r = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
				local hd = obj:FindFirstChild("Head")
				if h and h.Health > 0 and r and r:IsA("BasePart") and (r.Position - originPos).Magnitude <= maxDist then
					local tid = "n_" .. obj:GetDebugId()
					currentIds[tid] = true
					table.insert(targets, {id = tid, name = obj.Name, model = obj, hum = h, root = r, head = (hd and hd:IsA("BasePart")) and hd or nil, isPlayer = false})
				end
			end
		end
	end

	for tid in pairs(knownTargetIds) do
		if not currentIds[tid] then
			knownTargetIds[tid] = nil
			if Toggles.KillFeedOn and Toggles.KillFeedOn.Get() then
				pushKillFeed("Down / Out: " .. tid)
			end
		end
	end

	local vpSize = Camera.ViewportSize
	local center = Vector2.new(vpSize.X * 0.5, vpSize.Y * 0.5)
	local aimBoneMode = Dropdowns.AimPart and Dropdowns.AimPart.Get() or "Head"
	local stickyOn = Toggles.StickyLock and Toggles.StickyLock.Get() or false
	local rmbHeld = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	local triggerOn = Toggles.TriggerBot and Toggles.TriggerBot.Get() or false

	local function resolveAimPart(t: Tgt): BasePart
		if triggerOn or (Toggles.HeadPriorityOn and Toggles.HeadPriorityOn.Get()) then
			return t.head or t.root
		end
		if aimBoneMode == "HumanoidRootPart" then
			return t.root
		elseif aimBoneMode == "Closest" and t.head then
			local vH = Camera:WorldToViewportPoint(t.head.Position)
			local vR = Camera:WorldToViewportPoint(t.root.Position)
			local dH = (Vector2.new(vH.X, vH.Y) - center).Magnitude
			local dR = (Vector2.new(vR.X, vR.Y) - center).Magnitude
			return dH <= dR and t.head or t.root
		end
		return t.head or t.root
	end

	local bestPart: BasePart? = nil
	local bestTgt: Tgt? = nil
	local bestDist = fovRadius
	local hbExpand = Toggles.HitboxExpand and Toggles.HitboxExpand.Get() or false
	local hbSize = Sliders.HitboxSize and Sliders.HitboxSize.Get() or 4
	local wallChk = Toggles.SilentWallCheck and Toggles.SilentWallCheck.Get() or false

	for _, t in ipairs(targets) do
		applyHitbox(t.head, hbExpand, hbSize)
		local cand = resolveAimPart(t)
		local vp, onSc = Camera:WorldToViewportPoint(cand.Position)
		if onSc and vp.Z > 0 then
			local screenDist = (Vector2.new(vp.X, vp.Y) - center).Magnitude
			local canLock = (screenDist <= bestDist) or (stickyOn and rmbHeld and stickyTargetId == t.id)
			if canLock then
				if (not wallChk) or hasLineOfSight(Camera.CFrame.Position, cand, t.model) then
					if stickyOn and rmbHeld and stickyTargetId == t.id then
						bestDist = -1
					else
						bestDist = screenDist
					end
					bestPart = cand
					bestTgt = t
				end
			end
		end
	end

	if rmbHeld and bestTgt then
		stickyTargetId = bestTgt.id
	elseif not rmbHeld then
		stickyTargetId = nil
	end

	local aimbotOn = Toggles.Aimbot and Toggles.Aimbot.Get() or false
	local silentOn = Toggles.SilentAim and Toggles.SilentAim.Get() or false
	local aimSmooth = Sliders.AimSmooth and Sliders.AimSmooth.Get() or 0.35
	local triggerDelay = Sliders.TriggerDelay and Sliders.TriggerDelay.Get() or 0.08

	if bestPart and bestTgt then
		if lastHitId ~= bestTgt.id then
			lastHitId = bestTgt.id
			playHitSound()
		end
		local aimPoint = getPredictedPos(bestPart)
		if silentOn or triggerOn or (aimbotOn and rmbHeld) then
			silentTargetPart = bestPart
			silentAimPos = aimPoint
		else
			silentTargetPart = nil
			silentAimPos = nil
		end

		if (aimbotOn and rmbHeld or triggerOn) and not freeCamOn then
			local goal = CFrame.lookAt(Camera.CFrame.Position, aimPoint)
			local alpha = triggerOn and math.clamp(math.max(aimSmooth, 0.65), 0.05, 1) or math.clamp(aimSmooth, 0.05, 1)
			Camera.CFrame = Camera.CFrame:Lerp(goal, alpha)
		end

		if triggerOn and triggerFireCool <= 0 and ch then
			local headPart = bestTgt.head or bestPart
			local hVp, hOn = Camera:WorldToViewportPoint(headPart.Position)
			if hOn and hVp.Z > 0 and (Vector2.new(hVp.X, hVp.Y) - center).Magnitude <= math.max(fovRadius, 60) then
				local tool = currentTool or ch:FindFirstChildOfClass("Tool")
				if tool then
					triggerFireCool = triggerDelay
					tryFireTool(tool)
				end
			end
		end

		if (Toggles.AutoFire and Toggles.AutoFire.Get()) and autoFireCool <= 0 and silentAimPos and ch then
			local tool = currentTool or ch:FindFirstChildOfClass("Tool")
			if tool then
				autoFireCool = 0.12
				tryFireTool(tool)
			end
		end

		if Toggles.TargetCardOn and Toggles.TargetCardOn.Get() then
			TargetCard.Visible = true
			local dMeters = math.floor((bestTgt.root.Position - (root and root.Position or Camera.CFrame.Position)).Magnitude + 0.5)
			local toolObj = bestTgt.model:FindFirstChildOfClass("Tool")
			local toolTxt = toolObj and toolObj.Name or "None"
			tcName.Text = string.format("%s [%dm]", bestTgt.name, dMeters)
			if Toggles.TargetStatsExOn and Toggles.TargetStatsExOn.Get() then
				tcDetail.Text = string.format("HP: %d/%d | SPD: %.0f | %s", math.floor(bestTgt.hum.Health), math.floor(bestTgt.hum.MaxHealth), bestTgt.hum.WalkSpeed, toolTxt)
			else
				tcDetail.Text = string.format("HP: %d/%d | Gear: %s", math.floor(bestTgt.hum.Health), math.floor(bestTgt.hum.MaxHealth), toolTxt)
			end
			local hpRatio = math.clamp(bestTgt.hum.Health / math.max(bestTgt.hum.MaxHealth, 1), 0, 1)
			tcHpFill.Size = UDim2.fromScale(hpRatio, 1)
			tcHpFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - hpRatio), 220 * hpRatio, 80)
		else
			TargetCard.Visible = false
		end

		if (Toggles.HitMarkerOn and Toggles.HitMarkerOn.Get()) and (silentOn or triggerOn or rmbHeld) then
			local hVp, hOn = Camera:WorldToViewportPoint(bestPart.Position)
			if hOn and hVp.Z > 0 then
				HitMarkerFrame.Visible = true
				HitMarkerFrame.Position = UDim2.fromOffset(hVp.X, hVp.Y)
				hmDiag1.BackgroundColor3 = triggerOn and SILENT_COL or (rmbHeld and acc or SILENT_COL)
				hmDiag2.BackgroundColor3 = triggerOn and SILENT_COL or (rmbHeld and acc or SILENT_COL)
			else
				HitMarkerFrame.Visible = false
			end
		else
			HitMarkerFrame.Visible = false
		end
	else
		lastHitId = nil
		silentTargetPart = nil
		silentAimPos = nil
		TargetCard.Visible = false
		HitMarkerFrame.Visible = false
	end

	if (Toggles.CineSpin and Toggles.CineSpin.Get()) and root and not freeCamOn then
		cineAngle += dt * 1.2
		local camPos = root.Position + Vector3.new(math.cos(cineAngle) * 12, 5, math.sin(cineAngle) * 12)
		Camera.CFrame = CFrame.lookAt(camPos, root.Position + Vector3.new(0, 1.5, 0))
	end

	if (Toggles.OrbitTarget and Toggles.OrbitTarget.Get()) and bestTgt and root and not freeCamOn then
		local orbRad = Sliders.OrbitRadius and Sliders.OrbitRadius.Get() or 8
		orbitAngle += dt * 6
		local offset = Vector3.new(math.cos(orbitAngle) * orbRad, 1.5, math.sin(orbitAngle) * orbRad)
		root.CFrame = CFrame.lookAt(bestTgt.root.Position + offset, bestTgt.root.Position)
	end

	if (Toggles.MagnetPull and Toggles.MagnetPull.Get()) and root then
		local pullPos = root.Position + root.CFrame.LookVector * 8 + Vector3.new(0, 1, 0)
		for _, t in ipairs(targets) do
			if not t.isPlayer and not t.root.Anchored then
				local diff = pullPos - t.root.Position
				if diff.Magnitude < 90 then
					t.root.AssemblyLinearVelocity = diff * 5
				end
			end
		end
	end

	if (Toggles.LootMagnetOn and Toggles.LootMagnetOn.Get()) and root then
		local kw = string.lower(Inputs.ScanKeyword and Inputs.ScanKeyword.Get() or "coin")
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if obj:IsA("BasePart") and not obj.Anchored and string.find(string.lower(obj.Name), kw, 1, true) then
				if (obj.Position - root.Position).Magnitude < 65 then
					obj.CFrame = CFrame.new(root.Position + Vector3.new(0, 1.5, 0))
				end
			end
		end
	end

	local showLine = Toggles.ShowSilentLine and Toggles.ShowSilentLine.Get() or false
	if silentTargetPart and (silentOn or triggerOn or rmbHeld) and showLine then
		local hVp, hOn = Camera:WorldToViewportPoint(silentTargetPart.Position)
		if hOn and hVp.Z > 0 then
			local endScreen = Vector2.new(hVp.X, hVp.Y)
			local dVec = endScreen - center
			silentLine.Visible = true
			silentLine.BackgroundColor3 = triggerOn and SILENT_COL or (rmbHeld and acc or SILENT_COL)
			silentLine.Size = UDim2.fromOffset(dVec.Magnitude, 1.5)
			silentLine.Position = UDim2.fromOffset((center.X + endScreen.X) * 0.5, (center.Y + endScreen.Y) * 0.5)
			silentLine.Rotation = math.deg(math.atan2(dVec.Y, dVec.X))
		else
			silentLine.Visible = false
		end
	else
		silentLine.Visible = false
	end

	local seen: {[string]: boolean} = {}
	local origin = root and root.Position or Camera.CFrame.Position
	local botCenter = Vector2.new(vpSize.X * 0.5, vpSize.Y)
	local chamsOn = Toggles.Chams and Toggles.Chams.Get() or false
	local espOn = Toggles.ESPEnabled and Toggles.ESPEnabled.Get() or false
	local cornerMode = Toggles.ESPCorner and Toggles.ESPCorner.Get() or false
	local offscreenOn = Toggles.ESPOffscreen and Toggles.ESPOffscreen.Get() or false
	local radarOn = Toggles.RadarOn and Toggles.RadarOn.Get() or false
	local radarZoom = Sliders.RadarZoom and Sliders.RadarZoom.Get() or 2.2
	local camFlatYaw = math.atan2(-Camera.CFrame.LookVector.X, -Camera.CFrame.LookVector.Z)

	for _, t in ipairs(targets) do
		seen[t.id] = true
		applyChams(t.model, chamsOn, acc)

		local rDot = getRadarDot(t.id)
		if radarOn and root then
			local rel = t.root.Position - root.Position
			local cosA = math.cos(-camFlatYaw)
			local sinA = math.sin(-camFlatYaw)
			local rx = (rel.X * cosA - rel.Z * sinA) / radarZoom
			local rz = (rel.X * sinA + rel.Z * cosA) / radarZoom
			local clamped = Vector2.new(math.clamp(rx, -68, 68), math.clamp(rz, -68, 68))
			rDot.Visible = true
			rDot.Position = UDim2.fromOffset(75 + clamped.X, 75 + clamped.Y)
			rDot.BackgroundColor3 = (t == bestTgt) and SILENT_COL or acc
		else
			rDot.Visible = false
		end

		local it = getEsp(t.id)
		local vp, onSc = Camera:WorldToViewportPoint(t.root.Position)
		if espOn and onSc and vp.Z > 0 then
			it.Arrow.Visible = false
			local top = Camera:WorldToViewportPoint(t.root.Position + Vector3.new(0, 3, 0))
			local bot = Camera:WorldToViewportPoint(t.root.Position - Vector3.new(0, 3.5, 0))
			local h = math.max(math.abs(bot.Y - top.Y), 14)
			local w = h * 0.55
			local x = vp.X - w * 0.5
			local y = math.min(top.Y, bot.Y)
			local dist = math.floor((t.root.Position - origin).Magnitude + 0.5)

			local col = acc
			if t == bestTgt then
				col = rmbHeld and acc or SILENT_COL
			end

			local boxVis = Toggles.ESPBox and Toggles.ESPBox.Get() or false
			if boxVis and not cornerMode then
				it.Box.Visible = true
				it.Box.Position = UDim2.fromOffset(x, y)
				it.Box.Size = UDim2.fromOffset(w, h)
				it.Stroke.Color = col
				for _, c in ipairs(it.Corners) do c.Visible = false end
			elseif boxVis and cornerMode then
				it.Box.Visible = false
				local cLen = math.max(math.floor(math.min(w, h) * 0.28), 4)
				local coords = {
					{x, y, cLen, 1.5}, {x, y, 1.5, cLen},
					{x + w - cLen, y, cLen, 1.5}, {x + w - 1.5, y, 1.5, cLen},
					{x, y + h - 1.5, cLen, 1.5}, {x, y + h - cLen, 1.5, cLen},
					{x + w - cLen, y + h - 1.5, cLen, 1.5}, {x + w - 1.5, y + h - cLen, 1.5, cLen},
				}
				for idx, c in ipairs(it.Corners) do
					local spec = coords[idx]
					c.Visible = true
					c.Position = UDim2.fromOffset(spec[1], spec[2])
					c.Size = UDim2.fromOffset(spec[3], spec[4])
					c.BackgroundColor3 = col
				end
			else
				it.Box.Visible = false
				for _, c in ipairs(it.Corners) do c.Visible = false end
			end

			it.Tag.Visible = Toggles.ESPName and Toggles.ESPName.Get() or false
			it.Tag.Text = string.format("%s [%dm | %dHP]", t.name, dist, math.floor(t.hum.Health))
			it.Tag.TextColor3 = col
			it.Tag.Size = UDim2.fromOffset(w + 70, 14)
			it.Tag.Position = UDim2.fromOffset(vp.X - (w + 70) * 0.5, y - 15)

			it.HpBg.Visible = Toggles.ESPHealth and Toggles.ESPHealth.Get() or false
			it.HpBg.Size = UDim2.fromOffset(4, h)
			it.HpBg.Position = UDim2.fromOffset(x - 6, y)
			local pct = math.clamp(t.hum.Health / math.max(t.hum.MaxHealth, 1), 0, 1)
			it.HpBar.Size = UDim2.fromScale(1, pct)
			it.HpBar.Position = UDim2.fromScale(0, 1 - pct)
			it.HpBar.BackgroundColor3 = Color3.fromRGB(255 * (1 - pct), 220 * pct, 80)

			it.Skel.Visible = Toggles.ESPSkeleton and Toggles.ESPSkeleton.Get() or false
			local headScreen = Vector2.new(vp.X, y)
			if t.head then
				local hP = Camera:WorldToViewportPoint(t.head.Position)
				headScreen = Vector2.new(hP.X, hP.Y)
			end
			it.Skel.Position = UDim2.fromOffset(headScreen.X, headScreen.Y)

			if Toggles.ESPSkeletonLine and Toggles.ESPSkeletonLine.Get() then
				local footScreen = Vector2.new(vp.X, y + h)
				local sDelta = footScreen - headScreen
				it.SkelLine.Visible = true
				it.SkelLine.Size = UDim2.fromOffset(1.5, sDelta.Magnitude)
				it.SkelLine.Position = UDim2.fromOffset((headScreen.X + footScreen.X) * 0.5, (headScreen.Y + footScreen.Y) * 0.5)
				it.SkelLine.Rotation = math.deg(math.atan2(sDelta.Y, sDelta.X)) - 90
				it.SkelLine.BackgroundColor3 = col
			else
				it.SkelLine.Visible = false
			end

			local showSnap = (Toggles.ESPSnapline and Toggles.ESPSnapline.Get()) or (Toggles.ESPTracerOn and Toggles.ESPTracerOn.Get())
			if showSnap then
				local endPt = Vector2.new(vp.X, y + h)
				local delta = endPt - botCenter
				it.Snap.Visible = true
				it.Snap.Size = UDim2.fromOffset(delta.Magnitude, 1.5)
				it.Snap.Position = UDim2.fromOffset((botCenter.X + endPt.X) * 0.5, (botCenter.Y + endPt.Y) * 0.5)
				it.Snap.Rotation = math.deg(math.atan2(delta.Y, delta.X))
				it.Snap.BackgroundColor3 = col
			else
				it.Snap.Visible = false
			end
		else
			hideEsp(it)
			if espOn and offscreenOn then
				local objSpace = Camera.CFrame:PointToObjectSpace(t.root.Position)
				local dir2D = Vector2.new(objSpace.X, -objSpace.Y)
				if dir2D.Magnitude > 0.01 then
					dir2D = dir2D.Unit
					local rad = math.min(vpSize.X, vpSize.Y) * 0.42
					local arrowPos = center + dir2D * rad
					it.Arrow.Visible = true
					it.Arrow.Position = UDim2.fromOffset(arrowPos.X, arrowPos.Y)
					it.Arrow.Rotation = math.deg(math.atan2(dir2D.Y, dir2D.X)) + 90
					it.Arrow.TextColor3 = acc
				end
			end
		end
	end

	for k, it in pairs(espMap) do
		if not seen[k] then hideEsp(it) end
	end
	for k, d in pairs(radarDots) do
		if not seen[k] then d.Visible = false end
	end
end)
