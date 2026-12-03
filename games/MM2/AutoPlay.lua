type VeyraChoice = string | { text: string, value: any?, dim: boolean?, description: string? }

type VeyraLabelRun = { text: string, color: Color3? }

type VeyraGridLayer = {
	image: string,
	rectOffset: Vector2?,
	rectSize: Vector2?,
	color: Color3?,
	scale: number?,
	pixel: boolean?,
}

type VeyraGridCard = {
	key: any,
	title: string,
	detail: string?,
	note: string?,
	image: (string | { VeyraGridLayer })?,
	dim: boolean?,
}

type VeyraPicked = { text: string, value: any, dim: boolean?, description: string? }

type VeyraWindowOptions = {
	id: string?,
	title: string?,
	subtitle: string?,
	folder: string?,
	key: string?,
	open: boolean?,
	settings: boolean?,
	theme: string?,
	typing: ("box" | "keys")?,
}

type VeyraControlOptions = {
	description: string?,
	id: string?,
	enabled: boolean?,
	reason: string?,
	visible: boolean?,
	color: Color3?,
	confirm: (boolean | string)?,
	min: number?,
	max: number?,
	step: number?,
	format: ((value: number) -> string)?,
	prefix: string?,
	suffix: string?,
	limit: number?,
	runs: { VeyraLabelRun }?,
	cardWidth: number?,
	search: boolean?,
	placeholder: string?,
	emptyText: string?,
	onHighlight: ((value: any, choice: VeyraPicked?) -> ())?,
	paste: boolean?,
	maxLength: number?,
	key: (string | Enum.KeyCode)?,
	onKey: ((key: Enum.KeyCode?) -> ())?,
	busy: boolean?,
	done: string?,
	onPress: (() -> ())?,
}

type VeyraSectionOptions = {
	collapsible: boolean?,
	collapsed: boolean?,
}

type VeyraNotifyOptions = {
	title: string?,
	kind: ("info" | "warning" | "error" | "done")?,
	duration: number?,
}

type VeyraProfile = {
	name: string,
	picture: string?,
	endsAt: number?,
}

type VeyraTaskOptions = {
	total: number?,
	onStop: (() -> ())?,
}

type VeyraTaskUpdate = {
	title: string?,
	phase: string?,
	detail: string?,
	done: number?,
	total: number?,
}

type VeyraPromptKey = { key: string, text: string, callback: (() -> ())? }

type VeyraPrompt = { title: string?, lines: { string }?, keys: { VeyraPromptKey } }

type VeyraStats = {
	frames: number,
	average: number,
	worst: number,
	commands: number,
	objects: number,
	tweens: number,
	renderer: string,
	font: string,
}

type VeyraJanitor = {
	give: (self: VeyraJanitor, item: unknown) -> boolean,
	destroy: (self: VeyraJanitor) -> (),
}

type VeyraTask = {
	set: (self: VeyraTask, fields: VeyraTaskUpdate) -> (),
	step: (self: VeyraTask, n: number?) -> (),
	finish: (self: VeyraTask, message: string?, ok: boolean?) -> (),
	isStopped: (self: VeyraTask) -> boolean,
	Destroy: (self: VeyraTask) -> (),
}

type VeyraControl = {
	get: (self: VeyraControl) -> any,
	getText: (self: VeyraControl) -> string,
	set: (self: VeyraControl, value: any) -> (),
	setText: (self: VeyraControl, text: string) -> (),
	setDescription: (self: VeyraControl, text: string?) -> (),
	setVisible: (self: VeyraControl, on: boolean) -> (),
	setEnabled: (self: VeyraControl, on: boolean, reason: string?) -> (),
	setColor: (self: VeyraControl, color: Color3?) -> (),
	onChange: (self: VeyraControl, callback: ((...any) -> ())?) -> (),
	flash: (self: VeyraControl, text: string?, kind: ("done" | "error")?) -> (),
	setRange: (self: VeyraControl, min: number, max: number, step: number?) -> (),
	setChoices: (self: VeyraControl, choices: { any }) -> (),
	setRuns: (self: VeyraControl, runs: { VeyraLabelRun }?) -> (),
	setCards: (self: VeyraControl, cards: { VeyraGridCard }) -> (),
	setKey: (self: VeyraControl, key: (string | Enum.KeyCode)?) -> (),
	getKey: (self: VeyraControl) -> Enum.KeyCode?,
	onPress: (self: VeyraControl, fn: (() -> ())?) -> (),
	Destroy: (self: VeyraControl) -> (),
}

type VeyraSection = {
	label: (self: VeyraSection, text: string, opts: VeyraControlOptions?) -> VeyraControl,
	grid: (
		self: VeyraSection,
		text: string,
		cards: { VeyraGridCard },
		callback: ((key: any, card: VeyraGridCard) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	separator: (self: VeyraSection, text: string?, opts: VeyraControlOptions?) -> VeyraControl,
	button: (
		self: VeyraSection,
		text: string,
		callback: (() -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	toggle: (
		self: VeyraSection,
		text: string,
		default: boolean?,
		callback: ((on: boolean) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	slider: (
		self: VeyraSection,
		text: string,
		default: number,
		callback: ((value: number) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	rangeslider: (
		self: VeyraSection,
		text: string,
		low: number,
		high: number,
		callback: ((low: number, high: number) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	dropdown: (
		self: VeyraSection,
		text: string,
		choices: { any },
		default: any,
		callback: ((value: any, text: string) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	multidropdown: (
		self: VeyraSection,
		text: string,
		choices: { any },
		default: any,
		callback: ((values: { any }, texts: { string }) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	keybind: (
		self: VeyraSection,
		text: string,
		default: (string | Enum.KeyCode)?,
		callback: ((key: Enum.KeyCode?) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	colorpicker: (
		self: VeyraSection,
		text: string,
		default: Color3?,
		callback: ((color: Color3) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	input: (
		self: VeyraSection,
		text: string,
		default: string?,
		callback: ((text: string) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	submenu: (self: VeyraSection, text: string, opts: VeyraControlOptions?) -> VeyraPage,
	setName: (self: VeyraSection, text: string?) -> (),
	setVisible: (self: VeyraSection, on: boolean) -> (),
	setCollapsed: (self: VeyraSection, on: boolean) -> (),
	isCollapsed: (self: VeyraSection) -> boolean,
	Destroy: (self: VeyraSection) -> (),
}

type VeyraPage = {
	section: (self: VeyraPage, name: string?, opts: VeyraSectionOptions?) -> VeyraSection,
	label: (self: VeyraPage, text: string, opts: VeyraControlOptions?) -> VeyraControl,
	grid: (
		self: VeyraPage,
		text: string,
		cards: { VeyraGridCard },
		callback: ((key: any, card: VeyraGridCard) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	separator: (self: VeyraPage, text: string?, opts: VeyraControlOptions?) -> VeyraControl,
	button: (
		self: VeyraPage,
		text: string,
		callback: (() -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	toggle: (
		self: VeyraPage,
		text: string,
		default: boolean?,
		callback: ((on: boolean) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	slider: (
		self: VeyraPage,
		text: string,
		default: number,
		callback: ((value: number) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	rangeslider: (
		self: VeyraPage,
		text: string,
		low: number,
		high: number,
		callback: ((low: number, high: number) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	dropdown: (
		self: VeyraPage,
		text: string,
		choices: { any },
		default: any,
		callback: ((value: any, text: string) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	multidropdown: (
		self: VeyraPage,
		text: string,
		choices: { any },
		default: any,
		callback: ((values: { any }, texts: { string }) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	keybind: (
		self: VeyraPage,
		text: string,
		default: (string | Enum.KeyCode)?,
		callback: ((key: Enum.KeyCode?) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	colorpicker: (
		self: VeyraPage,
		text: string,
		default: Color3?,
		callback: ((color: Color3) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	input: (
		self: VeyraPage,
		text: string,
		default: string?,
		callback: ((text: string) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	submenu: (self: VeyraPage, text: string, opts: VeyraControlOptions?) -> VeyraPage,
	setTitle: (self: VeyraPage, text: string) -> (),
	onDestroy: (self: VeyraPage, fn: () -> ()) -> (),
	track: (self: VeyraPage, item: unknown) -> (),
	clear: (self: VeyraPage, keepScroll: boolean?) -> (),
	task: (self: VeyraPage, title: string, opts: VeyraTaskOptions?) -> VeyraTask,
	status: (self: VeyraPage, id: string, text: string?, color: Color3?) -> (),
	prompt: (self: VeyraPage, id: string, spec: VeyraPrompt) -> (),
	hidePrompt: (self: VeyraPage, id: string) -> (),
	isShowing: (self: VeyraPage) -> boolean,
	open: (self: VeyraPage) -> (),
	Destroy: (self: VeyraPage) -> (),
}

type VeyraTab = {
	page: (self: VeyraTab, name: string) -> VeyraPage,
	section: (self: VeyraTab, name: string?, opts: VeyraSectionOptions?) -> VeyraSection,
	label: (self: VeyraTab, text: string, opts: VeyraControlOptions?) -> VeyraControl,
	grid: (
		self: VeyraTab,
		text: string,
		cards: { VeyraGridCard },
		callback: ((key: any, card: VeyraGridCard) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	separator: (self: VeyraTab, text: string?, opts: VeyraControlOptions?) -> VeyraControl,
	button: (
		self: VeyraTab,
		text: string,
		callback: (() -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	toggle: (
		self: VeyraTab,
		text: string,
		default: boolean?,
		callback: ((on: boolean) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	slider: (
		self: VeyraTab,
		text: string,
		default: number,
		callback: ((value: number) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	rangeslider: (
		self: VeyraTab,
		text: string,
		low: number,
		high: number,
		callback: ((low: number, high: number) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	dropdown: (
		self: VeyraTab,
		text: string,
		choices: { any },
		default: any,
		callback: ((value: any, text: string) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	multidropdown: (
		self: VeyraTab,
		text: string,
		choices: { any },
		default: any,
		callback: ((values: { any }, texts: { string }) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	keybind: (
		self: VeyraTab,
		text: string,
		default: (string | Enum.KeyCode)?,
		callback: ((key: Enum.KeyCode?) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	colorpicker: (
		self: VeyraTab,
		text: string,
		default: Color3?,
		callback: ((color: Color3) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	input: (
		self: VeyraTab,
		text: string,
		default: string?,
		callback: ((text: string) -> ())?,
		opts: VeyraControlOptions?
	) -> VeyraControl,
	submenu: (self: VeyraTab, text: string, opts: VeyraControlOptions?) -> VeyraPage,
	Destroy: (self: VeyraTab) -> (),
}

type VeyraWindow = {
	tab: (self: VeyraWindow, name: string) -> VeyraTab,
	getTab: (self: VeyraWindow, name: string) -> VeyraTab?,
	open: (self: VeyraWindow) -> (),
	close: (self: VeyraWindow) -> (),
	toggle: (self: VeyraWindow) -> (),
	isOpen: (self: VeyraWindow) -> boolean,
	getKey: (self: VeyraWindow) -> Enum.KeyCode?,
	setTitle: (self: VeyraWindow, title: string, subtitle: string?) -> (),
	notify: (self: VeyraWindow, text: string, opts: VeyraNotifyOptions?) -> (),
	setProfile: (self: VeyraWindow, profile: VeyraProfile?) -> (),
	getProfile: (self: VeyraWindow) -> VeyraProfile?,
	getThemeColors: (self: VeyraWindow) -> { [string]: Color3 },
	onThemeChanged: (self: VeyraWindow, fn: (colors: { [string]: Color3 }) -> ()) -> () -> (),
	onDestroy: (self: VeyraWindow, fn: () -> ()) -> (),
	track: (self: VeyraWindow, item: unknown) -> (),
	Destroy: (self: VeyraWindow) -> (),
}

type VeyraModule = {
	VERSION: number,
	BUILD: number,
	themes: { string },
	new: (options: VeyraWindowOptions?) -> VeyraWindow,
	stats: () -> VeyraStats,
	onStats: (fn: (stats: VeyraStats) -> ()) -> () -> (),
	newJanitor: () -> VeyraJanitor,
}

local Veyra: VeyraModule = (function(): any

	local ContextActionService = game:GetService("ContextActionService")
	local GuiService = game:GetService("GuiService")
	local HttpService = game:GetService("HttpService")
	local TextService = game:GetService("TextService")
	local TweenService = game:GetService("TweenService")
	local ContentProvider = game:GetService("ContentProvider")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")

	local VERSION = 20
	local BUILD = 20

	local Config = table.freeze({
		GENV_KEY = "VeyraRuntime",
		FOLDER = "Corny/veyra",
		GUI_ORDER = 100002,
		NAV_PRIORITY = 3600,
		CAPTURE_PRIORITY = 3700,
		CAPTURE_GRACE = 0.2,
		OFFSCREEN = -10000,
		MAX_FRAME_TIME = 0.1,
		MEASURE_CACHE = 4000,
		MEASURE_MISSES = 25,
		NARROW_CHARS = "ijlI.,:;'!|()[]{} ",
		WIDE_CHARS = "mwMW@%",
		VIEWPORT_FALLBACK = Vector2.new(1280, 720),
		INSET_FALLBACK = 36,
		TOUCH_SLOP = 10,
		TOUCH_MOUSE_GRACE = 0.5,
		FLING_SAMPLE = 0.016,
		FLING_SMOOTH = 0.08,
		FLING_MAX = 4000,
		FLING_MIN = 120,
		FLING_IDLE = 0.08,
		FLING_DECAY = 4,
		FLING_STOP = 20,
		CONFIRM_TIME = 3,
		SAVE_DELAY = 1,
		CARET_BLINK = 0.53,
		TYPE_REPEAT_DELAY = 0.45,
		TYPE_REPEAT_RATE = 1 / 30,
		TIP_DELAY = 0,
		TIP_HOLD = 0.4,
		SCROLL_RATE = 18,
		FADE_RATE = 14,
		KNOB_RATE = 22,
		TAB_FADE_RATE = 12,
		HOVER_RATE = 30,
		SETTLE = 0.002,
		SETTLE_PIXELS = 0.25,
		WHEEL_ROWS = 3,
		WINDOW_W = 640,
		WINDOW_H = 520,
		WINDOW_MIN_W = 400,
		WINDOW_MIN_H = 300,
		WINDOW_MARGIN = 12,
		TABLET_W = 600,
		DOCK_W = 460,
		DOCK_SHARE = 0.62,
		PHONE_SHORT_SIDE = 560,
		TWO_COLUMNS_AT = 600,
		POPUP_ROWS = 8,
		POPUP_ROWS_TOUCH = 6,
		POPUP_ROW_SPARE = 36,
		POPUP_EDGE = 4,
		RANGE_JOIN = " - ",
		TASK_LINGER = 6,
		TINT_TIME = 0.6,
		PROMPT_BOTTOM = 84,
		STATUS_TEXT_W = 140,
		SHOWN_BYTES = 256,
		DEFAULT_KEY = "RightControl",
		SETTINGS_TAB = "Settings",

		ACTIONS = table.freeze({
			{
				id = "toggle",
				label = "Open and close",
				keys = { "RightControl" },
				context = "always",
				repeats = false,
			},
		} :: { ActionSpec }),
		MODIFIER_KEYS = table.freeze({
			LeftControl = true,
			RightControl = true,
			LeftShift = true,
			RightShift = true,
			LeftAlt = true,
			RightAlt = true,
		} :: { [string]: boolean }),
		KEY_LABELS = table.freeze({
			RightControl = "RCtrl",
			LeftControl = "LCtrl",
			RightShift = "RShift",
			LeftShift = "LShift",
			RightAlt = "RAlt",
			LeftAlt = "LAlt",
			Return = "Enter",
			KeypadEnter = "Enter",
			Backspace = "Bksp",
			Delete = "Del",
			Escape = "Esc",
			PageUp = "PgUp",
			PageDown = "PgDn",
			Space = "Space",
			Insert = "Ins",
			CapsLock = "Caps",
			Backquote = "`",
			Minus = "-",
			Equals = "=",
			LeftBracket = "[",
			RightBracket = "]",
			Semicolon = ";",
			Quote = "'",
			Comma = ",",
			Period = ".",
			Slash = "/",
			BackSlash = "\\",
			Zero = "0",
			One = "1",
			Two = "2",
			Three = "3",
			Four = "4",
			Five = "5",
			Six = "6",
			Seven = "7",
			Eight = "8",
			Nine = "9",
			MouseButton2 = "Right click",
		} :: { [string]: string }),
		CLEANUP_METHODS = table.freeze({ "Disconnect", "Destroy", "Remove", "destroy" } :: { string }),
	})

	local Anim = table.freeze({
		HOVER = 0.11,
		PRESS = 0.16,
		SWITCH = 0.19,
		SLIDER = 0.17,
		TASK_FILL = 0.4,
		OPEN = 0.18,
		CLOSE = 0.12,
		TAB = 0.24,
		BAR = 0.2,
		WINDOW = 0.26,
		WINDOW_OUT = 0.17,
		PAGE = 0.18,
		FOLD = 0.22,
		TOAST = 0.22,
		SEARCH = 0.16,
		THEME = 0.3,
	})

	local ICON_BYTES = table.freeze({
		settings = "\x89\x50\x4e\x47\x0d\x0a\x1a\x0a\x00\x00\x00\x0d\x49\x48\x44\x52\x00\x00\x00"
			.. "\x40\x00\x00\x00\x40\x08\x06\x00\x00\x00\xaa\x69\x71\xde\x00\x00\x07\x7a\x49"
			.. "\x44\x41\x54\x78\xda\xe5\x9b\x7f\x88\x15\x55\x14\xc7\x3f\x33\xef\xad\x9b\x89"
			.. "\x25\x1a\x6e\xfe\x23\xa9\x58\x44\x54\x64\xd6\xba\xa5\x09\x56\x4a\x11\xf4\x57"
			.. "\x50\xff\x99\x04\x25\x58\x29\x15\xc1\x52\xff\xe5\x42\x24\x21\x26\x11\x49\xe5"
			.. "\x1f\xb1\xd0\x5f\xe2\x5f\x56\x5a\x64\x46\xda\xef\x8c\x40\x2a\x5a\x43\x10\xdb"
			.. "\xca\xc5\x4a\x4c\xdd\x37\xef\xf4\xc7\x9e\x9b\x87\xcb\xcc\x9b\xb9\xb3\xf3\x76"
			.. "\x9f\xed\x85\x61\xde\xdb\x77\xe7\xce\x39\xe7\x9e\x7b\xce\xf7\xfc\xd8\x48\x44"
			.. "\x98\xca\x23\x66\x8a\x8f\xfa\x24\xbe\x3b\x4a\xf9\x9b\x4c\x25\x01\x48\x86\x46"
			.. "\xc6\xe6\xf7\x66\xbb\x85\x12\x4d\xa2\x0d\xb8\x14\xe8\xd6\xcf\x4d\xe0\xcf\xa9"
			.. "\x72\x04\xea\x40\x03\x78\x0c\x78\x4e\x3f\x03\x8c\x00\xc3\xc0\x10\xf0\x0d\xf0"
			.. "\x05\xf0\x3d\x70\xba\xad\x5a\x20\x22\x55\x5d\x35\x11\x89\x0b\xcc\xab\xeb\x7d"
			.. "\x9d\xe4\x8f\xad\xde\x33\x95\x5f\x55\x68\x40\xac\x2a\x9c\x04\x3e\x97\xe8\xce"
			.. "\x36\x54\x2b\xc4\x5c\x89\x1e\x8f\x83\x9d\xee\x06\xeb\xca\x3c\xc0\x06\xe0\x1e"
			.. "\xfd\x5c\x2b\x60\xfc\x7e\x55\x4f\x50\xd3\x7b\xac\x9f\x6b\xca\xfc\x5f\xc0\x3e"
			.. "\x23\xac\x8e\xb2\x01\x8e\xe0\x06\x70\x3d\xb0\x15\x58\x05\xfc\x08\xec\x55\xa1"
			.. "\x44\x86\x59\x37\xdf\xdd\x13\xe0\x5c\xc6\xda\x4d\x15\xc2\x41\xe0\xa4\xd1\xb0"
			.. "\x8e\xd1\x80\x48\xaf\x04\x58\xa7\x84\xae\x52\x86\xae\x06\xd6\x1a\x26\xdc\xae"
			.. "\x3a\xb5\x6e\x00\xe7\x75\x9d\xf3\x66\x3d\x49\xd1\x90\xdd\xba\x41\x5d\x01\x98"
			.. "\x22\x6a\xb7\x1b\x74\xcc\x37\x81\x97\x80\xa7\x8d\x8a\xba\xdf\x4e\x00\x8b\x81"
			.. "\xb3\x66\xe7\x66\x01\xbd\xc0\x72\xe0\x46\x60\x3e\x30\x17\x98\x97\x71\x3c\x44"
			.. "\xe7\x7f\x99\xf2\xde\x2c\x1b\x44\x86\x40\x2b\xf3\x02\x91\x5e\x88\xc8\xa0\x5a"
			.. "\xe9\x51\x11\x69\x1a\xab\xdd\xd0\x7b\xbf\xce\xbb\x5d\x44\x76\x88\xc8\x09\x09"
			.. "\x1b\x89\x88\x1c\x17\x91\xd7\x45\xa4\xcf\xf3\x34\x91\xf9\xde\xa5\xf7\xed\x22"
			.. "\xb2\x4b\x3f\xc7\xde\x9c\x96\x57\x08\xf3\xb1\x88\x4c\x13\x91\xdd\x4a\xe4\xf9"
			.. "\x14\xc2\x9b\x7a\xfd\x21\x22\xfb\x52\x98\x1a\x55\x21\x25\x9e\xe0\xf2\xc6\xbb"
			.. "\x22\xd2\x6b\xe8\x89\x8d\x6b\xdc\x68\xe6\x0d\x1a\xb7\x19\x55\x29\x00\xf7\xd2"
			.. "\x2e\x95\xb6\xdb\xed\x22\x4c\x8c\x06\x32\x6b\x85\x69\x9f\x4d\x44\x64\x9b\x88"
			.. "\xcc\x30\x34\x3d\x68\x68\x71\x1b\xb2\x25\x04\x3b\x84\x02\x07\x27\xd5\x4d\xde"
			.. "\x8e\xa7\x11\xdf\x90\xea\x86\x15\xf6\xb7\x22\xb2\x48\x44\x96\xab\x50\xac\x36"
			.. "\x39\x21\xac\x35\x47\xa6\x25\x4f\x65\x62\x01\x07\x65\x1f\x02\xde\x56\x23\x24"
			.. "\x65\x2c\x70\x89\xe1\x40\xd3\x88\x7a\x87\x99\xde\xbb\x5d\x00\x35\x0a\x2c\x01"
			.. "\x8e\xe4\xb9\xd1\xb2\xc1\x90\x13\xc2\x0a\x60\x17\x30\xbb\xac\x1b\x2a\x31\x9a"
			.. "\x5e\xc4\x18\xa5\x20\xcc\x1a\x70\x00\xb8\x23\x4f\x00\xf1\x38\x88\x88\x80\x5f"
			.. "\x4c\x30\x33\x91\x49\x1c\x69\xa1\x75\xb1\x62\x92\x15\xc0\x13\x4a\x6b\xbd\x1d"
			.. "\x40\x68\x3a\xf0\x1e\xd0\x33\x81\x47\xc0\xa7\xc1\xc7\x10\x0e\x8f\x74\x03\xdf"
			.. "\x01\x47\x5b\xe0\x87\xd2\x50\xd8\x41\xd9\x17\x81\x6b\xcd\xb9\x9c\xec\xe1\xe2"
			.. "\x8a\xa3\x4a\xdb\x5b\x8a\x36\xa3\x2a\x6d\x40\x4d\x99\x5f\xa2\x28\xad\x69\x30"
			.. "\x7e\xe8\x11\x6a\xb6\xc8\x06\x85\x66\x96\x44\x83\xab\x57\x81\x57\x34\x90\xb2"
			.. "\xf4\x96\x82\xc2\xf5\x94\xb4\x94\x33\x28\x1f\x28\xfe\x4f\x72\x22\xbf\x34\xc6"
			.. "\x5b\x1d\xbd\x66\x89\xa3\xe9\x68\xd8\x0b\xac\x36\xb4\x27\x45\x20\x71\x51\x0d"
			.. "\x88\x8d\xe5\xbf\x19\xf8\xdc\xb3\xc6\x21\x84\x02\xfc\x00\x7c\x05\xfc\xac\xdf"
			.. "\x17\xe9\xba\xd7\xa4\xcc\x0d\xf1\x0c\x7d\xc0\x67\xe6\x98\x06\xc7\x02\x0e\xe8"
			.. "\xcc\xd0\x6c\xcc\x03\x22\xd2\xe3\xcd\x79\xc3\x20\xbc\x10\x6c\x2f\x22\xf2\xb1"
			.. "\x88\xac\x36\x18\x1e\x0f\xd7\xaf\xd6\x39\xf6\x19\x29\x88\x36\x45\x69\x0b\xca"
			.. "\x20\xa5\xa5\xb5\x50\xdc\xed\xc6\x88\x88\xec\x11\x91\x0d\x22\xb2\x54\x44\x86"
			.. "\x0d\xda\x2b\x8a\xe2\x44\x44\x36\xa7\xbc\xab\xae\x97\x8f\xd8\x36\x7b\xcf\x16"
			.. "\x81\xcd\x22\x22\xbf\x8b\xc8\x4c\x6f\x33\x83\x04\xe0\x24\xf7\xa4\xbe\xfc\x6c"
			.. "\x05\x10\x56\x44\x64\xc0\x30\x5d\xcb\xc9\x2b\xba\xdf\x07\x02\x85\xe0\x34\x66"
			.. "\x4d\x51\x18\x2c\x22\x99\x67\xf8\x26\x93\x9e\xb2\xc9\x0c\x4a\x9c\xf9\x43\x40"
			.. "\xbf\x49\x9f\x25\x39\xcf\x38\xe0\xd2\xaf\xcf\xd6\x0a\x9e\x67\x67\xac\x57\x84"
			.. "\xa0\xd2\x38\xc3\x0a\x2f\xf4\x00\x47\xad\x84\xaf\x77\x04\xf4\x7b\xee\xaa\xa8"
			.. "\x5b\xb3\xcf\x46\x05\xdf\x17\x69\xc2\xc5\x66\xa3\xea\xe6\x6a\x29\x00\x0b\x18"
			.. "\xe6\x8e\x13\xdb\x3b\xab\xfc\x13\xb0\x3f\x0f\x8c\xb4\x80\xda\xfb\x75\x8d\x22"
			.. "\x79\x41\x47\xeb\x7c\xd5\x98\xf3\x46\x73\x1b\x59\x1a\x9c\x26\x95\xcb\x80\x39"
			.. "\x15\x09\xe0\x90\x51\xe9\x90\x23\x24\xe6\x99\x43\x9a\x62\xcb\x73\xbb\x8e\xd6"
			.. "\x1e\x75\x87\xd3\x35\x62\xbc\x52\x7f\x9b\x0d\xbc\x06\x9c\xc9\x13\x40\xcd\x84"
			.. "\x9e\x62\xbe\x47\x25\x04\x32\x54\x01\xc4\x1d\x0a\x3c\x72\x3d\xc0\xa7\x19\x73"
			.. "\x76\xaa\x00\xfe\xcb\x1b\xd6\x33\x16\xba\x82\x8b\x7b\x58\x3b\xe2\x02\xa4\x53"
			.. "\x69\x36\xa8\x9e\x92\x91\x3d\x0b\x3c\xa5\x49\x07\x87\xb1\x47\x81\x7f\x34\xf6"
			.. "\x0f\x89\xfe\x16\x56\xc0\x4c\x99\x35\x22\x2f\x55\x1e\x65\x15\x58\xd2\x34\xe0"
			.. "\x0c\xf0\x72\xc6\xc2\xc3\x05\x05\xe0\xce\xea\x32\x03\x4b\x43\xd2\xd5\xae\xee"
			.. "\x10\xeb\x1a\xe3\xc9\x5d\x38\x5a\x4f\x9a\x20\x29\x37\x1f\x60\x5d\x47\x0d\x98"
			.. "\xa6\xf7\x63\x9e\xb6\xe4\xd5\x0b\x17\x03\x2b\x75\x7e\x08\x03\x2e\xe9\xb1\xb2"
			.. "\xa0\x01\xcc\x13\x00\xc0\x6f\xde\xda\x2d\x05\x60\x5d\x47\x62\x00\xcc\xe1\x40"
			.. "\x7f\x0e\x30\x10\x68\x44\xed\xbc\x81\x82\x02\x4f\xa3\x3f\xf1\x68\x1d\x4a\xe3"
			.. "\x39\x0e\x94\xe2\x01\x53\xdf\x2b\x9a\x3b\x58\xa6\x8c\x34\x0c\x38\x69\xf5\x8c"
			.. "\xab\x39\x0e\xe8\xb3\xa1\x91\x21\x46\x73\xdd\x51\x4a\x18\xeb\x39\x28\x5d\x19"
			.. "\x72\x81\xc5\x4c\x0d\x38\x3a\x35\x18\x1a\xd6\x80\x6d\x83\x06\x70\x23\x66\x4e"
			.. "\x6f\x5a\x8c\x10\x52\x13\xa8\x5f\x44\xe1\xb0\xbb\x7a\x34\xa4\xdf\x6a\x0a\x2a"
			.. "\x51\xd9\xba\x40\x4d\x6d\x41\xaf\x56\x84\x3b\x31\x21\x72\xab\xae\xeb\x50\x64"
			.. "\x2e\xfc\x2e\x2a\x00\x17\x10\x39\x38\xfb\x3e\x70\x77\x87\xa5\xc4\x3e\x04\xee"
			.. "\xf4\xe2\x06\xdb\x97\x50\x38\x16\xc8\x32\x66\x0d\x8d\x13\x1e\x07\xae\x2b\xe9"
			.. "\x9a\xe2\x8a\x93\xa2\xb6\x9c\xfe\x4c\x4a\xfc\x22\x79\xa1\x74\xbd\xc0\xce\x27"
			.. "\x8a\x03\x1e\x06\x9e\x05\x16\x54\x54\xdc\xa8\xa2\x4b\x35\x51\x1e\xb6\x03\x5f"
			.. "\x07\xe4\x0e\x0a\x1d\x01\x07\x18\xee\x03\x5e\x00\x6e\x30\x2f\x2d\x93\x0a\xaf"
			.. "\x7a\x38\x0d\x3c\x02\x2c\xd5\x6a\x50\x70\x63\x65\x5c\x00\x8d\x2d\x50\xe6\xcf"
			.. "\x99\xe8\x30\x6a\x11\x7c\x4c\x54\xb0\x13\x29\x34\x5f\xa3\x71\x4a\x29\x1a\xe2"
			.. "\x1c\x34\x15\x03\xdb\x14\x00\x75\x67\x58\x55\xa1\x75\x0b\x4b\x3b\x47\x1d\xb8"
			.. "\xaa\x04\xd4\x0e\x46\x82\x8f\x6a\x94\xe8\xc3\x52\xc7\xfc\xdf\x1a\x3d\xc6\x4c"
			.. "\x4c\xb1\xd4\x69\xe0\x1c\xe0\x23\xc6\x4a\xf5\xa5\x4a\x74\x71\x81\x73\x56\xd3"
			.. "\x73\xb6\xde\x73\x85\x4e\xe5\x9a\xc0\xbd\xea\x83\x0f\x73\xa1\xa2\x54\x65\x6f"
			.. "\x5f\x5a\x95\x27\x32\x1b\x30\x08\x6c\x52\xda\xc2\x6c\x53\x20\x0a\xdc\x62\x3a"
			.. "\x31\x1c\x4c\x7d\xd0\xcc\x9b\xa1\x6d\x2c\x49\x46\x9b\x4b\x99\x16\x99\x22\xf3"
			.. "\x1c\x2d\xdb\x15\x51\xc6\xd2\x86\x26\xa9\xba\xd7\x21\x26\xda\xa0\xe4\x04\x64"
			.. "\x5f\xda\xab\x8d\x4d\x21\xcc\x26\xca\xc8\x68\x0a\x0c\xde\xa7\x8d\x57\x59\x2d"
			.. "\x39\xae\x35\x66\xb7\x36\x72\xc5\xd2\x86\x26\xa9\xc8\x30\xb9\x4b\xa5\x8d\x87"
			.. "\xeb\x23\x2f\xd8\xe8\xd3\x56\xb7\xe3\x81\xd8\x5e\xb4\xb5\x6e\x87\xb6\xda\xa1"
			.. "\xad\x77\x7e\x80\x64\xb5\x64\x30\xa5\x9d\x2f\xf7\x2a\xd3\x28\x29\x29\x89\x8f"
			.. "\x2c\x17\xea\xe6\x2e\xd5\xa2\x65\x56\x47\xe7\x09\x4d\x58\x1c\x53\x3b\xf2\x89"
			.. "\xce\x3f\x65\xd6\xbb\x44\x53\xe4\xf3\xcc\xda\x0e\x86\x6f\x51\x24\x18\x07\xbb"
			.. "\xc3\x12\x2d\xe6\x51\x40\xed\xad\x5b\x8f\xc7\xfa\x94\x08\xd2\xaa\xf3\x6d\x39"
			.. "\x2d\xf8\xee\xf8\x3d\xa2\xf3\x5d\xc9\xee\xb4\xb6\xdd\x07\x37\x48\xe6\x95\xc6"
			.. "\x8a\xe2\xef\xbc\x31\xaa\x96\xf9\xfe\x94\x9d\xb7\xda\x34\xcd\xdc\xfd\x64\x46"
			.. "\xd3\xa0\xcf\x9d\x8c\x35\x64\x77\x6b\xf0\xd3\x07\xbc\xc9\x85\x12\x5e\xa9\x96"
			.. "\xb7\x76\xfa\xea\xa6\xfa\xea\xbe\x1c\xb7\xdb\x6d\xdc\x5d\x92\x21\x74\x87\x31"
			.. "\x36\x6a\xf8\xbc\xdd\xf0\xd0\x18\x0f\x92\x6a\xd7\x70\x98\xe1\x2e\x8d\x22\xcf"
			.. "\x99\x9d\xb5\x1d\xe7\x91\x56\x6f\xf2\x2a\x51\x4e\x30\x7b\x3c\x5b\x33\x2e\xe0"
			.. "\x35\x11\xcd\x4d\x7d\xde\x2e\xdb\xd1\xe5\x55\xa3\x8a\x82\x37\x7b\x3c\xe8\x54"
			.. "\x01\x38\x54\xf6\x3c\xf0\x0e\x70\x0b\x63\x65\xf7\x85\x5a\x5b\x98\x6d\x68\x98"
			.. "\x55\x22\xa9\x52\xcd\x39\x9d\xc4\x7f\x9b\xbb\xdc\xd8\x84\x73\x78\x45\xcb\x89"
			.. "\x1a\x13\x21\x80\xc8\xcb\x1f\x34\x27\x21\x6a\xec\x38\x0d\xe8\x88\x7f\x9b\x9d"
			.. "\x28\x23\x48\xa7\x30\x3b\x9e\x7c\xc0\xff\x76\xfc\x0b\x32\x5f\xc9\xc5\xb9\xe1"
			.. "\xad\x26\x00\x00\x00\x00\x49\x45\x4e\x44\xae\x42\x60\x82",
		check = "\x89PNG\x0d\x0a\x1a\x0a\x00\x00\x00\x0dIHDR\x00\x00\x00@\x00\x00\x00@\x08\x06\x00\x00\x00\xaaiq\xde\x00\x00\x02\x09IDATx\xda\xed\x9a\xbbN\xdc@\x14\x86?\xdbK*J\xb6#)R\xa4D)\xf2\x0c\xbc\x05\x97'\xa0\x0dP\xa6\x88\xd2RS\xa1\xf44\xe9\x10-%\x82\x86\xa7\xe0\x05\x10{\xf9)8V,$\xb4\x1e\xef\x18\x8f\xed3\xd2hg/\x1a\xcd\xf7\xcde\xc7s&\x93\xc4\x98S\xce\xc8\x93\x0bp\x01.\xc0\x05\xb8\x00\x17\xe0\x02\x5c\x80\x0bp\x01.\xc0\x05\xf4=\x15Mx\xf2\x01u\xe4\x02X\x862\xe5\x03\xe9\xf9%p\x04|\xb7\xf2d,\x02&\xd6\xf3?\x813\xe0\x1f\xf0\x0d\x98\xd7e\xcb{\x0e?\x07N\x80?\xc03\xb0\x0d\x5c\x03?\x00\xd5\xe1\xcb\x07\x00\xff\xdb\xca\xe5g\x9fm\x14\x08\xc8V\xd6$\xa9oyb\xaf'zM3I\x0b\xcb\x92\xb4g\xdf\xe7u\xea\x1b\x1a\xfc\xc1\x9b\xdf\x0dJ@]\xf8\x8d\x90zG\x0d\xdf\x17\x01\xad\xc1\xf7A@\xab\xf0\xa9\x0bh\x1d\xbe\xa9\x80\xccr\xef\xe1\xd7\x1d\x01Y\xdf\xe1C\x05T{~3d\xb3\x91*|\x88\x80\xac\x02{.\xe9A\xd2\x96\xbd/\xfa\x0a\x1f\x22 7\x09g\xfa\x9f\xee$M#I\xe8\x04\xbe\xae\x80\xb2q\xc7\xd6\x98'k`,\x09\x9d\xc1\xd7\x15P\x0e\xff\xaf\x92n+\x8d\x8c!\xa1S\xf8\xd0)\x80\x81\xdeE\x92\xd09|\xe8\xbf@\x11QB\x12\xf0M\xf6\x011$$\x03\xdft#\xb4\x8e\x84\xa4\xe0\xd7\xd9\x096\x91\x90\x1c\xfc\xba[\xe1\x10\x09\x9fR\x84\x8f\xf14\x18\x22\xe145\xf8X\x8f\xc3\xab$\xdcH\xfae\xe5yJ\xf0\x92\xc8\x22\xdd\x14-,@1\x05\xae,BS\x06'\xca\xa3wY.\x8f\xe3\x0f\x81\x0b`\x03\x98uu\xbe\x1eK\xc0*\x09\xd53\xfad\xe0c\x07F\x16&\xe1\x11\xd8\x05\xee-XQ\x0dX&\x05\xdfFd\xe8=\x09\xf3\x14\xe1cO\x81\xf7\xa6\xc35\xb0\x03\xec\x03\x7fS\x82oS@U\xc2\x17\x0bV^VF\x03c\x10\x80-|\xd5\x95\x7f9\xb6+2\xe5\xea_\xa4\x08\xff\x11#\xc0/I\xb9\x00\x17\xe0\x02\x5c\x80\x0bp\x01.\xc0\x05\xb8\x00\x17\xe0\x02\x5c@\x8a\xe9\x05\xadoz\xe5R\xb3\xf5i\x00\x00\x00\x00IEND\xaeB`\x82",
		close = "\x89PNG\x0d\x0a\x1a\x0a\x00\x00\x00\x0dIHDR\x00\x00\x00@\x00\x00\x00@\x08\x06"
			.. "\x00\x00\x00\xaaiq\xde\x00\x00\x02\x0eIDATx\xda\xed\x9a\xcdN\xc2@\x14\x85\x0f"
			.. "\x06\x0dK\x1eF\x16\x84\x15\xabj\xb0.\x005\x91g\xd4\xc4\x9f\x98\xf84\xc6\x9d\x0b"
			.. "\x89$\x84 \x089.\x1c\x12R\xa7\x15J\xe7Nq\xeeMf\xd3\x81\xce9_\xa7\xcd\x9d;S!\x89"
			.. "\x90\xe3\x00\x81\x87\x02P\x00\x0a@\x01(\x00\x05\xa0\x00\x14\x80\x02P\x00\x0a w"
			.. "\xd4=\xea\xaf\xfb\x06\xd0\x00\xf0\x0a\xa0\xef\xc1\xfc\x00\xc0\x8b\xd1\x90?H\xe6m"
			.. "M\x92c\xfe\xc4\x82do\x87{m\xdbz$\x97f\xec1\xc9\xe3\xbc\xf7\xca+\xa0F\xf2\x9d\xbf"
			.. "\xa3/`\xfe\xd22\xee\x9b\xd1$\x06\x00$[$'\x09!\xaegB\xcf\x8c\xb1\x1e\x13\xa3\x05"
			.. "\xd2\x00V\x10\xa6\x16\x08\xf1>\x98/\x02\x00H\xb6-\x10\xbe\x0a\x86`3?\xdd\xd5|Q"
			.. "\x00\x5cC\x88S\xcc\xb7\x8b\xd0^\xe4\x14u\x01!6\xf7pb\xbeh\x00ECpn\xde\x05\x80"
			.. "\x15\x84\x99\x05BT6\xf3\xae\x00\xc0\x98MB\x98m\x08\xc1f~\xe6\xc2\xbcK\x00y!D)"
			.. "\xe6#W:]gm\xdb@\xd8e\xd6\x94\x16@\xd6Sm\xfb6O\x12\x15\xa1\xbd\xc1s\x00w\x89k\x9f"
			.. "\x00:\x00\x0e\x01\xdc\x038Z\xeb\x9b\x9b\xff<\xbb\x16&\x05 \x0bB\xcd\xf2\xdb\x0e"
			.. "\x80'\x09Q\x92\x00\x00 \x06p\x0b\xa0\x9a\xd2\xbf\x00p&\xf1\xe4}\x95\xc4\x1e\x00t"
			.. "\x01,S\xccw%\xcd\xfb\xac\x092\xd4\xa2h\xd6+P5}\xb1\xa4 \xdf\x1f\xc1,P\x8f\xffi"
			.. "\x06\x9c\xa4\x98?5}\xf3\xc4\xf5\x1b\x00\x91\xcc\xcb(\x93\x08\xfd\x95\xe4xK\x844"
			.. "\x15.\xe1bh&\xb5\x12\x94^\x0eoZ\x13\x88\xa4j\x01\xd2\x05\x918\x84\x82H\xd0%\xb1"
			.. "\xa0\x8b\xa2>\xca\xe2\xad\xb2\x00\xf0\xb512)\xc3\xc6H\xd0[cAo\x8e\xd6H\x0e-\xdb"
			.. "\xd4\x17\x02\xa9\xf5\x95e\xdc\xa1\x8f\x19\xe0\xf3\x80\xc4u\xe2\x80D\xd3\xd77\xa0"
			.. "Ar$t0\x22\xd9\x06$?\x8c\x06\xafU\xe1:\x80\x91\xc7CR\xa3}*\x8a\xea9A\x05\xa0\x00"
			.. "\x14\x80\x02P\x00\x0a@\x01(\x00\x05\xa0\x00\x14@)\xe2\x1b\x7f\xd1u\xed\xf2\x9a"
			.. "\xdd2\x00\x00\x00\x00IEND\xaeB`\x82",
		remove = "\x89PNG\x0d\x0a\x1a\x0a\x00\x00\x00\x0dIHDR\x00\x00\x00@\x00\x00\x00@\x08\x06"
			.. "\x00\x00\x00\xaaiq\xde\x00\x00\x00uIDATx\xda\xed\xda\xc1\x09\x00 \x0c\x04\xc1"
			.. "\xd3\xfe\x1b\xd1&c\x07\x82?!\xb3\x90\x06\x86\xe4\x97QU\xe9\xdcL\xf3\x00\x00\x00"
			.. "\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00"
			.. "\x00\x00\x00\x00\x00\x00\x00\x00\xe0\xd6NR\x9f\xcd\xb2\x01\x00\x00<7|\x888\x01"
			.. "\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00"
			.. "\x00\x00\x00\x00\x00\x00\x00\x00\x00\x004\xe8\x00\xccr+\xa8\x14_2\x97\x00\x00"
			.. "\x00\x00IEND\xaeB`\x82",
		crop_square = "\x89PNG\x0d\x0a\x1a\x0a\x00\x00\x00\x0dIHDR\x00\x00\x00@\x00\x00\x00@\x08\x06"
			.. "\x00\x00\x00\xaaiq\xde\x00\x00\x00\x82IDATx\xda\xed\xda\xb9\x0d\xc00\x0c\x03@)"
			.. "\xc8\xfe+3+\xe4i\xec\xe8X\xab:\xd0\x82\x0aw\x92\x9a\x9c\xa3\x86\x07\x00\x00\x00"
			.. "\x00\x00L\xceycf\xf7C\xa15\x00\x00\x80O;\xe0\xd1\x9bZ \xd1\x00\x00\x00\x00\x00"
			.. "\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00"
			.. "\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\xa0\xaa"
			.. "\xde\xfd\x13\x8c\x06\x00\x000j\x07\xb4\x06\x00\x00\x00\x00\x00\x00\x00\xbf\xcc"
			.. "\x05\xa5\xaa\x06\x85%V\xed\xb1\x00\x00\x00\x00IEND\xaeB`\x82",
		search = "\x89PNG\x0d\x0a\x1a\x0a\x00\x00\x00\x0dIHDR\x00\x00\x00@\x00\x00\x00@\x08\x06"
			.. "\x00\x00\x00\xaaiq\xde\x00\x00\x03YIDATx\xda\xed\x9b\xcbKWA\x14\xc7?V\x9b\x12"
			.. "\x89\xb2\x12{I\x0f\x08\x92(z\x90\x9b\xeca\xb4\xb0\x88\x84r\xd1\xa2\x95\x14>rQ"
			.. "\xfe\x01\xd1*\x88r\x11\x15\x84\x9b\x96-\x22P{ \xa4\xb5h\x11\xe6\xa2\x16\x15\x85!"
			.. "i\xa1aQJ(Y~\xdbL \xc3\xbd\xf9\xb8\xaf\xb9z\x0f\x0c\xfc\xce\xfc\xeeo\xee\x99\xcf<"
			.. "\xee\x9cs\xee/G\x12sY\xe61\xc7%\x03\x90\x01\xc8\x00d\x002\x00sY\x16\x84\xdc\xde"
			.. "\x12\xa0\x028\x02\xac\x03\xf2MY\x04\xf4\x03_\x81\xcf\xc0C\xe0.\xf01q\x02\x92\xc2"
			.. "(;%\xdd\xd7\xf4\xa5S\xd2\xf1\x90l\x98Q\x09\xda\xc0&I-\x0a.\x9d\x92\xf6$\x01 '"
			.. "\xc0Q\xb8\x0ch6\xd3;\x0c\x19\x07\xce\x00Mq\xae\x80\x99\x028\x07\x5c\xf1\xf9\xae"
			.. "\x0f\xb8\x03<2\x9f\xfb\x81Q`\xa5)\x07\xcc>\xb1\xcd\xe7\xf7\xd7\x80z\x97\xf7\x80"
			.. "\x1a\x9fi\xdc#\xa9b\x1a\xed\x94Hz\xee\xd3\xd65W\xf7\x802\x1f\x83/\x040\xa2J\xd2"
			.. "\x88G\x9b\xa7]\x03\xb0Q\xd2w\xcb\xc8AI\xa5!\x18R,\xe9\xbd\x07\x84\xbd.\x01\xe8"
			.. "\xb0\x8c\x1b\x95\xb4#DcVK\xfa\xe6\xb1\xac\xe6G\x09`\xaa'\xc1\xdd\xc0>\xab\xee$"
			.. "\xd0\x15\xe2v\xd4g\x0ePc\x13\xea\x8a\x80S.l\x82\xed\xd6\xc8\xdc\x8bpT\xaez\xcc"
			.. "\x82\x9c$\xcf\x01k\xac#\xab\x80b\xe0MDc\x92\x0f\xf4\x02\x0b'\xd4\xed\x07\x9e$"
			.. "\xe5\x0c\x1d\xb2\xf4\xce\x08;\x8f\xf1\x17\x9a=\x0e]\x89y\x83\x07-\xbd5\x86\xe3"
			.. "\xc9\x83Il\x88\x15@\xb1\xc7\x0c\x88Z\xba&\xb1!V\x00K-\xbd7\x06\x00\x1f,=\x0f\xc8"
			.. "I\x0a\xc0rK\xef\x8e\x01\xc0\x08\xf0\xc3\xaa+H\x0a\xc0\x98\xa5\xcf\x8f\xc9M\xf9e?"
			.. "\xb1\x93\x02\xd0\x1f\xc7Hx\xc82\xab\xf3\x03I\x01\x18H\x00\xc0*k\xcd\x7fKr\x13|"
			.. "\xe9q,\x8eZJ,\xfdU\x92\x00\xda,\xbd2\x06\x00\x95\x93\xd8\x10kD(\x0f\x18\xb2\xeav"
			.. "\x01/\x22\xb2\xa9\x08\xe8\xf18\x07\xbcNj\x06\x0c\x03\xcf\xac\xba\xc6\x08G\xff"
			.. "\xa2\xa5wD\xd5\xf9\xe9x\x83\x95\x1e\xc1\x8a\xb3\x11xg\xe5\x92\xc6\xad\xfb\x94"
			.. "\xbb\x12\x10yj\x19\xf6[\xd2\xee\x10\x8dY/i\xd8\xba\xc7c\x97\x22BE\x1e\x11\x9bA"
			.. "\x93\x14\x09j\xc8ZIo\xad\xb6\x7f\x9a(\x91SA\xd1R\x9f\xa0\xe8\xd1\x00Fl7 m\xb9"
			.. "\xe5jf\xa8\xd6\xc3\xd8qI\xb7%\x15N\xa3\x9d\x5cI\x97LlQ>mV\xb9\x9a\x19\xaa\x06n"
			.. "\xf881-\xe6\x11\xd9e\x12\xa1\x13\x13#\x85\xc0V\xf3\x18-\x07VL\xe1^5\xc0M\x17\x93"
			.. "\xa3e\x92\x86\x14\xae\xf8\xe5\x19\xab]M\x8e\x16Hj\x92\xf4'`\xc7\xbb'l\xa6\xb5>"
			.. "\xd7T\xb9\x08\xe0_\xd9\x22\xa9u\x06\x1do\x97t\xc2\xa3\xbd\x06\x9f\xeb\xeb\x5c"
			.. "\xca\x0e\xe3\xf3\x82\xc4a\xe0\x18\xb0\xc1D\x93\xf2\x81\x5c\xe0\x13\xf0\x05xg\xe2"
			.. "\x8amF\xf7\x93\x06\xe0\xb2G}\xbdI\xa0:\xf5\x82DT\xc5o9\xd4\xba\xb6\x04R\x0b!\x0d"
			.. "\x00\x22\x85\x90\x16\x00\x91AH\x13\x80H \xa4\x0d@\xe8\x10\xd2\x08\xe0\x7f\x10"
			.. "\xce\xcf\x15\x00\xa1AH3\x80P \xa4\x1d@`\x08\xb3\x01@ \x08\xb3\xe5m\xf1\xeb@\x9dG"
			.. "\xfd\xe2\xb4\xfb\x02AfBc\x12\xde\xa0\x0bR\x07l6\x91\xa4\xc8\xde\x15&\xfb\xc7H"
			.. "\x06 \x03\x90\x01\xc8\x00d\x002\x00\xa9\x97\xbfk\xff\xab$\x9e@j\xce\x00\x00\x00"
			.. "\x00IEND\xaeB`\x82",
		expand_more = "\x89PNG\x0d\x0a\x1a\x0a\x00\x00\x00\x0dIHDR\x00\x00\x00@\x00\x00\x00@\x08\x06"
			.. "\x00\x00\x00\xaaiq\xde\x00\x00\x01IIDATx\xda\xed\xda\xb1J\xc3P\x14\xc6\xf1S\xe9"
			.. "\xe0T|\x94,Y2e\xf1I\xc4\xa1\x9b\xa3[\xef\xab\xf9BB(\xd4\x82\xc3\xe7`\x04\x8dI"
			.. "\x8a\xf6\xdc{\x02\xf9\x7f\x10h3\x9c\x9e\xefG\xef\x12\xb2\x91dk\xce\x8d\xad<\x00"
			.. "\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00"
			.. "\x00\x00\x00\x00\xff\xcd\xa3\x99U\x05v\xae\xcc\xec\xc1m\x9a$\x8fk\xaf\xcf\xbcJ"
			.. "\xaa\x9cf\x8e]\x95\xa4\xae\xff\xad\xbd\xc7L\x8f\xa5\x9e\xf53]&\x84\xef\xe5\xbf"
			.. "\xf2t\xed\x5c\x8f#p;\xf8\xbe3\xb3\x17\xe7\xe3P\xf73w\x83\xfbwK9\x02I\xbf\xd3I"
			.. "\xaa\x1df\xd7\x92\x8e#\xf3\xd3R\x8e\xc0\x1c\xc2\xf1J\x84\xac\xe5\xbd\x01\xbc\x11"
			.. "\x9a\xdc\xe5s\x00x!4\x92N\xb9\xcb\xe7\x02\x98Ch\x96T>'\xc0\x14\xc2\xe9\x02B[\xb2"
			.. "|n\x80\xbf\x22\xb4\x92\xce%\xcb\x97\x00\x98Ch\xa3\xcb\x97\x020I\x87\x91r\xe7\xbe"
			.. "\xf8}T\xf9\x92\x00S\xff\x847I\xefQ\xe5K\x03L!\x84\x95\x8f\x00\xb8\x84\x90J\xef"
			.. "\x13\x010\x85\x90\x22v\x89\x02\x18\x22\xa4\xa8=\xb6\x81O\xa3\xd2\xc4\xe7\xa2\xd9"
			.. "\xf0\xa2$\x0fE\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00"
			.. "\x00\x00\x00\x00\x00\x00\x00\x00\x00\xd6\x93\x0f\xe0a\x96k7\xf9\xc8(\x00\x00\x00"
			.. "\x00IEND\xaeB`\x82",
		chevron_right = "\x89PNG\x0d\x0a\x1a\x0a\x00\x00\x00\x0dIHDR\x00\x00\x00@\x00\x00\x00@\x08\x06"
			.. "\x00\x00\x00\xaaiq\xde\x00\x00\x01\x8fIDATx\xda\xed\xdb1K\xc3@\x18\xc6\xf1\x7f"
			.. "\xda\xa2\x8b\xe0'q\xe9\xe2*\xe2P\x1c\xc4\xc1M\xba\xb8)\xb8\xe9'p-N\xa5S'A\x10D"
			.. "\xd1]\x04qr\xe9\xd2\xef!(\xaer.\x11\xa54)\x08w\xef\x99\xf7y\xe1\x86d\x09\xcf\x8f"
			.. "#y\xef\x92\x14!\x04<W\x0b\xe7%\x00\x01\x08@\x00\x02\x10\x80\x00\x04 \x00\x01\x08"
			.. "@\x00\x02\x88T\xcb\xe5p\x09\xd0\x01n\x81;`\xc9\x1b@\x1b\xb8\x06\xb6\x81\x1ep\x9f"
			.. "#BL\x80s`\xf7\xd7q\xaf\x04\xe9x\x01\x18\x03\xaf3\xe7v\x80\x9b\x9c\x10b\x02L\x81"
			.. "\x0d\xe0-g\x84\xd87\xc1)\xb0Y\x83\xd0\xf6\xf0\x18\x9c\xd4 \x5cY#\xa4j\x84\xaa"
			.. "\x10\xf6J\x84\x96\x87N\xb0\x0e\xe1\xc2\x0a!\xf5E\xab\x10\xf6\xad\x10\x0a\xa37C]"
			.. "\xe0\x09X\x999\x7f\x09\xf4\x81\xd0\xf4\xc5\xd0\x04\xd8\x02>\xe6\xcc\x841PxX\x0d"
			.. "\xbeT \x1c\xa4D\xb0^\x0e/Bp\xb1\x1fP\x870\xf2\xb2!R\x85p\x18\x1b\xe1?\xec\x08}z"
			.. "\x00X\x07\x1e\xe6<\x16\x87\xc0q\xd3\x01\xcc\xc2[6B\x8b\x1a\xa2$\xe1\xadg@\x17x"
			.. "\xb4\x0co\x09\xf0\x1d~\xd52\xbc\x15@6\xe1-\x00\xaa\xc2\x0f,\xc2\xa7\x06\xa8\x0b"
			.. "\x7f\xda\xf4\x0d\x91,\xc3\xa7\x02\xc86|\x0a\x80\xac\xc3\xc7n\x84\xd6\x80\xe7\x9c"
			.. "\xc3\xc7\x9e\x01\xfd9\xe1\xcfr\x0a\x0f@\x08!\xe6\x18\x85\x9f:\x89|\xad?\x8d\xd8"
			.. "\xaf\xa7\x8e\x80\xf7r\x0cr\x5ck\x17\xfa_\x00}\x22#\x00\x01\x08@\x00\x02\x10\x80"
			.. "\x00\x04 \x00\x01\x08@\x00\x02\xf0V_X\xbc\x1a\xae\x81\xc0pD\x00\x00\x00\x00IEND"
			.. "\xaeB`\x82",
		chevron_left = "\x89PNG\x0d\x0a\x1a\x0a\x00\x00\x00\x0dIHDR\x00\x00\x00@\x00\x00\x00@\x08\x06"
			.. "\x00\x00\x00\xaaiq\xde\x00\x00\x01\xafIDATx\xda\xed\xda\xbdJ\x03A\x14\x86\xe17"
			.. "\x16\x22\x16\xfe\x5c\x84\x85\x88?\x9d\x82\x01!X\xa4J\x15/B+\xed\xf4\x0ab\xa7\x9d"
			.. "\x17`\xa1\xad\x85\x88\x08\xa2\xa4L\x13\x0b+\x0b\x0b\xd16\x22v\x82\xc7\xc2Y\x081"
			.. "\xda\xed\xcc\xc1\xf9\x06\xb6\x99f\xf3=\x99\xdd\x9d=g+fF\xcec\x84\xcc\x87\x00\x04"
			.. " \x00\x01\x08@\x00\x02\x10\x80\x00\x04 \x00\x01\x08\xc0\xd1\x98\xcc\x19\xa0\x09<"
			.. "\x02\xb39\x024\x81S`\x1a\xb8\x05f\xca>a\xc5QEh#\x84\xef\xffS\x9e\x81y\xa0\xf7"
			.. "\xdfW@\x038\x19\xf2{\x8e\xcb\x0c\x0f\x80\x99\xa5>\x1af\xf6a?G+\xc6\xf9\xb3\x0e"
			.. "\x9f\x1a\xa0\x9e:\xbc\x99%\xbb\x09\xd6\x813`t`\xfe\x10\xd8\xf9\xef\x1b!7\xe1S<"
			.. "\x06k\xc0\x85\x97\xf0\xb1W@\x0d8\xf7\x14>&@\x11~\xccS\xf8X\x97@\x15\xb8\xf2\x18>"
			.. "\xc6\x0a\xa8\x02\x97^\xc3\x97\x0dP\x84\x1f\xf7\x1a\xbe\xccK`\x19\xb8\x1e\x12\xfe"
			.. "\x08\xd8\xca\xa1 \xf2\x19\x8el+B\x9dp\xe7\x7f\x1f\x98\xdf\x04\x0er)\x89\x15\x08o"
			.. "\x03\xf3\xdb\x9e\x10\xca~\x0at\x80u\xcf\x08\xb1\xb6\xc2K\xa1\xc45\xe1\xed\x89"
			.. "\x10k'\xd8\x05\xd6<\xae\x84\x98\xef\x02.\x11b\xbf\x0e\xbbCHQ\x0f\xf8\x0b\xa1\x95"
			.. "Kg\xe87\x84\xdd\xd8\x08)\xcb\xe2\x05B/%B\xea\xbe@7l\x96\x92!x\xe9\x0c\xcd\x01m"
			.. "\xbe[b\xfdc\x1f\xd8\xcb\xa55\xb6\x08\xdc\x00S}sO\xc0\x02\xf0\x9aCs\xf4.\xd4\x10"
			.. "\x8a\xcb\xe1\x01X)3\xbc\xc7\xee\xf0}\xb81\xb6\x81U\xe0%\xa7\xee\xb0\xbe\x10\x11"
			.. "\x80\x00\x04 \x00\x01\x08@\x00\x02\x10\x80\x00\x04 \x00\x01\x08 \xce\xf8\x02|"
			.. "\xf5\xb6Q\x8f`_q\x00\x00\x00\x00IEND\xaeB`\x82",
	} :: { [string]: string })

	local LINE_KEYS: { [any]: { [number]: { [string]: boolean } } } = setmetatable({}, { __mode = "k" }) :: any

	local PANEL_KEYS: { [any]: { panel: boolean } } = setmetatable({}, { __mode = "k" }) :: any

	local THEME_FIELDS = table.freeze({
		{ key = "background", label = "Background" },
		{ key = "bar", label = "Bars" },
		{ key = "line", label = "Lines" },
		{ key = "rowLine", label = "Thin lines" },
		{ key = "text", label = "Text" },
		{ key = "subtext", label = "Secondary text" },
		{ key = "disabled", label = "Greyed-out text" },
		{ key = "placeholder", label = "Placeholder text" },
		{ key = "accent", label = "Accent" },
		{ key = "onAccent", label = "On the accent" },
		{ key = "field", label = "Fields" },
		{ key = "fieldBorder", label = "Field borders" },
		{ key = "hover", label = "Hover" },
		{ key = "press", label = "Press" },
		{ key = "active", label = "Selected" },
		{ key = "outline", label = "Outlines" },
		{ key = "track", label = "Slider track" },
		{ key = "off", label = "Switch off" },
		{ key = "warn", label = "Warning" },
		{ key = "bad", label = "Error" },
		{ key = "good", label = "Done" },
		{ key = "barTop", label = "Bars, top" },
		{ key = "surface", label = "Sections" },
		{ key = "surfaceTop", label = "Sections, top" },
		{ key = "panelLine", label = "Section borders" },
		{ key = "edge", label = "Section top edge" },
		{ key = "popup", label = "Lists and cards" },
		{ key = "popupLine", label = "List borders" },
	} :: { { key: string, label: string } })

	local PICTURES_VERSION = 2

	local CRC_TABLE: { number } = {}
	for index = 0, 255 do
		local value = index
		for _ = 1, 8 do
			if bit32.band(value, 1) == 1 then
				value = bit32.bxor(0xEDB88320, bit32.rshift(value, 1))
			else
				value = bit32.rshift(value, 1)
			end
		end
		CRC_TABLE[index + 1] = value
	end
	table.freeze(CRC_TABLE)

	local GRIP_SPOTS = table.freeze({ { 0, 0 }, { 4, 0 }, { 8, 0 }, { 0, 4 }, { 4, 4 }, { 0, 8 } })

	local NO_TINT = Color3.new(1, 1, 1)

	local KEY_CHARS: { [string]: { string } } = {
		Space = { " ", " " },
		Zero = { "0", ")" },
		One = { "1", "!" },
		Two = { "2", "@" },
		Three = { "3", "#" },
		Four = { "4", "$" },
		Five = { "5", "%" },
		Six = { "6", "^" },
		Seven = { "7", "&" },
		Eight = { "8", "*" },
		Nine = { "9", "(" },
		Minus = { "-", "_" },
		Equals = { "=", "+" },
		LeftBracket = { "[", "{" },
		RightBracket = { "]", "}" },
		Semicolon = { ";", ":" },
		Quote = { "'", '"' },
		Comma = { ",", "<" },
		Period = { ".", ">" },
		Slash = { "/", "?" },
		BackSlash = { "\\", "|" },
		Backquote = { "`", "~" },
		KeypadZero = { "0", "0" },
		KeypadOne = { "1", "1" },
		KeypadTwo = { "2", "2" },
		KeypadThree = { "3", "3" },
		KeypadFour = { "4", "4" },
		KeypadFive = { "5", "5" },
		KeypadSix = { "6", "6" },
		KeypadSeven = { "7", "7" },
		KeypadEight = { "8", "8" },
		KeypadNine = { "9", "9" },
		KeypadPeriod = { ".", "." },
		KeypadMinus = { "-", "-" },
		KeypadPlus = { "+", "+" },
		KeypadMultiply = { "*", "*" },
		KeypadDivide = { "/", "/" },
	}
	for index = 1, 26 do
		local letter = string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZ", index, index)
		KEY_CHARS[letter] = { string.lower(letter), letter }
	end
	table.freeze(KEY_CHARS)

	local PAINT_PROPERTIES = table.freeze({
		BackgroundColor3 = true,
		BackgroundTransparency = true,
		TextColor3 = true,
		TextTransparency = true,
		ImageColor3 = true,
		ImageTransparency = true,
	} :: { [string]: boolean })

	local EDGE_NAMES = table.freeze({ "edgeTop", "edgeBottom" })

	local WINDOW_SCOPES = table.freeze({ "frame", "content", "search", "popup", "panel", "tip" })

	local SCROLL_KINDS = table.freeze({
		row = true,
		card = true,
		content = true,
		slider = true,
		sliderValue = true,
		sectionHeader = true,
		window = true,
	} :: { [string]: boolean })

	local ROW_PART_KINDS = table.freeze({
		keyChip = true,
		colorField = true,
		colorPanel = true,
		colorArea = true,
		colorHue = true,
		popup = true,
		popupItem = true,
		popupClear = true,
		popupSearch = true,
	} :: { [string]: boolean })

	local TEXT_LIMIT = 60
	local NUMBER_LIMIT = 24

	type Rect = { x: number, y: number, w: number, h: number }

	type FontRef = Enum.Font

	type ActionSpec = {
		id: string,
		label: string,
		keys: { string },
		context: string,
		repeats: boolean,
	}

	type Binding = {
		key: Enum.KeyCode,
		ctrl: boolean,
		shift: boolean,
		alt: boolean,
	}

	type Theme = {
		name: string,
		background: Color3,
		bar: Color3,
		line: Color3,
		rowLine: Color3,
		text: Color3,
		subtext: Color3,
		disabled: Color3,
		placeholder: Color3,
		accent: Color3,
		onAccent: Color3,
		field: Color3,
		fieldBorder: Color3,
		hover: Color3,
		press: Color3,
		active: Color3,
		outline: Color3,
		track: Color3,
		off: Color3,
		warn: Color3,
		bad: Color3,
		good: Color3,
		barTop: Color3,
		surface: Color3,
		surfaceTop: Color3,
		panelLine: Color3,
		edge: Color3,
		popup: Color3,
		popupLine: Color3,
	}

	type Metrics = {
		touch: boolean,
		row: number,
		header: number,
		title: number,
		tabs: number,
		pages: number,
		pad: number,
		text: number,
		small: number,
		titleText: number,
		mono: number,
		switchW: number,
		switchH: number,
		knob: number,
		track: number,
		popupRow: number,
		popupMax: number,
		button: number,
		grip: number,
		edge: number,
		arrow: number,
		gap: number,
		sliderRow: number,
		field: number,
		separator: number,
		iconButton: number,
	}

	type Settings = {
		theme: string,
		accent: string,
		density: string,
		touchLayout: string,
		reduceMotion: boolean,
		scroll: string,
		scrollSpeed: string,
		opacity: string,
		keys: { [string]: { string } },
		winX: number?,
		winY: number?,
		winW: number?,
		winH: number?,
		minimized: boolean,
		custom: { [string]: string },
		folded: { [string]: boolean },
	}

	type Command = {
		kind: string,

		ax: number,
		ay: number,
		bx: number,
		by: number,
		lane: any,
		rotation: number,
		color: Color3,
		opacity: number,
		text: string,
		size: number,
		font: FontRef,
		z: number,
		group: any,
		part: number,
		tween: number,
		tweenMove: boolean,
		easing: string,
		gradient: number,
		scope: any,
		runOut: number,
		reveal: number,
		grow: string?,
		loop: number,
		loopMove: number,
		loopColor: Color3?,

		rectX: number,
		rectY: number,
		rectW: number,
		rectH: number,
		pixel: boolean,
	}

	type Motion = { duration: number, dx: number, dy: number, delay: number }

	type TweenRun = {
		tween: any,
		goals: { [string]: any },
		start: number,
		ends: number,
		easing: string,
	}

	type Canvas = {
		commands: { Command },
		count: number,
		alpha: number,
		layer: number,
		part: number,
		group: any,
		tween: number,
		tweenMove: boolean,
		moveOk: boolean,
		easing: string,
		scope: any,
		runOut: number,
		reveal: number,
		loop: number,
		loopMove: number,
		loopColor: Color3?,
		gradient: number,
		minTween: number,
		enters: { [any]: Motion },
		exits: { [any]: Motion },
		lane: any,
		groupLane: any,
		dx: number,
		dy: number,
		lanes: { [any]: LaneInfo },
	}

	type LaneInfo = {
		x: number,
		y: number,
		w: number,
		h: number,
		ox: number,
		oy: number,
		z: number,

		motion: Motion?,
		moves: boolean,
		enters: boolean,
	}

	type Renderer = {
		name: string,
		present: (canvas: Canvas) -> (),
		healthy: (watching: boolean) -> boolean,
		objects: () -> number,
		stale: () -> boolean,
		due: () -> number,
		tweens: () -> number,
		shiftLane: (key: any, ox: number, oy: number) -> boolean,
		laneReady: (key: any) -> boolean,
		dropLane: (key: any) -> (),
		nudge: (group: any, part: number, x: number, y: number) -> boolean,
		destroy: () -> (),
	}

	type Region = {
		kind: string,
		x: number,
		y: number,
		w: number,
		h: number,
		window: Window?,
		control: Control?,
		index: number,
		lane: Window?,

		need: number,
	}

	type Choice = { text: string, value: any, dim: boolean?, description: string? }

	type ToggleState = { on: boolean, fill: number }

	type SliderState = {
		value: number,
		high: number?,
		min: number,
		max: number,
		step: number,
		format: ((value: number) -> string)?,
		prefix: string,
		suffix: string,
	}

	type ColorState = { value: Color3, h: number, s: number, v: number }

	type InputState = { value: string, placeholder: string, paste: boolean, maxLength: number }

	type ColorGeometry = { x: number, y: number, w: number, h: number, barX: number, barW: number }

	type DropdownState = {
		choices: { Choice },
		index: number,
		search: boolean,
		placeholder: string?,
		emptyText: string,
		onHighlight: ((value: any, choice: any) -> ())?,
		multi: boolean,
		selected: { [any]: boolean },
		picks: { Choice },
		limit: number?,
		room: number?,
	}

	type KeybindState = { key: Enum.KeyCode? }

	type ButtonState = {
		confirm: string?,
		armedAt: number?,
		busy: boolean,
		running: boolean,
		done: string?,
		flashText: string?,
		flashUntil: number,
	}

	type LabelRun = { text: string, color: Color3? }

	type LabelSegment = { text: string, color: Color3?, x: number }

	type GridLayer = {
		image: string,
		rectOffset: Vector2?,
		rectSize: Vector2?,
		color: Color3?,
		scale: number?,
		pixel: boolean?,
	}

	type GridCard = {
		key: any,
		title: string,
		detail: string?,
		note: string?,
		image: (string | { GridLayer })?,
		dim: boolean?,
	}
	type GridState = {
		cards: { GridCard },
		cardWidth: number,
		emptyText: string,
		notes: boolean,
		owners: { [any]: { card: boolean } },
	}

	type LayoutItem = {
		kind: string,
		section: Section,
		control: Control?,
		x: number,
		y: number,
		w: number,
		h: number,
		key: any,
		lines: { string }?,

		segments: { LabelSegment }?,
		first: boolean?,
		last: boolean?,
		tip: { string }?,
		tipH: number?,
		panelH: number?,
		cells: { number }?,
	}

	type PageLayout = {
		items: { LayoutItem },
		order: { LayoutItem },
		columns: number,
		columnWidth: number,
		height: number,
		width: number,
		key: string,
	}

	type Popup = {
		kind: string,
		window: Window,
		control: Control?,
		choices: { string },
		shown: { number },
		filter: string,
		searchable: boolean,
		rows: number,
		listTop: number,
		current: number,
		highlight: number,
		scroll: number,
		x: number,
		y: number,
		w: number,
		h: number,
		closing: boolean,
		keys: { [number]: { slot: number } },
		fullRows: number,
		bottom: number,
		upward: boolean,
		room: number,
		fieldTop: number,
		fieldBottom: number,
		footer: number,
		hovered: number?,
		fieldW: number?,
		anchor: number?,
		screen: Rect?,
		drawnAt: number?,
		followed: boolean?,
	}

	type Editing = {
		id: number,

		mode: string,
		index: number?,
		window: Window,
		control: Control?,
		text: string,
		original: string,
		cursor: number,
		selection: number,
		pad: boolean,
		padLayer: string,
		padShift: boolean,
		view: TypedView?,
		box: boolean,
		limit: number,
	}

	type TypedView = { x: number, first: number, size: number, weight: string }

	type PadKey = { label: string, char: string?, action: string, weight: number }

	type Press = {
		input: InputObject,
		start: Vector2,
		last: Vector2,
		mode: string,
		window: Window?,
		control: Control?,
		hitKind: string,
		hitTarget: unknown,
		caught: boolean,
		movedAt: number,
		sampleAt: number,
		sampleY: number,
		velocity: number,
		began: number,
		held: boolean,
		tipControl: Control?,
		foldTip: Control?,
	}

	type Drag = {
		kind: string,
		window: Window,
		control: Control?,
		moved: boolean,
		edge: string,
		startPoint: Vector2,
		point: Vector2,
		startRect: Rect,
		barX: number,
		barW: number,
		index: number,
		grabbed: boolean,
	}

	type GuiBridge = {
		screen: ScreenGui,
		host: Frame,
		input: TextBox?,
		shields: { TextButton },
		shieldKeys: { string },
		catcher: TextButton?,
		origin: Frame?,
		safeTopLeft: Frame?,
		safeBottomRight: Frame?,
	}

	type Held = {
		key: Enum.KeyCode,
		action: string,
		nextAt: number,
		interval: number,
	}

	type AnimState = { target: number, seen: number, flash: number }

	type SearchState = {
		text: string,
		page: Page,
		stale: boolean,
		rows: { [Page]: Control },
		sections: { [string]: Section },
		shown: { [Control]: boolean },
	}

	type Toast = {
		window: Window,
		title: string,
		text: string,
		kind: string,
		born: number,
		duration: number,
		closing: boolean,
		closedAt: number?,
		shownAt: number?,
		lastY: number?,
		lines: { string }?,
	}

	type ToastSlot = { x: number, y: number, w: number, h: number, index: number, window: Window }

	type NotifyOptions = {
		title: string?,
		kind: string?,
		duration: number?,
	}

	type StatusEntry = { id: string, text: string, color: Color3?, page: Page }

	type PromptKey = { key: string, text: string, callback: (() -> ())? }

	type PromptSpec = { title: string?, lines: { string }?, keys: { PromptKey } }

	type PromptEntry = {
		id: string,
		page: Page,
		window: Window,
		title: string,
		lines: { string },
		keys: { PromptKey },
		shownAt: number?,
	}

	type TaskOptions = { total: number?, onStop: (() -> ())? }

	type TaskUpdate = {
		title: string?,
		phase: string?,
		detail: string?,
		done: number?,
		total: number?,
	}

	type IconCache = { [string]: string }

	type Stats = {
		frames: number,
		average: number,
		worst: number,
		commands: number,
		objects: number,
		tweens: number,
		renderer: string,
		font: string,
	}

	type WidthCache = { [FontRef]: { [number]: { [string]: number } } }

	type TextMeasureFields = {
		_widths: WidthCache,
		_older: WidthCache,
		_heights: { [FontRef]: { [number]: number } },
		_entries: number,
		_misses: number,
		_estimate: boolean,
	}

	local Janitor = {}
	Janitor.__index = Janitor
	type Janitor = typeof(setmetatable({} :: { _tasks: { () -> () } }, Janitor))

	local TextMeasure = {}
	TextMeasure.__index = TextMeasure
	type TextMeasure = typeof(setmetatable({} :: TextMeasureFields, TextMeasure))

	local Control = {}
	Control.__index = Control
	local Section = {}
	Section.__index = Section
	local Page = {}
	Page.__index = Page
	local Tab = {}
	Tab.__index = Tab
	local Window = {}
	Window.__index = Window
	local Runtime = {}
	Runtime.__index = Runtime
	local Task = {}
	Task.__index = Task

	type TaskFields = {
		page: Page,
		window: Window,
		title: string,
		phase: string,
		detail: string,
		done: number,
		total: number,
		onStop: (() -> ())?,
		stopped: boolean,
		finished: boolean,
		ok: boolean,
		born: number,
		endedAt: number?,
		closing: boolean,
		closedAt: number?,
		shownAt: number?,
		lastY: number?,
		destroyed: boolean,
	}
	type Task = typeof(setmetatable({} :: TaskFields, Task))

	type ControlFields = {
		section: Section,

		kind: string,
		text: string,
		description: string?,
		id: string?,
		enabled: boolean,
		reason: string?,
		visible: boolean,
		color: Color3?,
		runs: { LabelRun }?,
		grid: GridState?,
		callback: ((...any) -> ())?,
		listeners: { (...any) -> () },
		toggle: ToggleState?,
		slider: SliderState?,
		dropdown: DropdownState?,
		keybind: KeybindState?,
		button: ButtonState?,
		submenu: Page?,
		target: Page?,
		picker: ColorState?,
		input: InputState?,
		linkKey: Enum.KeyCode?,
		keyCallback: ((...any) -> ())?,
		keyNote: number?,
		pressCallback: (() -> ())?,
		tintKind: string?,
		tintUntil: number,
		rippleX: number?,
		destroyed: boolean,
	}
	type Control = typeof(setmetatable({} :: ControlFields, Control))

	type SectionFields = {
		page: Page,
		name: string?,
		controls: { Control },
		visible: boolean,
		collapsible: boolean,
		collapsed: boolean,
		foldedAtStart: boolean,
		foldKey: string?,
		headerId: number,
		destroyed: boolean,
	}
	type Section = typeof(setmetatable({} :: SectionFields, Section))

	type PageFields = {
		window: Window,
		tab: Tab?,
		owner: Control?,
		keyPath: string,
		name: string,
		title: string,
		sections: { Section },
		implicit: Section?,
		scroll: number,
		scrollTarget: number,
		layout: PageLayout?,
		layoutDirty: boolean,
		drawnScroll: number,
		scrolledAt: number,
		keptScroll: number?,
		keptUntil: number,
		janitor: Janitor,
		destroyed: boolean,
	}
	type Page = typeof(setmetatable({} :: PageFields, Page))

	type TabFields = {
		window: Window,
		name: string,
		pages: { Page },
		pageIndex: number,
		implicit: Page?,
		builtin: boolean,
		destroyed: boolean,
	}
	type Tab = typeof(setmetatable({} :: TabFields, Tab))

	type FastScroll = {
		ok: boolean,
		build: number,
		page: Page?,
		layout: PageLayout?,
		scroll: number,
		over: number,
		top: number,
		bottom: number,
		zone: number,
		strength: number,
		fade: { [number]: boolean },
		fadeFixed: boolean,
		strip: { number },

		maxScroll: number,
		contentH: number,
		lane: any,
		ox: number,
		oy: number,
		barKey: any,
		barPart: number,
		barX: number,
		barH: number,
	}

	type RowLane = { info: LaneInfo, used: boolean, liftX: number, liftY: number }

	type WindowFields = {
		runtime: Runtime,
		id: string,
		title: string,
		subtitle: string,
		folder: string,
		settings: Settings,
		theme: Theme,
		metrics: Metrics,
		bindings: { [string]: { Binding } },
		tabs: { Tab },
		tabIndex: number,
		tabOffset: number,
		pageOffset: number,
		stack: { Page },
		opened: boolean,
		minimized: boolean,
		keys: { [string]: { name: string } },
		drawnOpen: boolean,
		drawnFolded: boolean,
		drawnSearch: boolean,
		drawnPopup: Popup?,
		pageEnter: boolean,
		popupGhosts: { { rect: Rect, ends: number } },
		chipTexts: { [Control]: string },
		picking: Control?,
		tip: Control?,
		slideRows: boolean,
		snapRows: boolean,

		themeShift: boolean,
		drawnPicking: Control?,
		crossTexts: { [any]: { texts: { string }, rels: { number }, active: number } },

		edgeAt: number,
		sliderRooms: { [Control]: { key: string, width: number } },
		sliderGlides: { [any]: number },
		sliderFollowing: { [any]: boolean },
		sliderColumn: number,
		typingMode: string,
		drawnTip: Control?,
		reveal: Control?,
		revealUntil: number,
		appearing: { [any]: number },
		rowSpots: { [any]: { x: number, y: number, w: number, h: number, build: number } },
		rowsAt: number,
		laneSlot: number,
		lanePage: Page?,
		rowLanes: { RowLane },
		laneShift: number,
		laneTop: number,
		laneBottom: number,
		laneClear: number,

		laneMotionUntil: number,
		barFadeAt: number,
		fastScroll: FastScroll,
		rect: Rect,
		docked: boolean,
		touchLayout: boolean,
		search: SearchState?,
		colorGeometry: ColorGeometry?,
		themeRows: { [string]: Control },
		fillsMoving: boolean,
		armed: Control?,
		popup: Popup?,
		settingsTab: Tab?,
		lastTab: number,
		stripUnmarked: boolean,
		rendererRow: Control?,
		fontRow: Control?,
		saveQueued: boolean,
		hadSave: boolean,
		contentRect: Rect,
		sliderBars: { [Control]: { x: number, w: number } },
		headerSlots: { [number]: Section },
		sectionCounter: number,
		foldingRows: boolean,
		searchWidth: number,
		statuses: { StatusEntry },
		profile: Profile?,
		highlightOwner: Control?,
		highlightValue: any,
		janitor: Janitor,
		cleanups: { () -> () },
		themeListeners: { (colors: { [string]: Color3 }) -> () },
		destroyed: boolean,
	}
	type Window = typeof(setmetatable({} :: WindowFields, Window))

	type RuntimeFields = {
		windows: { Window },
		focused: Window?,
		janitor: Janitor,
		canvas: Canvas,
		measure: TextMeasure,
		renderer: Renderer,
		gui: GuiBridge?,
		regions: { Region },
		regionCount: number,
		shields: { Rect },
		shieldCount: number,
		deferred: { () -> () },
		dirty: boolean,
		animating: boolean,
		wakeAt: number,
		now: number,
		frame: number,
		frameDt: number,
		viewport: Vector2,
		viewportDirty: boolean,
		viewportSignature: string,
		inset: number,
		safe: Rect,
		touchOffset: Vector2,
		touchDevice: boolean,
		windowFocused: boolean,
		cameraConnection: RBXScriptConnection?,
		bound: boolean,
		boundSignature: string,
		navAction: string,
		mouseDown: boolean,
		mousePoint: Vector2?,
		mouseAction: string,
		mouseHeld: boolean,
		mouseFreed: { behavior: Enum.MouseBehavior, locks: number }?,
		iconBefore: boolean?,
		catcherShown: boolean,
		pressAt: number,
		mouse2At: number,
		menuWheelAt: number,
		mouseOffset: Vector2?,
		liveSeen: Vector2?,
		ownSeen: Vector2?,
		mouseFrozen: boolean,
		frozenCount: number,
		frozenFrame: number,
		captureAction: string,
		builds: number,
		painter: Painter,
		navKey: Enum.KeyCode?,
		navFrame: number,
		held: Held?,
		drag: Drag?,
		press: Press?,
		hoverRegion: Region?,
		toasts: { Toast },
		tasks: { Task },
		prompts: { PromptEntry },
		promptsGone: { PromptEntry },
		taskSlots: { Task },
		cardsTop: number?,
		cardsLeft: number,
		cardsRight: number,
		promptSlots: { { prompt: PromptEntry, key: number } },
		icons: IconCache,
		pictures: { [string]: string | boolean },
		statsListeners: { (stats: Stats) -> () },
		fontEpoch: number,
		anims: { [any]: { [string]: AnimState } },
		statTweens: number,
		lastTouchAt: number,
		flingVelocity: number,
		flingWindow: Window?,
		scrollMoved: boolean,
		laneWindow: Window?,
		laneNeed: number,
		scrollPending: number,
		editing: Editing?,
		editCounter: number,
		editAction: string,
		repeatKey: Enum.KeyCode?,
		repeatPad: number?,
		repeatAt: number,
		capsOn: boolean,
		padKeys: { [number]: PadKey },
		padOwners: { [number]: { [string]: boolean } },
		clickAt: number,
		clickX: number,
		focusId: number,
		capturing: Control?,
		capturedAt: number,
		pressX: number?,
		tipFor: Control?,
		tipWindow: Window?,
		tipAt: number,
		linked: { [Control]: boolean },
		linkAction: string,
		linkSignature: string,
		captureLink: boolean,
		captureNote: string?,
		captureConflict: { key: Enum.KeyCode, other: Control }?,
		wheelAt: number,
		wheelCarry: number,
		statFrames: number,
		statTotal: number,
		statWorst: number,
		statSince: number,
		lastStats: Stats,
		warned: { [string]: boolean },
		destroyed: boolean,
	}
	type Runtime = typeof(setmetatable({} :: RuntimeFields, Runtime))

	type Profile = {
		name: string,

		picture: string?,
		endsAt: number?,
		shown: string?,
	}

	type WindowOptions = {
		typing: string?,
		id: string?,
		title: string?,
		subtitle: string?,
		folder: string?,
		key: string?,
		open: boolean?,
		settings: boolean?,
		theme: string?,
	}

	type ControlOptions = {
		description: string?,
		id: string?,
		enabled: boolean?,
		reason: string?,
		visible: boolean?,
		color: Color3?,
		confirm: (boolean | string)?,
		min: number?,
		max: number?,
		step: number?,
		search: boolean?,

		placeholder: string?,
		emptyText: string?,

		onHighlight: ((value: any, choice: any) -> ())?,
		paste: boolean?,
		maxLength: number?,
		key: (string | Enum.KeyCode)?,
		onKey: ((key: Enum.KeyCode?) -> ())?,
		busy: boolean?,
		done: string?,
		onPress: (() -> ())?,
		format: ((value: number) -> string)?,
		prefix: string?,
		suffix: string?,
		limit: number?,
		runs: { LabelRun }?,
		cardWidth: number?,
	}

	type SectionOptions = {
		collapsible: boolean?,
		collapsed: boolean?,
	}

	local function try(fn: (...any) -> ...any, ...: any): (boolean, any)
		return pcall(fn, ...)
	end

	local function setIdentity(): ()
		if setthreadidentity then

			pcall(setthreadidentity, 8)
		end
	end

	local function traceback(message: any): string
		return debug.traceback(tostring(message), 2)
	end

	local function report(message: string): ()
		local ok, genv = pcall(getgenv)
		if ok and type(genv) == "table" and genv.VeyraDev == true then
			warn(message)
		end
	end

	local function spawnCallback(label: string, callback: ((...any) -> ())?, ...: any): ()
		if callback == nil then
			return
		end
		local fn = callback
		task.defer(function(...: any)
			setIdentity()
			local result = table.pack(xpcall(fn, traceback, ...))
			if not result[1] then
				report(`{label}: {result[2]}`)
			end
		end, ...)
	end

	local function contains(rect: Rect, point: Vector2): boolean
		return point.X >= rect.x
			and point.X < rect.x + rect.w
			and point.Y >= rect.y
			and point.Y < rect.y + rect.h
	end

	local function isFinite(value: number): boolean
		return value == value and value ~= math.huge and value ~= -math.huge
	end

	local function approach(
		current: number,
		target: number,
		rate: number,
		dt: number,
		epsilon: number
	): number
		local value = target + (current - target) * math.exp(-rate * dt)
		if math.abs(value - target) <= epsilon then
			return target
		end
		return value
	end

	local function stepDecimals(step: number): number
		local decimals = 0
		local scaled = step
		while decimals < 6 and math.abs(scaled - math.round(scaled)) > 1e-7 do
			decimals += 1
			scaled *= 10
		end
		return decimals
	end

	local function formatNumber(value: number, step: number?): string
		local decimals = if step then stepDecimals(step) else 0
		if step == nil then
			if value == math.floor(value) then
				return tostring(math.floor(value))
			end
			local text = string.format("%.3f", value)
			text = string.gsub(text, "0+$", "")
			text = string.gsub(text, "%.$", "")
			return text
		end
		if decimals == 0 then
			return tostring(math.round(value))
		end
		return string.format(`%.{decimals}f`, value)
	end

	local function isTouchDevice(): boolean
		return UserInputService.TouchEnabled == true and UserInputService.MouseEnabled ~= true
	end

	local function keyLabel(key: Enum.KeyCode): string
		local name = key.Name
		return Config.KEY_LABELS[name] or name
	end

	local function bindingLabel(binding: Binding): string
		local parts = {}
		if binding.ctrl then
			table.insert(parts, "Ctrl")
		end
		if binding.shift then
			table.insert(parts, "Shift")
		end
		if binding.alt then
			table.insert(parts, "Alt")
		end
		table.insert(parts, keyLabel(binding.key))
		return table.concat(parts, "+")
	end

	local function keyCodeNamed(name: string): Enum.KeyCode?
		local ok, key = pcall(function(): Enum.KeyCode
			return (Enum.KeyCode :: any)[name]
		end)
		if ok and typeof(key) == "EnumItem" then
			return key
		end
		return nil
	end

	local function parseBinding(spec: string | Enum.KeyCode): Binding?
		if typeof(spec) == "EnumItem" then
			return { key = spec, ctrl = false, shift = false, alt = false }
		end
		if type(spec) ~= "string" then
			return nil
		end
		local binding: Binding? = nil
		local ctrl, shift, alt = false, false, false
		for part in string.gmatch(spec, "[^+]+") do
			local name = string.gsub(part, "%s", "")
			if name == "Ctrl" or name == "Control" then
				ctrl = true
			elseif name == "Shift" then
				shift = true
			elseif name == "Alt" then
				alt = true
			else
				local key = keyCodeNamed(name)
				if key == nil then
					return nil
				end
				binding = { key = key, ctrl = false, shift = false, alt = false }
			end
		end
		if binding then
			binding.ctrl = ctrl
			binding.shift = shift
			binding.alt = alt
		end
		return binding
	end

	local function isKeyDown(key: Enum.KeyCode): boolean
		local ok, down = pcall(function(): boolean
			return UserInputService:IsKeyDown(key)
		end)
		return ok and down == true
	end

	local function modifiersHeld(): (boolean, boolean, boolean)
		local ctrl = isKeyDown(Enum.KeyCode.LeftControl) or isKeyDown(Enum.KeyCode.RightControl)
		local shift = isKeyDown(Enum.KeyCode.LeftShift) or isKeyDown(Enum.KeyCode.RightShift)
		local alt = isKeyDown(Enum.KeyCode.LeftAlt) or isKeyDown(Enum.KeyCode.RightAlt)
		return ctrl, shift, alt
	end

	local function newJanitor(): Janitor
		return setmetatable({ _tasks = {} }, Janitor)
	end

	local function cleanupMethod(object: any): string?
		for _, name in Config.CLEANUP_METHODS do
			local ok, method = pcall(function(): any
				return object[name]
			end)
			if ok and type(method) == "function" then
				return name
			end
		end
		return nil
	end

	function Janitor.give(self: Janitor, item: unknown): boolean
		local cleanup: (() -> ())? = nil
		if typeof(item) == "RBXScriptConnection" then
			local connection: RBXScriptConnection = item
			cleanup = function()
				connection:Disconnect()
			end
		elseif typeof(item) == "Instance" then
			local instance: Instance = item
			cleanup = function()
				instance:Destroy()
			end
		elseif type(item) == "thread" then
			local thread: thread = item
			cleanup = function()
				if coroutine.status(thread) ~= "dead" then
					pcall(task.cancel, thread)
				end
			end
		elseif type(item) == "function" then
			cleanup = item :: () -> ()
		elseif item ~= nil then
			local object: any = item
			local method = cleanupMethod(object)
			if method then
				cleanup = function()
					object[method](object)
				end
			end
		end
		if cleanup == nil then
			return false
		end
		table.insert(self._tasks, cleanup)
		return true
	end

	function Janitor.destroy(self: Janitor): ()
		local tasks = self._tasks
		self._tasks = {}
		for index = #tasks, 1, -1 do
			local ok, err = try(tasks[index])
			if not ok then
				report(`cleanup failed: {err}`)
			end
		end
	end

	local function hex(code: string): Color3
		return Color3.fromHex(code)
	end

	local function newTheme(name: string, colors: { [string]: string }): Theme
		local theme: { [string]: any } = { name = name }
		for key, code in colors do
			theme[key] = hex(code)
		end
		theme.warn = theme.warn or hex("#f2b33d")
		theme.bad = theme.bad or hex("#f05d6c")
		theme.good = theme.good or hex("#3dd68c")
		return table.freeze(theme) :: any
	end

	local Themes: { Theme } = table.freeze({
		newTheme("Midnight", {
			background = "#0a111e",
			bar = "#111a2b",
			barTop = "#17233a",
			line = "#1f2c42",
			rowLine = "#172338",
			text = "#e6ecf5",
			subtext = "#8d9bb2",
			disabled = "#5f6d85",
			placeholder = "#56637a",
			accent = "#00d9b0",
			onAccent = "#06121c",
			field = "#09101c",
			fieldBorder = "#22324b",
			hover = "#162239",
			press = "#0d1626",
			active = "#172338",
			outline = "#34475f",
			track = "#1c2940",
			off = "#6a7a93",
			surface = "#0f1827",
			surfaceTop = "#121c2e",
			panelLine = "#1b283e",
			edge = "#27374f",
			popup = "#142036",
			popupLine = "#2a3b56",
		}),
		newTheme("Abyss", {
			background = "#05080f",
			bar = "#0b111d",
			barTop = "#0f1626",
			line = "#18223a",
			rowLine = "#111a28",
			text = "#e3e9f2",
			subtext = "#8592a8",
			disabled = "#58647b",
			placeholder = "#4f5b71",
			accent = "#00d9b0",
			onAccent = "#04080f",
			field = "#04070d",
			fieldBorder = "#1c283b",
			hover = "#101827",
			press = "#070c15",
			active = "#121b2b",
			outline = "#2d3c54",
			track = "#161f30",
			off = "#606f87",
			surface = "#0a0f1a",
			surfaceTop = "#0d1422",
			panelLine = "#151e2e",
			edge = "#1f2b3e",
			popup = "#0f1726",
			popupLine = "#223047",
		}),
		newTheme("Dusk", {
			background = "#10121e",
			bar = "#161929",
			barTop = "#1c1f33",
			line = "#262a40",
			rowLine = "#1d2033",
			text = "#e8e9f4",
			subtext = "#9599b5",
			disabled = "#666a88",
			placeholder = "#5c607c",
			accent = "#9b87f5",
			onAccent = "#10121e",
			field = "#0d0f19",
			fieldBorder = "#2b2f48",
			hover = "#1c1f33",
			press = "#121423",
			active = "#20233a",
			outline = "#3d4262",
			track = "#23263b",
			off = "#747896",
			surface = "#141726",
			surfaceTop = "#181b2d",
			panelLine = "#222538",
			edge = "#2e3249",
			popup = "#1a1d31",
			popupLine = "#34384f",
		}),
		newTheme("Graphite", {
			background = "#111317",
			bar = "#17191e",
			barTop = "#1d2026",
			line = "#262930",
			rowLine = "#1e2025",
			text = "#ecedef",
			subtext = "#9a9ea6",
			disabled = "#6b6f77",
			placeholder = "#62666e",
			accent = "#1fb4f0",
			onAccent = "#0d1014",
			field = "#0d0e11",
			fieldBorder = "#2e3138",
			hover = "#1c1f24",
			press = "#121418",
			active = "#202328",
			outline = "#474b54",
			track = "#25282e",
			off = "#777b83",
			surface = "#15171b",
			surfaceTop = "#191b20",
			panelLine = "#23262c",
			edge = "#2f3239",
			popup = "#1b1e23",
			popupLine = "#363a41",
		}),
	})

	type Accent = { name: string, color: Color3? }
	local Accents: { Accent } = table.freeze({
		{ name = "Theme", color = nil },
		{ name = "Teal", color = hex("#00d9b0") },
		{ name = "Cyan", color = hex("#1fb4f0") },
		{ name = "Orange", color = hex("#ff8a1f") },
		{ name = "Yellow", color = hex("#ffd21f") },
		{ name = "Violet", color = hex("#9b87f5") },
		{ name = "Green", color = hex("#3dd68c") },
		{ name = "Red", color = hex("#f05d6c") },
		{ name = "White", color = hex("#e6ecf5") },
	} :: { Accent })

	local function themeNamed(name: string): Theme
		for _, theme in Themes do
			if theme.name == name then
				return theme
			end
		end
		return Themes[1]
	end

	local function applyAccent(theme: Theme, accentName: string): Theme
		for _, accent in Accents do
			local color = accent.color
			if accent.name == accentName and color then
				local copy = table.clone(theme)
				copy.accent = color
				return table.freeze(copy)
			end
		end
		return theme
	end

	local function crc32(data: string): number
		local crc = 0xFFFFFFFF
		for index = 1, #data do
			local byte = string.byte(data, index)
			crc =
				bit32.bxor(CRC_TABLE[bit32.band(bit32.bxor(crc, byte), 0xFF) + 1], bit32.rshift(crc, 8))
		end
		return bit32.bxor(crc, 0xFFFFFFFF)
	end

	local function adler32(data: string): number
		local a, b = 1, 0
		for index = 1, #data do
			a = (a + string.byte(data, index)) % 65521
			b = (b + a) % 65521
		end
		return b * 65536 + a
	end

	local function pngChunk(kind: string, data: string): string
		return string.pack(">I4", #data) .. kind .. data .. string.pack(">I4", crc32(kind .. data))
	end

	local function pngSize(width: number, height: number): number
		local raw = (width * 4 + 1) * height
		local blocks = math.max(1, math.ceil(raw / 65535))
		return 8 + (12 + 13) + (12 + 2 + blocks * 5 + raw + 4) + 12
	end

	local function encodePng(width: number, height: number, rows: { string }): string
		local raw = table.create(height)
		for index, row in rows do
			raw[index] = "\0" .. row
		end
		local data = table.concat(raw)
		local blocks = {}
		local position = 1
		while position <= #data do
			local piece = string.sub(data, position, position + 65534)
			position += #piece
			local final = if position > #data then 1 else 0
			table.insert(
				blocks,
				string.pack("<BI2I2", final, #piece, bit32.bxor(#piece, 0xFFFF)) .. piece
			)
		end
		local zlib = "\x78\x01" .. table.concat(blocks) .. string.pack(">I4", adler32(data))
		local header = string.pack(">I4I4BBBBB", width, height, 8, 6, 0, 0, 0)
		return "\x89PNG\r\n\x1a\n"
			.. pngChunk("IHDR", header)
			.. pngChunk("IDAT", zlib)
			.. pngChunk("IEND", "")
	end

	local function fadePng(across: boolean): string
		local size = 64
		if across then
			local pixels = table.create(size)
			for x = 0, size - 1 do
				pixels[x + 1] = string.char(255, 255, 255, math.round((1 - x / (size - 1)) * 255))
			end
			return encodePng(size, 1, { table.concat(pixels) })
		end
		local rows = table.create(size)
		for y = 0, size - 1 do
			rows[y + 1] = string.char(0, 0, 0, math.round(y / (size - 1) * 255))
		end
		return encodePng(1, size, rows)
	end

	local function huePng(width: number): string
		local pixels = table.create(width)
		for x = 0, width - 1 do
			local color = Color3.fromHSV(x / (width - 1) % 1, 1, 1)
			pixels[x + 1] = string.char(
				math.round(color.R * 255),
				math.round(color.G * 255),
				math.round(color.B * 255),
				255
			)
		end
		return encodePng(width, 1, { table.concat(pixels) })
	end

	local function roundMaskPng(size: number): string
		local rows = table.create(size)
		local middle = size / 2
		for y = 0, size - 1 do
			local pixels = table.create(size)
			for x = 0, size - 1 do
				local dx, dy = x + 0.5 - middle, y + 0.5 - middle
				local inside = math.clamp(middle - math.sqrt(dx * dx + dy * dy) + 0.5, 0, 1)
				pixels[x + 1] = string.char(255, 255, 255, math.round((1 - inside) * 255))
			end
			rows[y + 1] = table.concat(pixels)
		end
		return encodePng(size, size, rows)
	end

	local function timeLeftText(left: number): string
		if left <= 0 then
			return "Time's up"
		end
		local function count(amount: number, unit: string): string
			return if amount == 1 then `1 {unit}` else `{amount} {unit}s`
		end
		local function pair(big: number, bigUnit: string, small: number, smallUnit: string): string
			if small == 0 then
				return `{count(big, bigUnit)} left`
			end
			return `{count(big, bigUnit)} {count(small, smallUnit)} left`
		end
		local days, hours = left // 86400, left % 86400 // 3600
		local minutes, seconds = left % 3600 // 60, left % 60
		if days >= 1 then
			return pair(days, "day", hours, "hour")
		elseif hours >= 1 then
			return pair(hours, "hour", minutes, "minute")
		elseif minutes >= 1 then
			return pair(minutes, "minute", seconds, "second")
		end
		return `{count(seconds, "second")} left`
	end

	local function themeCode(theme: Theme): string
		local parts = table.create(#THEME_FIELDS)
		for index, field in THEME_FIELDS do
			parts[index] = ((theme :: any)[field.key] :: Color3):ToHex()
		end
		return "VY1-" .. table.concat(parts)
	end

	local function readThemeCode(code: string): { [string]: string }?
		local digits = string.match(string.lower(code), "vy1%-(%x+)")
		if digits == nil or #digits < #THEME_FIELDS * 6 then
			return nil
		end
		local colors: { [string]: string } = {}
		for index, field in THEME_FIELDS do
			colors[field.key] = string.sub(digits, index * 6 - 5, index * 6)
		end
		return colors
	end

	local function customTheme(colors: { [string]: string }): Theme
		local theme = table.clone(Themes[1]) :: any
		theme.name = "Custom"
		for _, field in THEME_FIELDS do
			local value = colors[field.key]
			if type(value) == "string" and string.match(value, "^%x%x%x%x%x%x$") then
				local ok, color = pcall(Color3.fromHex, value)
				if ok then
					theme[field.key] = color
				end
			end
		end
		return table.freeze(theme) :: Theme
	end

	local function typingLimit(mode: string): number
		if mode == "number" then
			return NUMBER_LIMIT
		elseif mode == "channel" then
			return 3
		elseif mode == "hex" then
			return 6
		elseif mode == "code" then
			return 400
		end
		return TEXT_LIMIT
	end

	local function filterTyped(mode: string, text: string, limit: number?): string
		if mode == "number" then
			text = string.gsub(text, "[^%d%.%-]", "")
		elseif mode == "channel" then
			text = string.gsub(text, "%D", "")
		elseif mode == "hex" then
			text = string.lower((string.gsub(text, "[^%x]", "")))
		end
		local most = limit or typingLimit(mode)
		if #text > most then
			text = string.sub(text, 1, most)

			while #text > 0 do
				local byte = string.byte(text, #text)
				if byte < 0x80 then
					break
				end

				local start = #text
				while
					start > 1
					and string.byte(text, start) >= 0x80
					and string.byte(text, start) < 0xC0
				do
					start -= 1
				end
				local lead = string.byte(text, start)
				local need = if lead >= 0xF0
					then 4
					elseif lead >= 0xE0 then 3
					elseif lead >= 0xC0 then 2
					else 1
				if #text - start + 1 >= need then
					break
				end
				text = string.sub(text, 1, start - 1)
			end
		end
		return text
	end

	local function metricsFor(density: string, touch: boolean): Metrics
		if touch then
			return table.freeze({
				touch = true,
				row = 44,
				header = 36,
				title = 46,
				tabs = 44,
				pages = 48,
				pad = 14,
				text = 15,
				small = 13,
				titleText = 16,
				mono = 14,
				switchW = 40,
				switchH = 22,
				knob = 14,
				track = 150,
				popupRow = 40,
				popupMax = Config.POPUP_ROWS_TOUCH,
				button = 40,
				grip = 22,
				edge = 10,
				arrow = 36,
				gap = 10,
				sliderRow = 58,
				field = 34,
				separator = 30,
				iconButton = 44,
			} :: Metrics)
		end
		if density == "Compact" then
			return table.freeze({
				touch = false,
				row = 26,
				header = 26,
				title = 34,
				tabs = 30,
				pages = 30,
				pad = 10,
				text = 12,
				small = 11,
				titleText = 13,
				mono = 11,
				switchW = 24,
				switchH = 13,
				knob = 7,
				track = 110,
				popupRow = 24,
				popupMax = Config.POPUP_ROWS,
				button = 24,
				grip = 14,
				edge = 6,
				arrow = 22,
				gap = 8,
				sliderRow = 36,
				field = 20,
				separator = 22,
				iconButton = 24,
			} :: Metrics)
		end
		if density == "Spacious" then
			return table.freeze({
				touch = false,
				row = 34,
				header = 32,
				title = 42,
				tabs = 38,
				pages = 36,
				pad = 14,
				text = 14,
				small = 12,
				titleText = 15,
				mono = 13,
				switchW = 30,
				switchH = 16,
				knob = 10,
				track = 140,
				popupRow = 30,
				popupMax = Config.POPUP_ROWS,
				button = 30,
				grip = 16,
				edge = 6,
				arrow = 26,
				gap = 12,
				sliderRow = 46,
				field = 26,
				separator = 26,
				iconButton = 30,
			} :: Metrics)
		end
		return table.freeze({
			touch = false,
			row = 30,
			header = 30,
			title = 38,
			tabs = 34,
			pages = 34,
			pad = 12,
			text = 13,
			small = 12,
			titleText = 14,
			mono = 12,
			switchW = 26,
			switchH = 14,
			knob = 8,
			track = 120,
			popupRow = 26,
			popupMax = Config.POPUP_ROWS,
			button = 26,
			grip = 14,
			edge = 6,
			arrow = 24,
			gap = 10,
			sliderRow = 40,
			field = 22,
			separator = 24,
			iconButton = 28,
		} :: Metrics)
	end

	local FONTS = table.freeze({
		regular = Enum.Font.BuilderSans,
		medium = Enum.Font.BuilderSansMedium,
		semibold = Enum.Font.BuilderSansBold,
		mono = Enum.Font.RobotoMono,
	} :: { [string]: Enum.Font })

	local function fontFor(weight: string, _size: number): FontRef
		return FONTS[weight] or FONTS.regular
	end

	local function fontLabel(): string
		return "Builder Sans"
	end

	local narrowBytes: { [number]: boolean } = {}
	for _, byte in { string.byte(Config.NARROW_CHARS, 1, -1) } do
		narrowBytes[byte] = true
	end
	local wideBytes: { [number]: boolean } = {}
	for _, byte in { string.byte(Config.WIDE_CHARS, 1, -1) } do
		wideBytes[byte] = true
	end

	local function estimateWidth(text: string, size: number): number
		local units = 0
		for index = 1, #text do
			local byte = string.byte(text, index)

			if byte == 32 or narrowBytes[byte] then
				units += 0.32
			elseif wideBytes[byte] then
				units += 0.86
			elseif byte >= 65 and byte <= 90 then
				units += 0.68
			else
				units += 0.56
			end
		end
		return units * size
	end

	local function continues(text: string, index: number): boolean
		local byte = string.byte(text, index)
		return byte ~= nil and byte >= 0x80 and byte < 0xC0
	end

	local MEASURE_AREA = Vector2.new(100000, 100000)

	local function newTextMeasure(): TextMeasure
		local self = setmetatable({} :: TextMeasureFields, TextMeasure)
		self._widths = {}
		self._older = {}
		self._heights = {}
		self._entries = 0
		self._misses = 0
		self._estimate = false
		return self
	end

	function TextMeasure.clear(self: TextMeasure): ()
		self._widths = {}
		self._older = {}
		table.clear(self._heights)
		self._entries = 0
	end

	local function cachedWidth(cache: WidthCache, font: FontRef, size: number, text: string): number?
		local sizes = cache[font]
		local texts = sizes and sizes[size]
		return texts and texts[text]
	end

	function TextMeasure.bounds(self: TextMeasure, text: string, size: number, font: FontRef): Vector2?
		if self._estimate then
			return nil
		end
		local ok, bounds = pcall(function(): Vector2
			return TextService:GetTextSize(text, size, font, MEASURE_AREA)
		end)
		if ok and typeof(bounds) == "Vector2" and bounds.X > 0 then
			self._misses = 0
			return bounds
		end
		self._misses += 1
		if self._misses >= Config.MEASURE_MISSES then
			self._estimate = true
			report("TextService cannot measure text - text widths are estimated")
		end
		return nil
	end

	function TextMeasure.width(self: TextMeasure, text: string, size: number, font: FontRef): number
		if text == "" then
			return 0
		end
		local cached = cachedWidth(self._widths, font, size, text)
		if cached then
			return cached
		end

		local older = cachedWidth(self._older, font, size, text)
		local width: number
		if older ~= nil then
			width = older
		else
			local bounds = self:bounds(text, size, font)
			width = if bounds then bounds.X else estimateWidth(text, size)
		end
		if self._entries >= Config.MEASURE_CACHE then
			self._older = self._widths
			self._widths = {}
			self._entries = 0
		end
		local sizes = self._widths[font]
		if sizes == nil then
			sizes = {}
			self._widths[font] = sizes
		end
		local texts = sizes[size]
		if texts == nil then
			texts = {}
			sizes[size] = texts
		end
		texts[text] = width
		self._entries += 1
		return width
	end

	function TextMeasure.height(self: TextMeasure, size: number, font: FontRef): number
		local sizes = self._heights[font]
		local cached = sizes and sizes[size]
		if cached then
			return cached
		end
		local bounds = self:bounds("Ag", size, font)
		local height = if bounds and bounds.Y > 0 then bounds.Y else size * 1.2
		if sizes == nil then
			sizes = {}
			self._heights[font] = sizes
		end
		sizes[size] = height
		return height
	end

	function TextMeasure.fit(
		self: TextMeasure,
		text: string,
		maxWidth: number,
		size: number,
		font: FontRef
	): string
		if self:width(text, size, font) <= maxWidth then
			return text
		end
		local dots = "..."
		local room = maxWidth - self:width(dots, size, font)
		if room <= 0 then

			local first = 1
			while continues(text, first + 1) do
				first += 1
			end
			local letter = string.sub(text, 1, first)
			if self:width(letter, size, font) <= maxWidth then
				return letter
			end
			return ""
		end
		local low, high = 0, #text
		while low < high do
			local middle = (low + high + 1) // 2
			if self:width(string.sub(text, 1, middle), size, font) <= room then
				low = middle
			else
				high = middle - 1
			end
		end
		while low > 0 and continues(text, low + 1) do
			low -= 1
		end
		local cut = string.gsub(string.sub(text, 1, low), "%s+$", "")
		return cut .. dots
	end

	function TextMeasure.wrap(
		self: TextMeasure,
		text: string,
		maxWidth: number,
		size: number,
		font: FontRef
	): { string }
		local lines: { string } = {}
		for paragraph in string.gmatch(text .. "\n", "(.-)\n") do
			local line = ""
			for word in string.gmatch(paragraph, "%S+") do
				local candidate = if line == "" then word else `{line} {word}`
				if self:width(candidate, size, font) <= maxWidth then
					line = candidate
				else
					if line ~= "" then
						table.insert(lines, line)
					end
					if self:width(word, size, font) > maxWidth then
						line = self:fit(word, maxWidth, size, font)
					else
						line = word
					end
				end
			end
			table.insert(lines, line)
		end
		return lines
	end

	local Paint = {}

	local function newCanvas(): Canvas
		return {
			commands = {},
			count = 0,
			alpha = 1,
			layer = 0,
			part = 0,
			group = nil,
			tween = 0,
			tweenMove = false,
			moveOk = true,
			easing = "out",
			scope = nil,
			runOut = 0,
			reveal = 0,
			loop = 0,
			loopMove = 0,
			loopColor = nil,
			gradient = 0,
			minTween = 0,
			enters = {},
			exits = {},
			lane = nil,
			groupLane = nil,
			dx = 0,
			dy = 0,
			lanes = {},
		}
	end

	local function resetTween(canvas: Canvas): ()
		canvas.tween = 0
		canvas.tweenMove = false
		canvas.easing = "out"
		canvas.runOut = 0
		canvas.reveal = 0
		canvas.loop = 0
		canvas.loopMove = 0
		canvas.loopColor = nil
	end

	function Paint.begin(canvas: Canvas): ()
		canvas.count = 0
		canvas.alpha = 1
		canvas.layer = 0
		canvas.part = 0
		canvas.group = nil
		canvas.scope = nil
		canvas.moveOk = true
		canvas.minTween = 0
		table.clear(canvas.enters)
		table.clear(canvas.exits)
		canvas.lane = nil
		canvas.groupLane = nil
		canvas.dx = 0
		canvas.dy = 0
		table.clear(canvas.lanes)
		resetTween(canvas)
	end

	function Paint.layer(canvas: Canvas, base: number): ()
		canvas.layer = base
		canvas.part = 0
		canvas.group = nil
		canvas.groupLane = nil
		canvas.dx = 0
		canvas.dy = 0
		resetTween(canvas)
	end

	function Paint.group(canvas: Canvas, key: any): ()
		canvas.group = key
		canvas.part = 500
		local lane = canvas.lane
		local info = if lane ~= nil then canvas.lanes[lane] else nil
		canvas.groupLane = if info then lane else nil
		canvas.dx = if info then info.ox else 0
		canvas.dy = if info then info.oy else 0
		resetTween(canvas)
	end

	function Paint.lane(canvas: Canvas, key: any, info: LaneInfo): ()
		canvas.lane = key
		canvas.lanes[key] = info
		canvas.group = nil
		canvas.groupLane = nil
		canvas.dx = 0
		canvas.dy = 0
	end

	function Paint.endLane(canvas: Canvas): ()
		canvas.lane = nil
		canvas.group = nil
		canvas.groupLane = nil
		canvas.dx = 0
		canvas.dy = 0
	end

	local function nextCommand(canvas: Canvas, kind: string): Command
		local count = canvas.count + 1
		canvas.count = count
		local command = canvas.commands[count]
		if command == nil then
			command = {
				kind = kind,
				ax = 0,
				ay = 0,
				bx = 0,
				by = 0,
				lane = nil,
				rotation = 0,
				color = Color3.new(),
				opacity = 1,
				text = "",
				size = 13,
				font = Enum.Font.BuilderSans,
				z = 0,
				group = nil,
				part = 0,
				tween = 0,
				tweenMove = false,
				easing = "out",
				scope = nil,
				runOut = 0,
				reveal = 0,
				grow = nil,
				loop = 0,
				loopMove = 0,
				loopColor = nil,
				gradient = 0,
				rectX = 0,
				rectY = 0,
				rectW = 0,
				rectH = 0,
				pixel = false,
			}
			canvas.commands[count] = command
		end
		local part = canvas.part + 1
		canvas.part = part
		command.kind = kind
		command.z = canvas.layer + part
		command.group = canvas.group
		command.lane = canvas.groupLane
		command.part = part
		command.tween = math.max(canvas.tween, canvas.minTween)
		command.tweenMove = canvas.tweenMove
		command.easing = canvas.easing
		command.scope = canvas.scope
		command.runOut = canvas.runOut
		command.reveal = canvas.reveal
		command.grow = nil
		command.loop = canvas.loop
		command.loopMove = canvas.loopMove
		command.loopColor = canvas.loopColor
		command.gradient = 0
		command.rectW = 0
		command.pixel = false
		return command
	end

	function Paint.rect(
		canvas: Canvas,
		x: number,
		y: number,
		w: number,
		h: number,
		color: Color3,
		opacity: number?,
		grow: string?
	): ()
		local alpha = (opacity or 1) * canvas.alpha
		x -= canvas.dx
		y -= canvas.dy
		local left, top = math.round(x), math.round(y)
		local command = nextCommand(canvas, "rect")
		command.grow = grow
		command.ax = left
		command.ay = top

		command.bx = if w <= 0 then 0 else math.max(1, math.round(x + w) - left)
		command.by = if h <= 0 then 0 else math.max(1, math.round(y + h) - top)
		command.rotation = 0
		command.color = color
		command.opacity = alpha
	end

	function Paint.fade(
		canvas: Canvas,
		x: number,
		y: number,
		w: number,
		h: number,
		color: Color3,
		opacity: number?,
		direction: number
	): ()
		Paint.rect(canvas, x, y, w, h, color, opacity)
		canvas.commands[canvas.count].gradient = direction
	end

	function Paint.surface(
		canvas: Canvas,
		x: number,
		y: number,
		w: number,
		h: number,
		top: Color3,
		bottom: Color3,
		opacity: number?
	): ()
		Paint.rect(canvas, x, y, w, h, bottom, opacity)
		Paint.fade(canvas, x, y, w, h, top, opacity, 1)
	end

	function Paint.border(
		canvas: Canvas,
		x: number,
		y: number,
		w: number,
		h: number,
		color: Color3,
		opacity: number?,
		px: number?
	): ()
		local size = px or 1
		Paint.rect(canvas, x, y, w, size, color, opacity)
		Paint.rect(canvas, x, y + h - size, w, size, color, opacity)
		Paint.rect(canvas, x, y + size, size, h - size * 2, color, opacity)
		Paint.rect(canvas, x + w - size, y + size, size, h - size * 2, color, opacity)
	end

	function Paint.line(
		canvas: Canvas,
		x1: number,
		y1: number,
		x2: number,
		y2: number,
		color: Color3,
		opacity: number?,
		thickness: number?
	): ()
		local alpha = (opacity or 1) * canvas.alpha
		local run, rise = x2 - x1, y2 - y1
		local length = math.sqrt(run * run + rise * rise)
		if length <= 0 then
			length, alpha = 1, 0
		end
		local command = nextCommand(canvas, "line")

		command.ax = math.round((x1 + x2) / 2 - canvas.dx)
		command.ay = math.round((y1 + y2) / 2 - canvas.dy)
		command.bx = math.round(length)
		command.by = math.max(1, math.round(thickness or 1))
		command.rotation = math.deg(math.atan2(rise, run))
		command.color = color
		command.opacity = alpha
	end

	function Paint.icon(
		canvas: Canvas,
		cx: number,
		cy: number,
		size: number,
		image: string,
		color: Color3,
		opacity: number?,
		rotation: number?
	): ()
		local alpha = (opacity or 1) * canvas.alpha
		local command = nextCommand(canvas, "image")

		local whole = if size % 2 == 0 then size + 1 else size
		local half = (whole - 1) / 2
		command.ax = math.floor(cx - canvas.dx) - half
		command.ay = math.floor(cy - canvas.dy) - half
		command.bx = whole
		command.by = whole
		command.size = 0
		command.text = image
		command.rotation = rotation or 0
		command.color = color
		command.opacity = alpha
	end

	function Paint.picture(
		canvas: Canvas,
		x: number,
		y: number,
		w: number,
		h: number,
		image: string,
		color: Color3,
		opacity: number?
	): ()
		local command = nextCommand(canvas, "image")
		command.ax = math.round(x - canvas.dx)
		command.ay = math.round(y - canvas.dy)
		command.bx = math.round(w)
		command.by = math.round(h)
		command.size = 1
		command.text = image
		command.rotation = 0
		command.color = color
		command.opacity = (opacity or 1) * canvas.alpha
	end

	function Paint.sprite(
		canvas: Canvas,
		x: number,
		y: number,
		w: number,
		h: number,
		image: string,
		color: Color3,
		opacity: number?,
		rectX: number,
		rectY: number,
		rectW: number,
		rectH: number,
		pixel: boolean
	): ()
		local command = nextCommand(canvas, "image")
		command.ax = math.round(x - canvas.dx)
		command.ay = math.round(y - canvas.dy)
		command.bx = math.round(w)
		command.by = math.round(h)
		command.size = 0
		command.text = image
		command.rotation = 0
		command.color = color
		command.opacity = (opacity or 1) * canvas.alpha
		command.rectX = rectX
		command.rectY = rectY
		command.rectW = rectW
		command.rectH = rectH
		command.pixel = pixel
	end

	function Paint.text(
		canvas: Canvas,
		x: number,
		y: number,
		text: string,
		size: number,
		font: FontRef,
		color: Color3,
		opacity: number?,
		width: number?,
		height: number?
	): ()
		local alpha = (opacity or 1) * canvas.alpha
		if text == "" then
			alpha = 0
		end
		local command = nextCommand(canvas, "text")
		command.ax = math.round(x - canvas.dx)
		command.ay = math.round(y - canvas.dy)
		command.bx = math.ceil((width or size * #text)) + 2
		command.by = math.ceil(height or size * 1.3) + 2
		command.text = text
		command.size = size
		command.font = font
		command.color = color
		command.opacity = alpha
	end

	local nameRandom = Random.new()
	local NAME_LETTERS = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

	local function randomName(): string
		local length = nameRandom:NextInteger(8, 16)
		local letters = table.create(length)
		for index = 1, length do
			local at = nameRandom:NextInteger(1, #NAME_LETTERS)
			letters[index] = string.sub(NAME_LETTERS, at, at)
		end
		return table.concat(letters)
	end

	local function quiet(object: Instance): ()
		object.Name = randomName()
		object.Archivable = false
		if object:IsA("GuiBase2d") then
			(object :: any).AutoLocalize = false
		end
		if object:IsA("GuiObject") then
			local gui = object :: GuiObject
			gui.BackgroundTransparency = 1
			gui.BorderSizePixel = 0
			gui.Selectable = false
			gui.ClipsDescendants = false
		end
	end

	local function quietShape(object: GuiObject): ()
		quiet(object)
		object.Active = false

		pcall(function()
			(object :: any).Interactable = false
		end)
	end

	local function screenGui(): ScreenGui
		local screen = Instance.new("ScreenGui")
		quiet(screen)
		screen.ResetOnSpawn = false
		screen.Enabled = true
		screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		pcall(function()
			(screen :: any).ClipToDeviceSafeArea = false
			(screen :: any).SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
		end)
		return screen
	end

	local function guiParent(): Instance
		if gethui then
			local ok, container = pcall(gethui)
			if ok and typeof(container) == "Instance" then
				return container
			end
		end
		report("no hidden GUI container (gethui) - using CoreGui")
		return game:GetService("CoreGui")
	end

	local function newGuiBridge(janitor: Janitor): GuiBridge?
		local ok, result = pcall(function(): GuiBridge
			local screen = screenGui()
			screen.IgnoreGuiInset = true
			pcall(function()
				screen.ScreenInsets = Enum.ScreenInsets.None
			end)
			screen.DisplayOrder = Config.GUI_ORDER

			local host = Instance.new("Frame")
			quietShape(host)
			host.Size = UDim2.fromScale(1, 1)
			host.ZIndex = 1
			host.Parent = screen

			local input = Instance.new("TextBox")
			quiet(input)
			input.TextTransparency = 1
			input.TextStrokeTransparency = 1
			input.BackgroundTransparency = 1
			input.PlaceholderText = ""
			input.ClearTextOnFocus = false
			input.MultiLine = false
			input.TextEditable = true
			input.RichText = false
			input.TextSize = 14
			input.Text = ""
			input.Position = UDim2.fromOffset(Config.OFFSCREEN, Config.OFFSCREEN)
			input.Size = UDim2.fromOffset(200, 20)
			input.Visible = false
			input.Parent = screen
			screen.Parent = guiParent()
			return { screen = screen, host = host, input = input, shields = {}, shieldKeys = {} }
		end)
		if not ok then
			report(`no GUI layer (nothing can show): {result}`)
			return nil
		end
		local gui: GuiBridge = result
		janitor:give(gui.screen)

		local area: ScreenGui? = nil
		local measured = try(function()
			local function probe(parent: Instance, corner: number): Frame
				local frame = Instance.new("Frame")
				quietShape(frame)
				frame.Size = UDim2.fromOffset(0, 0)
				frame.Position = UDim2.fromScale(corner, corner)
				frame.Parent = parent
				return frame
			end
			gui.origin = probe(gui.screen, 0)
			local safe = screenGui()
			area = safe
			safe.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
			gui.safeTopLeft = probe(safe, 0)
			gui.safeBottomRight = probe(safe, 1)
			safe.Parent = gui.screen.Parent
		end)
		if area then
			janitor:give(area)
		end
		if not measured then

			gui.safeTopLeft = nil
			gui.safeBottomRight = nil
		end
		return gui
	end

	local function newShield(gui: GuiBridge): TextButton
		local button = Instance.new("TextButton")
		quiet(button)
		button.Text = ""
		button.TextTransparency = 1
		button.AutoButtonColor = false
		button.Modal = false
		button.Active = true
		button.ZIndex = 5
		button.Parent = gui.screen
		table.insert(gui.shields, button)
		return button
	end

	type MotionCurve = { style: Enum.EasingStyle, direction: Enum.EasingDirection }
	local MOTION_CURVES: { [string]: MotionCurve } = table.freeze({
		out = { style = Enum.EasingStyle.Quint, direction = Enum.EasingDirection.Out },
		soft = { style = Enum.EasingStyle.Quad, direction = Enum.EasingDirection.Out },
		fold = { style = Enum.EasingStyle.Cubic, direction = Enum.EasingDirection.InOut },
		linear = { style = Enum.EasingStyle.Linear, direction = Enum.EasingDirection.Out },
	} :: { [string]: MotionCurve })

	local Motion = {}
	local motionInfos: { [string]: TweenInfo } = {}
	local motionInfoCount = 0

	function Motion.info(curve: string, duration: number, delay: number, loop: string?): TweenInfo
		local key = `{curve}|{duration}|{delay}|{loop or ""}`
		local cached = motionInfos[key]
		if cached then
			return cached
		end
		local pair = MOTION_CURVES[curve] or MOTION_CURVES.out
		local style, direction = pair.style, pair.direction
		local made: TweenInfo
		if loop then

			if curve == "fold" then
				style, direction = Enum.EasingStyle.Sine, Enum.EasingDirection.InOut
			end
			made = TweenInfo.new(duration, style, direction, -1, loop == "reverse", 0)
		else
			made = TweenInfo.new(duration, style, direction, 0, false, delay)
		end
		if motionInfoCount >= 512 then
			table.clear(motionInfos)
			motionInfoCount = 0
		end
		motionInfos[key] = made
		motionInfoCount += 1
		return made
	end

	local function setProperty(object: any, key: string, value: any): ()
		object[key] = value
	end

	local ANCHOR_MIDDLE = Vector2.new(0.5, 0.5)
	local GRADIENT_DOWN = NumberSequence.new(0, 1)
	local GRADIENT_UP = NumberSequence.new(1, 0)

	type Lane = {
		clip: Frame,
		frame: Frame,
		clipCache: { [string]: any },
		frameCache: { [string]: any },
		spare: { [string]: { any } },
		x: number,
		y: number,
		live: number,
		dropping: boolean,
	}

	type WriteTrouble = { count: number, at: number }

	local function newGuiRenderer(gui: GuiBridge?): Renderer
		local pools: { [string]: { any } } = { Frame = {}, Text = {}, Image = {} }
		local keyed: { [any]: { [number]: any } } = {}
		local spare: { [string]: { any } } = { Frame = {}, Text = {}, Image = {} }
		local lanes: { [any]: Lane } = {}
		local laneOf: { [any]: Lane } = {}
		local laneRetryAt = 0
		local trouble: { [any]: { [string]: WriteTrouble } } = {}
		local caches: { [any]: { [string]: any } } = {}
		local classOf: { [any]: string } = {}
		local stamp: { [any]: number } = {}
		local scopeOf: { [any]: any } = {}
		local running: { [any]: { TweenRun } } = {}
		local hideAt: { [any]: number } = {}
		local leaving: { [any]: number } = {}
		local enters: { [any]: Motion } = {}
		local exits: { [any]: Motion } = {}
		local target: { [string]: any } = {}
		local drawnGroups: { [any]: boolean } = {}
		local frame = 0
		local all = 0
		local started = 0
		local retryAt = 0
		local warned: { [string]: boolean } = {}
		local destroyed = false
		local used: { [string]: number } = { Frame = 0, Text = 0, Image = 0 }
		local gradients: { [any]: UIGradient } = {}

		local retry = false

		local laneLost = false

		local function write(object: any, cache: { [string]: any }, key: string, value: any): ()
			if cache[key] == value then
				return
			end
			local failed = trouble[object]
			local before = if failed then failed[key] else nil
			if before then
				if before.count >= 3 then
					return
				end
				if os.clock() - before.at < 1 then
					retry = true
					return
				end
			end
			local ok, err = try(setProperty, object, key, value)
			if ok then
				cache[key] = value
				return
			end
			local list: { [string]: WriteTrouble } = failed or {}
			trouble[object] = list
			if before then
				before.count += 1
				before.at = os.clock()
			else
				list[key] = { count = 1, at = os.clock() }
			end
			retry = true
			if not warned[key] then

				warned[key] = true
				report(`could not set {key}: {err}`)
			end
		end

		local function settle(object: any, goals: { [string]: any }): ()
			for key, value in goals do
				try(setProperty, object, key, value)
			end
		end

		local function placeOf(cache: { [string]: any }, x: number, y: number): UDim2
			local made = cache["@place"]
			if made ~= nil and cache["@px"] == x and cache["@py"] == y then
				return made
			end
			local new = UDim2.fromOffset(x, y)
			cache["@place"] = new
			cache["@px"] = x
			cache["@py"] = y
			return new
		end

		local function sizeOf(cache: { [string]: any }, w: number, h: number): UDim2
			local made = cache["@size"]
			if made ~= nil and cache["@sw"] == w and cache["@sh"] == h then
				return made
			end
			local new = UDim2.fromOffset(w, h)
			cache["@size"] = new
			cache["@sw"] = w
			cache["@sh"] = h
			return new
		end

		local function play(
			object: any,
			goals: { [string]: any },
			duration: number,
			easing: string,
			delay: number,
			loop: string?
		): ()
			local ok, tween = try(function(): any
				local info = Motion.info(easing, duration, delay, loop)
				local made = TweenService:Create(object, info, goals)
				made:Play()
				return made
			end)
			if not ok then
				settle(object, goals)
				if not warned.tween then
					warned.tween = true
					report(`could not tween: {tween}`)
				end
				return
			end
			started += 1
			local list = running[object]
			if list == nil then
				list = {}
				running[object] = list
			end
			local start = os.clock() + delay
			table.insert(list, {
				tween = tween,
				goals = goals,
				start = start,
				ends = if loop then math.huge else start + duration,
				easing = easing,
			})
		end

		local function stop(object: any, keys: { [string]: any }?, key: string?): ()
			local list = running[object]
			if list == nil then
				return
			end
			local now = os.clock()
			for index = #list, 1, -1 do
				local run = list[index]
				local finished = now >= run.ends
				local hit = keys == nil and key == nil
				if not hit and not finished then
					if key then
						hit = run.goals[key] ~= nil
					elseif keys then
						for name in run.goals do
							if keys[name] ~= nil then
								hit = true
								break
							end
						end
					end
				end
				if finished or hit then
					table.remove(list, index)
					local tween = run.tween
					pcall(tween.Cancel, tween)
					local rest: { [string]: any } = {}
					local any = false
					for name, value in run.goals do
						if name ~= key and (keys == nil or keys[name] == nil) then
							rest[name] = value
							any = true
						end
					end
					if any then
						if not finished and (keys ~= nil or key ~= nil) then
							if now < run.start then
								play(object, rest, run.ends - run.start, run.easing, run.start - now)
							else
								play(object, rest, run.ends - now, "soft", 0)
							end
						else
							settle(object, rest)
						end
					end
				end
			end
			if #list == 0 then
				running[object] = nil
			end
		end

		local function set(object: any, cache: { [string]: any }, key: string, value: any): ()
			if cache[key] == value then
				return
			end
			if running[object] then
				stop(object, nil, key)
			end
			write(object, cache, key, value)
		end

		local function tweenTo(
			object: any,
			cache: { [string]: any },
			goals: { [string]: any },
			duration: number,
			easing: string,
			delay: number
		): ()
			if running[object] then
				stop(object, goals, nil)
			end
			for key, value in goals do
				cache[key] = value
			end
			play(object, goals, duration, easing, delay)
		end

		local function make(class: string, parent: Instance?): any
			local host = parent or (gui and gui.host)
			if host == nil then
				return nil
			end
			local object: any
			if class == "Frame" then
				object = Instance.new("Frame")
				quietShape(object)
				object.BackgroundTransparency = 1
			elseif class == "Image" then
				object = Instance.new("ImageLabel")
				quietShape(object)
				object.ScaleType = Enum.ScaleType.Fit
				object.ImageTransparency = 1
			else
				object = Instance.new("TextLabel")
				quietShape(object)
				object.RichText = false
				object.TextWrapped = false
				object.TextScaled = false
				object.TextTruncate = Enum.TextTruncate.None
				object.TextStrokeTransparency = 1
				object.TextXAlignment = Enum.TextXAlignment.Left
				object.TextYAlignment = Enum.TextYAlignment.Top
				object.LineHeight = 1
			end
			object.Visible = false
			local ok, err = try(function()
				object.Parent = host
			end)
			if not ok then

				pcall(function()
					object:Destroy()
				end)
				error(err, 0)
			end
			return object
		end

		local function steal(class: string, lane: Lane?): any
			local parent: Instance? = if lane then lane.frame else (gui and gui.host)
			if parent == nil then
				return nil
			end
			local from: { any }? = nil
			if lane and #spare[class] > 0 then
				from = spare[class]
			else
				for _, other in lanes do
					if other ~= lane and #other.spare[class] > 0 then
						from = other.spare[class]
						break
					end
				end
			end
			if from == nil then
				return nil
			end
			local object = table.remove(from)
			if not try(setProperty, object, "Parent", parent) then
				table.insert(from, 1, object)
				return nil
			end
			if lane then
				laneOf[object] = lane
			else
				laneOf[object] = nil
			end
			return object
		end

		local function take(class: string, lane: Lane?): any
			local object = table.remove(if lane then lane.spare[class] else spare[class])
			if object == nil then
				object = steal(class, lane)
			end
			if object then
				if lane then
					lane.live += 1
				end
				return object
			end
			if os.clock() < retryAt then
				return nil
			end
			local ok, created = try(make, class, if lane then lane.frame else nil)
			if not ok or created == nil then
				retryAt = os.clock() + 5
				if not warned.create then
					warned.create = true
					report(`could not make a {class}: {created}`)
				end
				return nil
			end
			caches[created] = {}
			classOf[created] = class
			if lane then
				laneOf[created] = lane
				lane.live += 1
			end
			all += 1
			return created
		end

		local function laneFor(key: any): Lane?
			local lane = lanes[key]
			if lane then
				return lane
			end
			local host = gui and gui.host
			if host == nil or os.clock() < laneRetryAt then
				return nil
			end
			local ok, made = try(function(): Lane
				local clip = Instance.new("Frame")
				quietShape(clip)
				clip.ClipsDescendants = true
				clip.Size = UDim2.fromOffset(0, 0)
				local inner = Instance.new("Frame")
				quietShape(inner)
				inner.Size = UDim2.fromOffset(0, 0)
				inner.Parent = clip
				clip.Parent = host
				return {
					clip = clip,
					frame = inner,
					clipCache = {},
					frameCache = {},
					spare = { Frame = {}, Text = {}, Image = {} },
					x = 0,
					y = 0,
					live = 0,
					dropping = false,
				}
			end)
			if not ok then
				laneRetryAt = os.clock() + 5
				if not warned.lane then
					warned.lane = true
					report(`could not make a lane: {made}`)
				end
				return nil
			end
			lanes[key] = made
			return made
		end

		local function fadeKey(class: string): string
			return if class == "Text"
				then "TextTransparency"
				elseif class == "Image" then "ImageTransparency"
				else "BackgroundTransparency"
		end

		local function gradientTo(object: any, cache: { [string]: any }, direction: number): ()
			if (cache["@grad"] or 0) == direction then
				return
			end
			local gradient: UIGradient? = gradients[object]
			if gradient == nil then
				if direction == 0 then
					cache["@grad"] = 0
					return
				end
				local ok, made = try(function(): UIGradient
					local new = Instance.new("UIGradient")
					quiet(new)
					new.Rotation = 90
					new.Parent = object
					return new
				end)
				if not ok then
					cache["@grad"] = direction
					if not warned.gradient then
						warned.gradient = true
						report(`could not make a gradient: {made}`)
					end
					return
				end
				gradient = made
				gradients[object] = made
			end
			cache["@grad"] = direction
			local made = gradient :: UIGradient
			try(setProperty, made, "Enabled", direction ~= 0)
			if direction == 1 then
				try(setProperty, made, "Transparency", GRADIENT_DOWN)
			elseif direction == 2 then
				try(setProperty, made, "Transparency", GRADIENT_UP)
			end
		end

		local function reveal(object: any, cache: { [string]: any }, command: Command, fade: string): ()
			local after = command.reveal
			if after <= 0 or command.group == nil then
				return
			end
			set(object, cache, fade, 1)
			tweenTo(object, cache, { [fade] = 1 - command.opacity }, after, "soft", after)
		end

		local function zeroMark(command: Command): string?
			local grow = command.grow
			if grow == nil then
				return nil
			end
			return `{grow}:{command.ay}:{command.by}`
		end

		local function looping(
			object: any,
			cache: { [string]: any },
			command: Command,
			tint: string
		): ()
			local loop = command.loop
			local key: string? = nil
			if loop > 0 and command.group ~= nil then
				key = if command.loopColor
					then `{loop}|{command.loopColor}`
					else `{loop}|{command.loopMove}|{command.ax}|{command.ay}`
			end
			local was = cache["@loop"]
			if was == key then
				return
			end
			local prop = cache["@loopProp"]
			if was ~= nil and prop then
				stop(object, nil, prop)
				local value = cache[prop]
				cache[prop] = nil
				set(object, cache, prop, value)
			end
			cache["@loop"] = key
			cache["@loopProp"] = nil
			if key == nil then
				return
			end
			local goals: { [string]: any } = {}
			local color = command.loopColor
			if color then
				goals[tint] = color
				cache["@loopProp"] = tint
			else
				local place = cache.Position
				if typeof(place) ~= "UDim2" then
					return
				end
				goals.Position = place + UDim2.fromOffset(command.loopMove, 0)
				cache["@loopProp"] = "Position"

				stop(object, nil, "Position")
				try(setProperty, object, "Position", place)
			end

			play(object, goals, loop, if color then "linear" else "fold", 0, "reverse")
		end

		local function show(object: any, command: Command, now: number, shiftX: number, shiftY: number): ()
			local cache = caches[object]
			local kind = command.kind
			local fade = fadeKey(classOf[object])
			local grouped = command.group ~= nil
			local duration = if grouped then command.tween else 0
			local ax, ay = command.ax + shiftX, command.ay + shiftY
			local bx, by = command.bx, command.by
			local opaque = command.opacity > 0.004
			local sized = kind ~= "rect" or (bx > 0 and by > 0)
			local visible = opaque and sized
			local shown = cache.Visible == true

			local exiting = leaving[object] ~= nil
			local returning = exiting or hideAt[object] ~= nil
			leaving[object] = nil
			if grouped then
				local before = scopeOf[object]
				if before ~= nil and before ~= command.scope and running[object] then

					stop(object, nil, nil)
				end
				if shown and before ~= command.scope and enters[command.scope] then

					shown = false
					returning = false
					exiting = false
				end
				scopeOf[object] = command.scope
			end
			if not visible and not (shown and (duration > 0 or hideAt[object] ~= nil)) then

				hideAt[object] = nil
				if running[object] then
					stop(object, nil, nil)
				end
				cache["@loop"] = nil
				write(object, cache, "Visible", false)
				if grouped and opaque and not sized then

					set(object, cache, "Position", placeOf(cache, ax, ay))
					set(object, cache, "Size", sizeOf(cache, bx, by))
					cache["@zero"] = zeroMark(command)
				end
				return
			end
			set(object, cache, "ZIndex", command.z)
			if classOf[object] == "Frame" then
				gradientTo(object, cache, if kind == "rect" then command.gradient else 0)
			end
			if kind == "image" then
				set(object, cache, "Image", command.text)
				set(
					object,
					cache,
					"ScaleType",
					if command.size == 1 then Enum.ScaleType.Stretch else Enum.ScaleType.Fit
				)

				local rectW = command.rectW
				set(
					object,
					cache,
					"ImageRectOffset",
					if rectW > 0 then Vector2.new(command.rectX, command.rectY) else Vector2.zero
				)
				set(
					object,
					cache,
					"ImageRectSize",
					if rectW > 0 then Vector2.new(rectW, command.rectH) else Vector2.zero
				)
				set(
					object,
					cache,
					"ResampleMode",
					if command.pixel then Enum.ResamplerMode.Pixelated else Enum.ResamplerMode.Default
				)
			elseif kind == "text" then
				set(object, cache, "Text", command.text)
				set(object, cache, "Font", command.font)
				set(object, cache, "TextSize", command.size)
			else
				set(
					object,
					cache,
					"AnchorPoint",
					if kind == "line" then ANCHOR_MIDDLE else Vector2.zero
				)
			end
			table.clear(target)
			target.Position = placeOf(cache, ax, ay)
			local runOut = command.runOut
			if runOut > 0 and visible then

				if cache["@runOut"] ~= runOut then
					cache["@runOut"] = runOut
					set(object, cache, "Size", sizeOf(cache, bx, by))
					local goal = UDim2.fromOffset(0, by)
					if runOut > now then
						tweenTo(object, cache, { Size = goal }, runOut - now, "linear", 0)
					else
						set(object, cache, "Size", goal)
					end
				end
			else
				cache["@runOut"] = nil
				target.Size = sizeOf(cache, bx, by)
			end
			if kind ~= "text" then
				target.Rotation = command.rotation
			end
			local tintKey = if kind == "text"
				then "TextColor3"
				elseif kind == "image" then "ImageColor3"
				else "BackgroundColor3"
			target[tintKey] = command.color
			target[fade] = if opaque then 1 - command.opacity else 1

			if not shown then
				hideAt[object] = nil

				local zero = cache["@zero"] ~= nil and cache["@zero"] == zeroMark(command)
				cache["@zero"] = nil
				local enter = if grouped then enters[command.scope] else nil
				if zero and not enter and not (grouped and command.tweenMove and duration > 0) then

					for key, value in target do
						set(object, cache, key, value)
					end
					write(object, cache, "Visible", true)
				elseif zero and not enter then

					local goals: { [string]: any } = {}
					local any = false
					for key, value in target do
						local was = cache[key]
						if
							(key == "Position" or key == "Size" or key == "Rotation")
							and was ~= nil
							and was ~= value
						then
							goals[key] = value
							any = true
						else
							set(object, cache, key, value)
						end
					end
					write(object, cache, "Visible", true)
					if any then
						tweenTo(object, cache, goals, duration, command.easing, 0)
					end
				elseif enter or duration > 0 then

					local goals: { [string]: any } = { [fade] = target[fade] }
					target[fade] = nil
					if enter and (enter.dx ~= 0 or enter.dy ~= 0) then
						local place = target.Position
						goals.Position = place
						target.Position = place + UDim2.fromOffset(enter.dx, enter.dy)
					end
					for key, value in target do
						set(object, cache, key, value)
					end
					set(object, cache, fade, 1)
					write(object, cache, "Visible", true)
					if enter then
						tweenTo(object, cache, goals, enter.duration, "out", enter.delay)
					else
						tweenTo(object, cache, goals, duration, command.easing, 0)
					end
				else
					for key, value in target do
						set(object, cache, key, value)
					end
					write(object, cache, "Visible", true)
				end
				reveal(object, cache, command, fade)
				looping(object, cache, command, tintKey)
				return
			end

			local move = command.tweenMove or exiting
			local time = duration
			if exiting and grouped then
				local enter = enters[command.scope]
				if enter then
					time = math.max(time, enter.duration)
				end
			elseif returning and grouped and duration <= 0 then

				local enter = enters[command.scope]
				if enter then
					time = enter.duration
				end
			end
			local goals: { [string]: any }? = nil
			for key, value in target do
				if cache[key] ~= value then
					if time > 0 and (move or PAINT_PROPERTIES[key]) then
						local list = goals or {}
						list[key] = value
						goals = list
					else
						set(object, cache, key, value)
					end
				end
			end
			if goals then
				tweenTo(object, cache, goals, time, command.easing, 0)
			end
			if visible then
				hideAt[object] = nil
				cache["@zero"] = nil
				write(object, cache, "Visible", true)
				reveal(object, cache, command, fade)
				looping(object, cache, command, tintKey)
			else
				if opaque and not sized then
					cache["@zero"] = zeroMark(command)
				end
				if hideAt[object] == nil then
					hideAt[object] = now + time
				end
			end
		end

		local function leave(object: any, motion: Motion, now: number): ()
			local cache = caches[object]
			local goals: { [string]: any } = { [fadeKey(classOf[object])] = 1 }
			local place = cache.Position
			if (motion.dx ~= 0 or motion.dy ~= 0) and typeof(place) == "UDim2" then
				goals.Position = place + UDim2.fromOffset(motion.dx, motion.dy)
			end
			tweenTo(object, cache, goals, motion.duration, "soft", motion.delay)
			hideAt[object] = nil
			leaving[object] = now + motion.delay + motion.duration
		end

		local function release(object: any): ()
			if running[object] then
				stop(object, nil, nil)
			end
			hideAt[object] = nil
			leaving[object] = nil
			scopeOf[object] = nil
			local cache = caches[object]
			cache["@runOut"] = nil
			cache["@zero"] = nil
			cache["@loop"] = nil
			write(object, cache, "Visible", false)
			local lane = laneOf[object]
			if lane then
				lane.live -= 1
				table.insert(lane.spare[classOf[object]], object)
			else
				table.insert(spare[classOf[object]], object)
			end
		end

		local function freeLane(key: any, lane: Lane): ()
			lanes[key] = nil
			for _, list in lane.spare do
				for _, object in list do
					if running[object] then
						stop(object, nil, nil)
					end
					caches[object] = nil
					classOf[object] = nil
					laneOf[object] = nil
					stamp[object] = nil
					scopeOf[object] = nil
					hideAt[object] = nil
					leaving[object] = nil
					gradients[object] = nil
					trouble[object] = nil
					all -= 1
				end
				table.clear(list)
			end
			local clip, inner = lane.clip, lane.frame
			for _, object in { clip, inner } do
				if running[object] then
					stop(object, nil, nil)
				end
				trouble[object] = nil
			end
			try(function()
				clip:Destroy()
			end)
		end

		local function sweep(object: any, now: number): boolean
			local at = leaving[object]
			if at then
				if now >= at then
					release(object)
					return true
				end
				return false
			end
			local motion = exits[scopeOf[object]]
			if motion and caches[object].Visible == true then
				leave(object, motion, now)
				return false
			end
			release(object)
			return true
		end

		local function present(canvas: Canvas): ()
			if destroyed or gui == nil then
				return
			end
			frame += 1
			retry = false
			laneLost = false
			used.Frame = 0
			used.Text = 0
			used.Image = 0
			enters = canvas.enters
			exits = canvas.exits
			local now = os.clock()
			local commands = canvas.commands

			for key, info in canvas.lanes do
				local lane = laneFor(key)
				if lane == nil then
					laneLost = true
					continue
				end
				lane.dropping = false
				lane.x = info.x
				lane.y = info.y
				local clip, clipCache = lane.clip, lane.clipCache
				local inner, frameCache = lane.frame, lane.frameCache
				local place = placeOf(clipCache, info.x, info.y)
				local size = sizeOf(clipCache, math.max(0, info.w), math.max(0, info.h))
				local origin = placeOf(frameCache, info.ox - info.x, info.oy - info.y)
				set(clip, clipCache, "ZIndex", info.z)
				local motion = info.motion
				if motion == nil or (motion.dx == 0 and motion.dy == 0) then
					if running[inner] and frameCache.Position ~= origin then

						stop(clip, nil, nil)
						stop(inner, nil, nil)
					end
					set(clip, clipCache, "Position", place)
					set(clip, clipCache, "Size", size)
					set(inner, frameCache, "Position", origin)
					continue
				end
				local easing = if info.enters then "out" else "soft"
				local offset = UDim2.fromOffset(motion.dx, motion.dy)
				if info.moves then

					set(clip, clipCache, "Size", size)
					local away, back = place + offset, origin - offset
					if info.enters then
						set(clip, clipCache, "Position", away)
						set(inner, frameCache, "Position", back)
						tweenTo(clip, clipCache, { Position = place }, motion.duration, easing, motion.delay)
						tweenTo(inner, frameCache, { Position = origin }, motion.duration, easing, motion.delay)
					else
						set(clip, clipCache, "Position", place)
						set(inner, frameCache, "Position", origin)
						tweenTo(clip, clipCache, { Position = away }, motion.duration, easing, motion.delay)
						tweenTo(inner, frameCache, { Position = back }, motion.duration, easing, motion.delay)
					end
				else

					set(clip, clipCache, "Position", place)
					set(inner, frameCache, "Position", origin)
					if info.enters and motion.dy > 0 then
						set(clip, clipCache, "Size", size + UDim2.fromOffset(0, motion.dy))
						tweenTo(clip, clipCache, { Size = size }, motion.duration, easing, motion.delay)
					else
						set(clip, clipCache, "Size", size)
					end
				end
			end

			table.clear(drawnGroups)
			for index = 1, canvas.count do
				local group = commands[index].group
				if group ~= nil then
					drawnGroups[group] = true
				end
			end
			for group, parts in keyed do
				if not drawnGroups[group] then
					for part, object in parts do
						if sweep(object, now) then
							parts[part] = nil
						end
					end
					if next(parts) == nil then
						keyed[group] = nil
					end
				end
			end
			for index = 1, canvas.count do
				local command = commands[index]
				local kind = command.kind
				local class = if kind == "text"
					then "Text"
					elseif kind == "image" then "Image"
					else "Frame"
				local group = command.group
				local object: any = nil
				local shiftX, shiftY = 0, 0
				if group ~= nil then
					local parts = keyed[group]
					if parts == nil then
						parts = {}
						keyed[group] = parts
					end
					local laneKey = command.lane
					local lane = if laneKey ~= nil then lanes[laneKey] else nil
					if laneKey ~= nil and lane == nil then

						local info = canvas.lanes[laneKey]
						if info then
							shiftX, shiftY = info.ox, info.oy
						end
					end
					object = parts[command.part]
					if object and (classOf[object] ~= class or laneOf[object] ~= lane) then
						release(object)
						object = nil
					end
					if object == nil then
						object = take(class, lane)
						if object == nil then
							retry = true
							continue
						end
						parts[command.part] = object
					end
					stamp[object] = frame
				else
					local slot = used[class] + 1
					local pool = pools[class]
					object = pool[slot]
					if object == nil then
						object = take(class)
						if object == nil then
							retry = true
							continue
						end
						pool[slot] = object
					end
					used[class] = slot
				end
				show(object, command, now, shiftX, shiftY)
			end
			for class, pool in pools do
				for slot = #pool, used[class] + 1, -1 do
					release(pool[slot])
					pool[slot] = nil
				end
			end

			for group, parts in keyed do
				for part, object in parts do
					if stamp[object] ~= frame and sweep(object, now) then
						parts[part] = nil
					end
				end
				if next(parts) == nil then
					keyed[group] = nil
				end
			end

			for object, at in hideAt do
				if now >= at then
					hideAt[object] = nil
					if running[object] then
						stop(object, nil, nil)
					end
					write(object, caches[object], "Visible", false)
				end
			end

			for key, lane in lanes do
				if lane.dropping and lane.live <= 0 then
					freeLane(key, lane)
				end
			end
		end

		return {
			name = "gui",
			present = present,
			healthy = function(_watching: boolean): boolean
				return true
			end,
			objects = function(): number
				return all
			end,
			stale = function(): boolean
				return retry
			end,
			due = function(): number
				if laneLost then
					return 0
				end
				local soonest = math.huge
				for _, at in hideAt do
					soonest = math.min(soonest, at)
				end
				for _, at in leaving do
					soonest = math.min(soonest, at)
				end
				return soonest
			end,
			tweens = function(): number
				return started
			end,

			shiftLane = function(key: any, ox: number, oy: number): boolean
				local lane = lanes[key]
				if destroyed or lane == nil then
					return false
				end
				local cache = lane.frameCache
				local want = placeOf(cache, ox - lane.x, oy - lane.y)
				set(lane.frame, cache, "Position", want)
				return cache.Position == want
			end,

			laneReady = function(key: any): boolean
				if destroyed then
					return false
				end
				if lanes[key] ~= nil then
					return true
				end
				local host = gui and gui.host
				return host ~= nil and os.clock() >= laneRetryAt
			end,

			dropLane = function(key: any)
				local lane = lanes[key]
				if lane and not destroyed then
					lane.dropping = true
				end
			end,

			nudge = function(group: any, part: number, x: number, y: number): boolean
				local parts = keyed[group]
				local object = if parts then parts[part] else nil
				if destroyed or object == nil or laneOf[object] ~= nil or leaving[object] ~= nil then
					return false
				end
				local cache = caches[object]
				local want = placeOf(cache, x, y)
				set(object, cache, "Position", want)
				return cache.Position == want
			end,

			destroy = function()
				destroyed = true
				for _, list in running do
					for _, run in list do
						local tween = run.tween
						try(function()
							tween:Cancel()
						end)
					end
				end
				table.clear(running)
				for _, pool in pools do
					table.clear(pool)
				end
				for _, pool in spare do
					table.clear(pool)
				end
				table.clear(keyed)
				table.clear(caches)
				table.clear(gradients)
				table.clear(classOf)
				table.clear(stamp)
				table.clear(scopeOf)
				table.clear(hideAt)
				table.clear(leaving)
				table.clear(lanes)
				table.clear(laneOf)
				table.clear(trouble)
			end,
		}
	end

	local Choices = table.freeze({
		density = table.freeze({ "Compact", "Balanced", "Spacious" }),
		touchLayout = table.freeze({ "Auto", "On", "Off" }),
		scroll = table.freeze({ "Smooth", "Row by row" }),
		scrollSpeed = table.freeze({ "Slow", "Normal", "Fast" }),
		opacity = table.freeze({ "Solid", "See-through" }),
	})

	local function themeNames(): { string }
		local names = {}
		for _, theme in Themes do
			table.insert(names, theme.name)
		end
		return names
	end

	local function accentNames(): { string }
		local names = {}
		for _, accent in Accents do
			table.insert(names, accent.name)
		end
		return names
	end

	local function isOneOf(value: any, list: { string }): boolean
		return type(value) == "string" and table.find(list, value) ~= nil
	end

	local Store = {}

	function Store.defaults(theme: string?): Settings
		return {
			theme = if theme and isOneOf(theme, themeNames()) then theme else Themes[1].name,
			accent = "Theme",
			density = "Balanced",
			touchLayout = "Auto",
			reduceMotion = false,
			scroll = "Smooth",
			scrollSpeed = "Normal",
			opacity = "Solid",
			keys = {},
			winX = nil,
			winY = nil,
			winW = nil,
			winH = nil,
			minimized = false,
			custom = {},
			folded = {},
		}
	end

	local function themeChoices(): { string }
		local names = themeNames()
		table.insert(names, "Custom")
		return names
	end

	local function fileOf(folder: string): string
		return `{folder}/settings.json`
	end

	function Store.load(folder: string, theme: string?): (Settings, boolean)
		local settings = Store.defaults(theme)
		local ok, decoded = pcall(function(): any
			local path = fileOf(folder)
			if not isfile(path) then
				return nil
			end
			return HttpService:JSONDecode(readfile(path))
		end)
		if not ok or type(decoded) ~= "table" then
			return settings, false
		end
		local saved: { [string]: any } = decoded
		if isOneOf(saved.theme, themeChoices()) then
			settings.theme = saved.theme
		end
		if isOneOf(saved.accent, accentNames()) then
			settings.accent = saved.accent
		end
		for _, field in { "density", "touchLayout", "scroll", "scrollSpeed", "opacity" } do
			local list: { string } = (Choices :: any)[field]
			if isOneOf(saved[field], list) then
				(settings :: any)[field] = saved[field]
			end
		end
		if type(saved.custom) == "table" then
			for _, field in THEME_FIELDS do
				local value = saved.custom[field.key]
				if type(value) == "string" and string.match(value, "^%x%x%x%x%x%x$") then
					settings.custom[field.key] = value
				end
			end
		end
		if type(saved.folded) == "table" then
			for key, folded in saved.folded do
				if type(key) == "string" and type(folded) == "boolean" then
					settings.folded[key] = folded
				end
			end
		end
		if type(saved.reduceMotion) == "boolean" then
			settings.reduceMotion = saved.reduceMotion
		end
		if type(saved.minimized) == "boolean" then
			settings.minimized = saved.minimized
		end
		for _, field in { "winX", "winY", "winW", "winH" } do
			local value = saved[field]
			if type(value) == "number" and isFinite(value) then
				(settings :: any)[field] = math.round(value)
			end
		end
		if type(saved.keys) == "table" then
			for _, action in Config.ACTIONS do
				local list = saved.keys[action.id]
				if type(list) == "table" then
					local keys: { string } = {}
					for _, text in list do
						if type(text) == "string" and parseBinding(text) and #keys < 2 then
							table.insert(keys, text)
						end
					end
					settings.keys[action.id] = keys
				end
			end
		end
		return settings, true
	end

	local function themeFile(folder: string, name: string): string
		return `{folder}/themes/{name}.txt`
	end

	local function cleanThemeName(name: string): string
		local cleaned = string.gsub(string.gsub(name, "[^%w%s%-_]", ""), "^%s*(.-)%s*$", "%1")
		return string.sub(cleaned, 1, 32)
	end

	function Store.saveTheme(folder: string, name: string, code: string): boolean
		local ok, err = try(function()
			if not isfolder(`{folder}/themes`) then
				makefolder(`{folder}/themes`)
			end
			writefile(themeFile(folder, name), code)
		end)
		if not ok then
			report(`could not save the theme: {err}`)
		end
		return ok
	end

	function Store.listThemes(folder: string): { string }
		local names: { string } = {}
		pcall(function()
			if not isfolder(`{folder}/themes`) then
				return
			end
			for _, path in listfiles(`{folder}/themes`) do
				local name = string.match(path, "([^/\\]+)%.txt$")
				if name then
					table.insert(names, name)
				end
			end
		end)
		table.sort(names)
		return names
	end

	function Store.readTheme(folder: string, name: string): string?
		local ok, code = pcall(readfile, themeFile(folder, name))
		if ok and type(code) == "string" then
			return code
		end
		return nil
	end

	function Store.readImport(folder: string): string?
		local ok, text = pcall(readfile, `{folder}/themes/import.txt`)
		if ok and type(text) == "string" then
			return text
		end
		return nil
	end

	function Store.save(folder: string, settings: Settings): ()
		local ok, err = try(function()
			if not isfolder(folder) then
				makefolder(folder)
			end
			writefile(fileOf(folder), HttpService:JSONEncode(settings))
		end)
		if not ok then
			report(`could not save the settings: {err}`)
		end
	end

	local actionById: { [string]: ActionSpec } = {}
	for _, action in Config.ACTIONS do
		actionById[action.id] = action
	end

	local function bindingsFor(settings: Settings, toggleKey: string?): { [string]: { Binding } }
		local bindings: { [string]: { Binding } } = {}
		for _, action in Config.ACTIONS do
			local texts = settings.keys[action.id]
			if texts == nil then
				texts = if action.id == "toggle" and toggleKey then { toggleKey } else action.keys
			end
			local list: { Binding } = {}
			for _, text in texts do
				local binding = parseBinding(text)
				if binding then
					table.insert(list, binding)
				end
			end
			bindings[action.id] = list
		end
		return bindings
	end

	local function modifierCount(binding: Binding): number
		return (if binding.ctrl then 1 else 0)
			+ (if binding.shift then 1 else 0)
			+ (if binding.alt then 1 else 0)
	end

	local function resolveKey(
		bindings: { [string]: { Binding } },
		key: Enum.KeyCode,
		context: string,
		other: string?
	): string?
		local ctrl, shift, alt = modifiersHeld()
		local best: string? = nil
		local bestCount = -1
		for id, list in bindings do
			local spec = actionById[id]
			if spec == nil or (spec.context ~= context and spec.context ~= other) then
				continue
			end
			for _, binding in list do
				if binding.key ~= key then
					continue
				end
				if
					(binding.ctrl and not ctrl)
					or (binding.shift and not shift)
					or (binding.alt and not alt)
				then
					continue
				end
				local count = modifierCount(binding)
				if count > bestCount then
					best = id
					bestCount = count
				end
			end
		end
		return best
	end

	local function actionLabel(bindings: { [string]: { Binding } }, id: string): string?
		local list = bindings[id]
		local first = list and list[1]
		if first then
			return bindingLabel(first)
		end
		return nil
	end

	local function markDirty(window: Window): ()
		window.runtime.dirty = true
	end

	local function relayout(page: Page, quiet: boolean?): ()
		page.layoutDirty = true
		local window = page.window
		local search = window.search
		if search and not quiet and not rawequal(search.page, page) then
			search.stale = true
		end
		window.runtime.dirty = true
	end

	local function pagePath(page: Page): string
		local tab = page.tab
		local tabName = if tab then tab.name else "?"
		if tab and tab.implicit and rawequal(tab.implicit, page) then
			return tabName
		end
		return `{tabName} > {page.title}`
	end

	local function controlPath(control: Control): string
		return `{pagePath(control.section.page)} > {control.text}`
	end

	local function uniqueKey(base: string, taken: (key: string) -> boolean): string
		local key, count = base, 1
		while taken(key) do
			count += 1
			key = `{base} #{count}`
		end
		return key
	end

	local function foldKeyOf(section: Section, name: string): string
		return uniqueKey(`{section.page.keyPath} > {name}`, function(key: string): boolean
			for _, other in section.page.sections do
				if other.foldKey == key and not rawequal(other, section) then
					return true
				end
			end
			return false
		end)
	end

	local function fail(path: string, message: string): never
		error(`{path}: {message}`, 3)
	end

	local function snapSlider(slider: SliderState, value: number): number
		local min, max, step = slider.min, slider.max, slider.step
		local steps = math.round((math.clamp(value, min, max) - min) / step)
		local snapped = math.clamp(min + steps * step, min, max)
		local scale = 10 ^ math.max(stepDecimals(step), stepDecimals(min))
		local rounded = math.clamp(math.round(snapped * scale) / scale, min, max)
		return if rounded == 0 then 0 else rounded
	end

	local function sliderNumber(slider: SliderState, value: number): string
		local finer = slider.step
		if stepDecimals(slider.min) > stepDecimals(finer) then
			finer = slider.min
		end
		if value == slider.max and stepDecimals(slider.max) > stepDecimals(finer) then
			finer = slider.max
		end
		return formatNumber(value, finer)
	end

	local function sliderPieces(slider: SliderState, value: number): (string, string, string)
		local format = slider.format
		if format then
			local ok, text = pcall(format, value)
			if ok and type(text) == "string" then
				return slider.prefix, text, slider.suffix
			end
		end
		return slider.prefix, sliderNumber(slider, value), slider.suffix
	end

	local function sliderText(slider: SliderState, value: number): string
		local prefix, number, suffix = sliderPieces(slider, value)
		return prefix .. number .. suffix
	end

	local function rangeText(slider: SliderState): string
		local prefix, low = sliderPieces(slider, slider.value)
		return prefix .. low .. Config.RANGE_JOIN .. sliderText(slider, slider.high or slider.value)
	end

	local function readRange(path: string, slider: SliderState, value: any): (number, number)
		if type(value) ~= "table" then
			fail(path, "a range slider's value must be { low = ..., high = ... }")
		end
		local function read(given: any): number?
			if given == nil then
				return nil
			end
			if type(given) ~= "number" or not isFinite(given) then
				fail(path, "a range slider's values must be numbers")
			end
			return snapSlider(slider, given)
		end
		local low = read(if value.low ~= nil then value.low else value[1])
		local high = read(if value.high ~= nil then value.high else value[2])
		local currentHigh = slider.high or slider.value
		if low and high then
			return math.min(low, high), math.max(low, high)
		elseif low then
			return math.min(low, currentHigh), currentHigh
		elseif high then
			return slider.value, math.max(high, slider.value)
		end
		return slider.value, currentHigh
	end

	local function readChoices(path: string, choices: { any }): { Choice }
		if type(choices) ~= "table" then
			fail(path, "a dropdown's choices must be a list")
		end
		local list: { Choice } = {}
		for index, choice in choices do
			if type(choice) == "string" then
				table.insert(list, { text = choice, value = choice })
			elseif type(choice) == "table" and type(choice.text) == "string" then
				local description = choice.description
				table.insert(list, {
					text = choice.text,
					value = if choice.value == nil then choice.text else choice.value,
					dim = choice.dim == true,
					description = if type(description) == "string" and description ~= ""
						then description
						else nil,
				})
			else
				fail(path, `choice {index} is not text or {"{"} text = ..., value = ... {"}"}`)
			end
		end
		return list
	end

	local function choiceIndex(choices: { Choice }, value: any): number?
		for index, choice in choices do
			if choice.value == value then
				return index
			end
		end
		for index, choice in choices do
			if choice.text == value then
				return index
			end
		end
		return nil
	end

	local function refreshPicks(dropdown: DropdownState): ()
		local picks: { Choice } = {}
		local kept: { [any]: boolean } = {}
		for _, choice in dropdown.choices do
			if dropdown.selected[choice.value] and not kept[choice.value] then
				kept[choice.value] = true
				table.insert(picks, choice)
			end
		end
		dropdown.picks = picks
		dropdown.selected = kept
	end

	local function setPicks(dropdown: DropdownState, wanted: any): ()
		local choices = dropdown.choices
		local list: { any } = if type(wanted) == "table" and choiceIndex(choices, wanted) == nil
			then wanted
			else { wanted }
		local selected: { [any]: boolean } = {}
		local count = 0
		for _, item in list do
			local index = choiceIndex(choices, item)
			local value = if index then choices[index].value else nil
			if value ~= nil and not selected[value] and count < (dropdown.limit or math.huge) then
				selected[value] = true
				count += 1
			end
		end
		dropdown.selected = selected
		refreshPicks(dropdown)
	end

	local function pickedLists(dropdown: DropdownState): ({ any }, { string })
		local values: { any }, texts: { string } = {}, {}
		for index, choice in dropdown.picks do
			values[index] = choice.value
			texts[index] = choice.text
		end
		return values, texts
	end

	local function multiSummary(dropdown: DropdownState, fits: ((text: string) -> boolean)?): string
		local picks = dropdown.picks
		if #picks == 0 then
			return ""
		elseif #picks == 1 then
			return picks[1].text
		elseif #picks == 2 then
			local both = `{picks[1].text}, {picks[2].text}`
			if fits == nil or fits(both) then
				return both
			end
		end
		return `{#picks} Selected`
	end

	local function readKey(value: any): Enum.KeyCode?
		if typeof(value) == "EnumItem" and value.EnumType == Enum.KeyCode then
			return value :: any
		end
		if type(value) == "string" then
			local binding = parseBinding(value)
			return if binding then binding.key else nil
		end
		return nil
	end

	local function newControl(
		section: Section,
		kind: string,
		text: string,
		opts: ControlOptions?
	): Control
		local self = setmetatable({} :: ControlFields, Control)
		self.section = section
		self.kind = kind
		self.text = text
		self.description = opts and opts.description
		self.id = opts and opts.id
		self.enabled = not (opts and opts.enabled == false)
		self.reason = opts and opts.reason
		self.visible = not (opts and opts.visible == false)
		self.color = opts and opts.color
		self.runs = nil
		self.callback = nil
		self.listeners = {}
		self.tintKind = nil
		self.tintUntil = 0
		self.rippleX = nil
		self.destroyed = section.destroyed
		if not section.destroyed then
			table.insert(section.controls, self)
			relayout(section.page)

			local panel = PANEL_KEYS[section]
			local window = section.page.window
			local spot = if panel then window.rowSpots[panel] else nil
			if
				spot
				and spot.build >= window.runtime.builds - 1
				and self.visible
				and not window.settings.reduceMotion
				and os.clock() >= section.page.keptUntil
			then
				window.appearing[self] = window.runtime.now + Anim.FOLD + Anim.OPEN
			end
		end
		return self
	end

	function Control._fire(self: Control, ...: any): ()
		spawnCallback(controlPath(self), self.callback, ...)
	end

	function Control.get(self: Control): any
		local grid = self.grid
		if grid then
			local copies = {}
			for index, card in grid.cards do
				copies[index] = table.clone(card)
			end
			return copies
		end
		local toggle = self.toggle
		if toggle then
			return toggle.on
		end
		local slider = self.slider
		if slider then
			if slider.high then
				return { low = slider.value, high = slider.high }
			end
			return slider.value
		end
		local dropdown = self.dropdown
		if dropdown then
			if dropdown.multi then
				local values = pickedLists(dropdown)
				return values
			end
			local choice = dropdown.choices[dropdown.index]
			return choice and choice.value
		end
		local keybind = self.keybind
		if keybind then
			return keybind.key
		end
		local picker = self.picker
		if picker then
			return picker.value
		end
		local input = self.input
		if input then
			return input.value
		end
		return self.text
	end

	function Control._summary(self: Control): string
		local dropdown = self.dropdown
		if dropdown == nil then
			return ""
		end
		local room = dropdown.room
		if room == nil then
			return multiSummary(dropdown)
		end
		local window = self.section.page.window
		local size = window.metrics.text
		local font = fontFor("regular", size)
		local measure = window.runtime.measure
		return multiSummary(dropdown, function(text: string): boolean
			return measure:width(text, size, font) <= room
		end)
	end

	function Control.getText(self: Control): string
		local slider = self.slider
		if slider then
			return if slider.high then rangeText(slider) else sliderText(slider, slider.value)
		end
		local dropdown = self.dropdown
		if dropdown then
			if dropdown.multi then
				return self:_summary()
			end
			local choice = dropdown.choices[dropdown.index]
			return if choice then choice.text else ""
		end
		local keybind = self.keybind
		if keybind then
			local key = keybind.key
			return if key then keyLabel(key) else "None"
		end
		local picker = self.picker
		if picker then
			return `#{string.lower(picker.value:ToHex())}`
		end
		local input = self.input
		if input then
			return input.value
		end
		return self.text
	end

	function Control.setText(self: Control, text: string): ()
		if self.destroyed then
			return
		end
		if type(text) ~= "string" then
			fail(controlPath(self), "setText needs text")
		end
		if self.text == text and self.runs == nil then
			return
		end
		self.text = text
		self.runs = nil

		relayout(self.section.page, self.kind == "label" or self.kind == "separator")
	end

	function Control.set(self: Control, value: any): ()
		if self.destroyed then
			return
		end
		if self.grid then
			self:setCards(value)
			return
		end
		local window = self.section.page.window
		local toggle = self.toggle
		if toggle then
			toggle.on = value == true
			toggle.fill = if toggle.on then 1 else 0
			markDirty(window)
			return
		end
		local slider = self.slider
		if slider then
			if slider.high then
				slider.value, slider.high = readRange(controlPath(self), slider, value)
				markDirty(window)
				return
			end
			if type(value) ~= "number" or not isFinite(value) then
				fail(controlPath(self), "a slider's value must be a number")
			end
			slider.value = snapSlider(slider, value)
			markDirty(window)
			return
		end
		local dropdown = self.dropdown
		if dropdown then
			if dropdown.multi then
				setPicks(dropdown, value)
				markDirty(window)
				return
			end

			local index = if value == nil then 0 else choiceIndex(dropdown.choices, value)
			if index then
				dropdown.index = index
				relayout(self.section.page, true)
			end
			return
		end
		local keybind = self.keybind
		if keybind then
			keybind.key = readKey(value)
			self.section.page.window.runtime:_bindLinks()
			markDirty(window)
			return
		end
		local picker = self.picker
		if picker then
			if typeof(value) ~= "Color3" then
				fail(controlPath(self), "a color picker's value must be a Color3")
			end
			local h, sat, v = value:ToHSV()
			picker.value = value
			picker.h = if sat == 0 or v == 0 then picker.h else h
			picker.s = if v == 0 then picker.s else sat
			picker.v = v
			markDirty(window)
			return
		end
		local input = self.input
		if input then
			input.value = tostring(value)
			markDirty(window)
			return
		end
		if type(value) == "string" then
			self:setText(value)
		end
	end

	function Control.setDescription(self: Control, text: string?): ()
		self.description = text
		local window = self.section.page.window
		if window.tip and rawequal(window.tip, self) then
			relayout(self.section.page)
			local page = window:_currentPage()
			if page then
				page.layoutDirty = true
			end
		end
	end

	function Control.setVisible(self: Control, on: boolean): ()
		if self.destroyed or self.visible == (on == true) then
			return
		end
		self.visible = on == true
		local page = self.section.page
		local window = page.window

		if not window.settings.reduceMotion then
			window.slideRows = true
			if on then
				window.appearing[self] = window.runtime.now + Anim.FOLD + Anim.OPEN
			end
		end
		relayout(page)
	end

	function Control.setEnabled(self: Control, on: boolean, reason: string?): ()
		if self.destroyed then
			return
		end
		self.enabled = on == true
		self.reason = if on then nil else reason
		local window: any = self.section.page.window
		if not self.enabled then
			window:_stopRows(function(control: Control?): boolean
				return control ~= nil and rawequal(control, self)
			end, false)
		end
		if window.tip and rawequal(window.tip, self) then
			relayout(self.section.page)
		end
		markDirty(window)
	end

	function Control.onChange(self: Control, callback: ((...any) -> ())?): ()
		self.callback = callback
	end

	function Control.setRange(self: Control, min: number, max: number, step: number?): ()
		local slider = self.slider
		if self.destroyed then
			return
		end
		if slider == nil then
			fail(controlPath(self), "setRange is for sliders")
			return
		end
		if type(min) ~= "number" or type(max) ~= "number" or not (max > min) then
			fail(controlPath(self), "setRange needs min below max")
		end
		if step ~= nil and not (step > 0) then
			fail(controlPath(self), "a slider's step must be above 0")
		end
		slider.min = min
		slider.max = max
		slider.step = step or slider.step
		slider.value = snapSlider(slider, slider.value)
		if slider.high then
			slider.high = math.max(snapSlider(slider, slider.high), slider.value)
		end
		relayout(self.section.page)
	end

	function Control.setKey(self: Control, key: (string | Enum.KeyCode)?): ()
		if self.destroyed then
			return
		end
		if self.kind ~= "button" and self.kind ~= "toggle" then
			fail(controlPath(self), "only buttons and toggles take a key")
		end
		local code: Enum.KeyCode? = nil
		if key ~= nil then
			code = readKey(key)
			if code == nil then
				fail(controlPath(self), `{tostring(key)} is not a key`)
			end
		end
		local window = self.section.page.window
		local runtime = window.runtime
		if code then
			for _, other in runtime.windows do
				if resolveKey(other.bindings, code, "always") == "toggle" then

					self.keyNote = os.clock() + 1.5
					markDirty(window)
					return
				end
			end
		end
		self.linkKey = code
		local linked: any = runtime.linked
		linked[self] = if code then true else nil
		runtime:_bindLinks()
		markDirty(window)
	end

	function Control.getKey(self: Control): Enum.KeyCode?
		return self.linkKey
	end

	function Control.onPress(self: Control, fn: (() -> ())?): ()
		if self.kind ~= "keybind" then
			fail(controlPath(self), "only keybind rows take onPress")
		end
		self.pressCallback = fn
	end

	function Control.flash(self: Control, text: string?, kind: string?): ()
		if self.destroyed then
			return
		end
		local window = self.section.page.window
		local button = self.button
		if kind ~= "error" and button then
			button.flashText = if type(text) == "string" and text ~= "" then text else "Done"
			button.flashUntil = os.clock() + 1.2
			markDirty(window)
			return
		end
		self.tintKind = if kind == "error" then "error" else "done"
		self.tintUntil = os.clock() + Config.TINT_TIME
		markDirty(window)
	end

	local function readCards(path: string, cards: any): ({ GridCard }, boolean)
		if type(cards) ~= "table" then
			fail(path, "a grid's cards must be a list of { title, detail?, note?, image?, key? }")
		end
		local list: { GridCard } = {}
		local notes = false
		for _, card in cards do
			if type(card) ~= "table" or type(card.title) ~= "string" then
				fail(path, "each of a grid's cards needs a title")
			end
			local image: any = card.image
			if type(image) == "table" then
				local layers: { GridLayer } = {}
				for _, layer in image do
					if type(layer) ~= "table" or type(layer.image) ~= "string" then
						fail(path, "each layer of a card's image needs an image")
					end
					table.insert(layers, {
						image = layer.image,
						rectOffset = if typeof(layer.rectOffset) == "Vector2" then layer.rectOffset else nil,
						rectSize = if typeof(layer.rectSize) == "Vector2" then layer.rectSize else nil,
						color = if typeof(layer.color) == "Color3" then layer.color else nil,
						scale = if type(layer.scale) == "number" then math.clamp(layer.scale, 0.1, 1) else nil,
						pixel = layer.pixel ~= false,
					})
				end
				image = if #layers > 0 then layers else nil
			elseif type(image) ~= "string" or image == "" then
				image = nil
			end
			local note = if type(card.note) == "string" and card.note ~= "" then card.note else nil
			notes = notes or note ~= nil
			table.insert(list, {
				key = if card.key ~= nil then card.key else card.title,
				title = card.title,
				detail = if card.detail ~= nil then tostring(card.detail) else nil,
				note = note,
				image = image,
				dim = card.dim == true,
			})
		end
		return list, notes
	end

	function Control.setCards(self: Control, cards: { GridCard }): ()
		if self.destroyed then
			return
		end
		local grid = self.grid
		if grid == nil then
			fail(controlPath(self), "setCards is for grids")
			return
		end
		local list, notes = readCards(controlPath(self), cards)
		local reshaped = #list ~= #grid.cards or notes ~= grid.notes
		if not reshaped then
			for index, card in list do
				local old = grid.cards[index]
				if old.key ~= card.key or old.title ~= card.title then
					reshaped = true
					break
				end
			end
		end

		local keep: { [any]: boolean } = {}
		for _, card in list do
			keep[card.key] = true
		end
		for key in grid.owners do
			if not keep[key] then
				grid.owners[key] = nil
			end
		end
		grid.cards = list
		grid.notes = notes
		if reshaped then
			relayout(self.section.page)
		else
			markDirty(self.section.page.window)
		end
	end

	local function readRuns(path: string, runs: any): ({ LabelRun }?, string)
		if runs == nil then
			return nil, ""
		end
		if type(runs) ~= "table" then
			fail(path, "a label's runs must be a list of { text, color? }")
		end
		local list: { LabelRun } = {}
		local texts: { string } = {}
		for _, run in runs do
			if type(run) ~= "table" or type(run.text) ~= "string" then
				fail(path, "each of a label's runs needs text")
			end
			if run.color ~= nil and typeof(run.color) ~= "Color3" then
				fail(path, "a label run's color must be a Color3")
			end
			table.insert(list, { text = run.text, color = run.color })
			table.insert(texts, run.text)
		end
		if #list == 0 then
			return nil, ""
		end
		return list, table.concat(texts)
	end

	function Control.setRuns(self: Control, runs: { LabelRun }?): ()
		if self.destroyed then
			return
		end
		if self.kind ~= "label" then
			fail(controlPath(self), "setRuns is for labels")
		end
		local list, joined = readRuns(controlPath(self), runs)
		if list == nil and self.runs == nil then
			return
		end
		self.runs = list
		if list then
			self.text = joined
		end

		relayout(self.section.page, true)
	end

	function Control.setColor(self: Control, color: Color3?): ()
		if self.destroyed then
			return
		end
		self.color = if typeof(color) == "Color3" then color else nil
		markDirty(self.section.page.window)
	end

	function Control.setChoices(self: Control, choices: { any }): ()
		local dropdown = self.dropdown
		if self.destroyed then
			return
		end
		if dropdown == nil then
			fail(controlPath(self), "setChoices is for dropdowns")
			return
		end
		local current = dropdown.choices[dropdown.index]
		local list = readChoices(controlPath(self), choices)
		dropdown.choices = list
		if dropdown.multi then
			refreshPicks(dropdown)
		else
			local kept = current and choiceIndex(list, current.value)
			dropdown.index = kept or (if dropdown.placeholder == nil and #list > 0 then 1 else 0)
		end
		relayout(self.section.page)
		local window: any = self.section.page.window
		window:_refreshPopup(self)
	end

	local function newSection(page: Page, name: string?, opts: SectionOptions?): Section
		local self = setmetatable({} :: SectionFields, Section)
		self.page = page
		self.name = name
		self.controls = {}
		self.visible = true
		self.destroyed = page.destroyed
		self.collapsible = not (opts and opts.collapsible == false)
		self.foldedAtStart = opts ~= nil and opts.collapsed == true
		self.foldKey = if name then foldKeyOf(self, name) else nil

		local saved = if self.foldKey and self.collapsible
			then page.window.settings.folded[self.foldKey]
			else nil
		self.collapsed = name ~= nil and (if saved ~= nil then saved else self.foldedAtStart)
		page.window.sectionCounter += 1
		self.headerId = page.window.sectionCounter
		if not page.destroyed then
			table.insert(page.sections, self)
			relayout(page)
		end
		return self
	end

	function Section.setCollapsed(self: Section, on: boolean): ()
		local collapsed = on == true and self.name ~= nil
		if self.destroyed or self.collapsed == collapsed then
			return
		end
		self.collapsed = collapsed
		local window: any = self.page.window
		window:_foldSection(self)
	end

	function Section.isCollapsed(self: Section): boolean
		return self.collapsed
	end

	function Section.setName(self: Section, text: string?): ()
		if self.destroyed then
			return
		end
		if text ~= nil and type(text) ~= "string" then
			fail(pagePath(self.page), "a section's name must be text")
		end
		local name = if text == "" then nil else text
		if name == self.name then
			return
		end
		self.name = name
		local window = self.page.window
		if name == nil then
			self:setCollapsed(false)
		elseif self.foldKey == nil then

			local key = foldKeyOf(self, name)
			self.foldKey = key
			local saved = if self.collapsible then window.settings.folded[key] else nil
			self:setCollapsed(if saved ~= nil then saved else self.foldedAtStart)
		end
		if not window.settings.reduceMotion then
			window.slideRows = true
			if name then
				window.appearing[self] = window.runtime.now + Anim.FOLD + Anim.OPEN
			end
		end
		relayout(self.page)
	end

	function Section.setVisible(self: Section, on: boolean): ()
		if self.destroyed or self.visible == (on == true) then
			return
		end
		self.visible = on == true
		local window = self.page.window
		if not window.settings.reduceMotion then
			window.slideRows = true
			if self.visible then
				local fadeUntil = window.runtime.now + Anim.FOLD + Anim.OPEN
				window.appearing[self] = fadeUntil
				for _, control in self.controls do
					window.appearing[control] = fadeUntil
				end
			end
		end
		relayout(self.page)
	end

	function Section.label(self: Section, text: string, opts: ControlOptions?): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "label needs text")
		end
		local runs, joined = readRuns(pagePath(self.page), opts and opts.runs)
		local control = newControl(self, "label", if runs then joined else text, opts)
		control.runs = runs
		return control
	end

	function Section.grid(
		self: Section,
		text: string,
		cards: { GridCard },
		callback: ((key: any, card: GridCard) -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "grid needs a name")
		end
		local list, notes = readCards(`{pagePath(self.page)} > {text}`, cards)
		local cardWidth = opts and opts.cardWidth
		local emptyText = opts and opts.emptyText
		local grid: GridState = {
			cards = list,
			cardWidth = if type(cardWidth) == "number" then math.clamp(cardWidth, 60, 240) else 0,
			emptyText = if type(emptyText) == "string" and emptyText ~= ""
				then emptyText
				else "Nothing here",
			notes = notes,
			owners = {},
		}
		local control = newControl(self, "grid", text, opts)
		control.grid = grid
		control.callback = callback
		return control
	end

	function Section.separator(self: Section, text: string?, opts: ControlOptions?): Control
		if text ~= nil and type(text) ~= "string" then
			fail(pagePath(self.page), "a separator's name must be text")
		end
		return newControl(self, "separator", text or "", opts)
	end

	function Section.button(
		self: Section,
		text: string,
		callback: (() -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "button needs text")
		end
		local control = newControl(self, "button", text, opts)
		local confirm = opts and opts.confirm
		control.button = {
			confirm = if confirm == true
				then "Press again to confirm"
				elseif type(confirm) == "string" then confirm
				else nil,
			armedAt = nil,
			busy = opts ~= nil and opts.busy == true,
			running = false,
			done = if opts and type(opts.done) == "string" and opts.done ~= "" then opts.done else nil,
			flashText = nil,
			flashUntil = 0,
		}
		control.callback = callback
		if opts and opts.key ~= nil then
			control:setKey(opts.key)
		end
		control.keyCallback = if opts then opts.onKey :: any else nil
		return control
	end

	function Section.toggle(
		self: Section,
		text: string,
		default: boolean?,
		callback: ((on: boolean) -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "toggle needs text")
		end
		local control = newControl(self, "toggle", text, opts)
		local on = default == true
		control.toggle = { on = on, fill = if on then 1 else 0 }
		control.callback = callback :: any
		if opts and opts.key ~= nil then
			control:setKey(opts.key)
		end
		control.keyCallback = if opts then opts.onKey :: any else nil
		return control
	end

	function Section.slider(
		self: Section,
		text: string,
		default: number,
		callback: ((value: number) -> ())?,
		opts: ControlOptions?
	): Control
		local path = `{pagePath(self.page)} > {text}`
		if type(text) ~= "string" then
			fail(pagePath(self.page), "slider needs text")
		end
		local min = (opts and opts.min) or 0
		local max = (opts and opts.max) or 100
		local step = (opts and opts.step) or 1
		if not (max > min) then
			fail(path, "a slider needs min below max")
		end
		if not (step > 0) then
			fail(path, "a slider's step must be above 0")
		end
		if type(default) ~= "number" or not isFinite(default) then
			fail(path, "a slider needs a number to start at")
		end
		local control = newControl(self, "slider", text, opts)
		local prefix = opts and opts.prefix
		local suffix = opts and opts.suffix
		local slider: SliderState = {
			value = min,
			min = min,
			max = max,
			step = step,
			format = opts and opts.format,
			prefix = if type(prefix) == "string" then prefix else "",
			suffix = if type(suffix) == "string" then suffix else "",
		}
		slider.value = snapSlider(slider, default)
		control.slider = slider
		control.callback = callback :: any
		return control
	end

	function Section.rangeslider(
		self: Section,
		text: string,
		low: number,
		high: number,
		callback: ((low: number, high: number) -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "rangeslider needs text")
		end
		local path = `{pagePath(self.page)} > {text}`
		if type(low) ~= "number" or type(high) ~= "number" or not isFinite(low) or not isFinite(high) then
			fail(path, "a range slider needs two numbers to start at")
		end
		local control = self:slider(text, low, nil, opts)
		local slider = control.slider
		if slider then
			slider.high = slider.value
			slider.value, slider.high = readRange(path, slider, { low = low, high = high })
		end
		control.callback = callback :: any
		return control
	end

	function Section.dropdown(
		self: Section,
		text: string,
		choices: { any },
		default: any,
		callback: ((value: any, text: string) -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "dropdown needs text")
		end
		local list = readChoices(`{pagePath(self.page)} > {text}`, choices)
		local control = newControl(self, "dropdown", text, opts)
		local placeholder = opts and opts.placeholder
		local emptyText = opts and opts.emptyText
		local highlight = opts and opts.onHighlight
		local picked = if default ~= nil then choiceIndex(list, default) else nil
		control.dropdown = {
			choices = list,

			index = picked or (if placeholder == nil and #list > 0 then 1 else 0),
			search = opts ~= nil and opts.search == true,
			placeholder = if type(placeholder) == "string" then placeholder else nil,
			emptyText = if type(emptyText) == "string" and emptyText ~= ""
				then emptyText
				else "Nothing here",
			onHighlight = if type(highlight) == "function" then highlight else nil,
			multi = false,
			selected = {},
			picks = {},
			limit = nil,
			room = nil,
		}
		control.callback = callback :: any
		return control
	end

	function Section.multidropdown(
		self: Section,
		text: string,
		choices: { any },
		default: any,
		callback: ((values: { any }, texts: { string }) -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "multidropdown needs text")
		end
		local limit = opts and opts.limit
		if limit ~= nil and (type(limit) ~= "number" or not isFinite(limit) or limit < 1) then
			fail(`{pagePath(self.page)} > {text}`, "a multi-select's limit must be 1 or more")
		end
		local control = self:dropdown(text, choices, nil, nil, opts)
		local dropdown = control.dropdown
		if dropdown then
			dropdown.index = 0
			dropdown.multi = true
			dropdown.limit = if limit then math.floor(limit) else nil
			setPicks(dropdown, default)
		end
		control.callback = callback :: any
		return control
	end

	function Section.keybind(
		self: Section,
		text: string,
		default: (string | Enum.KeyCode)?,
		callback: ((key: Enum.KeyCode?) -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "keybind needs text")
		end
		local control = newControl(self, "keybind", text, opts)
		control.keybind = { key = readKey(default) }
		control.callback = callback :: any
		control.pressCallback = opts and opts.onPress

		local runtime = self.page.window.runtime
		runtime.linked[control] = true
		runtime:_bindLinks()
		return control
	end

	function Section.colorpicker(
		self: Section,
		text: string,
		default: Color3?,
		callback: ((color: Color3) -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "colorpicker needs text")
		end
		if default ~= nil and typeof(default) ~= "Color3" then
			fail(`{pagePath(self.page)} > {text}`, "a color picker starts at a Color3")
		end
		local control = newControl(self, "color", text, opts)
		local color = default or Color3.new(1, 1, 1)
		local h, s, v = color:ToHSV()
		control.picker = { value = color, h = h, s = s, v = v }
		control.callback = callback :: any
		return control
	end

	function Section.input(
		self: Section,
		text: string,
		default: string?,
		callback: ((text: string) -> ())?,
		opts: ControlOptions?
	): Control
		if type(text) ~= "string" then
			fail(pagePath(self.page), "input needs text")
		end
		local maxLength = opts and opts.maxLength
		if maxLength ~= nil and (type(maxLength) ~= "number" or not (maxLength >= 1)) then
			fail(`{pagePath(self.page)} > {text}`, "maxLength must be a number of at least 1")
		end
		local control = newControl(self, "input", text, opts)
		local paste = opts ~= nil and opts.paste == true
		local most = if maxLength
			then math.floor(math.min(maxLength, 2 ^ 31))
			else typingLimit(if paste then "code" else "text")
		control.input = {
			value = default or "",
			placeholder = (opts and opts.placeholder) or "",
			paste = paste,
			maxLength = most,
		}
		control.callback = callback :: any
		return control
	end

	local function newPage(window: Window, tab: Tab?, name: string, owner: Control?): Page
		local self = setmetatable({} :: PageFields, Page)
		self.window = window
		self.tab = tab
		self.owner = owner
		self.keyPath = if tab then `{tab.name} > {name}` else name
		self.name = name
		self.title = name
		self.sections = {}
		self.implicit = nil
		self.scroll = 0
		self.scrollTarget = 0
		self.layout = nil
		self.layoutDirty = true
		self.drawnScroll = 0
		self.scrolledAt = -math.huge
		self.keptScroll = nil
		self.keptUntil = 0
		self.janitor = newJanitor()
		self.destroyed = false
		return self
	end

	function Section.submenu(self: Section, text: string, opts: ControlOptions?): Page
		if type(text) ~= "string" then
			fail(pagePath(self.page), "submenu needs text")
		end
		local control = newControl(self, "submenu", text, opts)
		local parent = self.page
		local page = newPage(parent.window, parent.tab, text, control)

		page.keyPath = uniqueKey(`{parent.keyPath} > {text}`, function(key: string): boolean
			for _, section in parent.sections do
				for _, row in section.controls do
					if row.submenu and row.submenu.keyPath == key then
						return true
					end
				end
			end
			return false
		end)
		page.destroyed = control.destroyed
		control.submenu = page
		return page
	end

	function Page._section(self: Page): Section
		local implicit = self.implicit
		if implicit and not implicit.destroyed then
			return implicit
		end
		local section = newSection(self, nil)
		self.implicit = section
		return section
	end

	function Page.section(self: Page, name: string?, opts: SectionOptions?): Section
		if name ~= nil and type(name) ~= "string" then
			fail(pagePath(self), "a section's name must be text")
		end
		return newSection(self, name, opts)
	end

	function Page.label(self: Page, text: string, opts: ControlOptions?): Control
		return self:_section():label(text, opts)
	end

	function Page.grid(
		self: Page,
		text: string,
		cards: { GridCard },
		callback: ((key: any, card: GridCard) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():grid(text, cards, callback, opts)
	end

	function Page.separator(self: Page, text: string?, opts: ControlOptions?): Control
		return self:_section():separator(text, opts)
	end

	function Page.button(
		self: Page,
		text: string,
		callback: (() -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():button(text, callback, opts)
	end

	function Page.toggle(
		self: Page,
		text: string,
		default: boolean?,
		callback: ((on: boolean) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():toggle(text, default, callback, opts)
	end

	function Page.slider(
		self: Page,
		text: string,
		default: number,
		callback: ((value: number) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():slider(text, default, callback, opts)
	end

	function Page.dropdown(
		self: Page,
		text: string,
		choices: { any },
		default: any,
		callback: ((value: any, text: string) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():dropdown(text, choices, default, callback, opts)
	end

	function Page.rangeslider(
		self: Page,
		text: string,
		low: number,
		high: number,
		callback: ((low: number, high: number) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():rangeslider(text, low, high, callback, opts)
	end

	function Page.multidropdown(
		self: Page,
		text: string,
		choices: { any },
		default: any,
		callback: ((values: { any }, texts: { string }) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():multidropdown(text, choices, default, callback, opts)
	end

	function Page.keybind(
		self: Page,
		text: string,
		default: (string | Enum.KeyCode)?,
		callback: ((key: Enum.KeyCode?) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():keybind(text, default, callback, opts)
	end

	function Page.colorpicker(
		self: Page,
		text: string,
		default: Color3?,
		callback: ((color: Color3) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():colorpicker(text, default, callback, opts)
	end

	function Page.input(
		self: Page,
		text: string,
		default: string?,
		callback: ((text: string) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_section():input(text, default, callback, opts)
	end

	function Page.submenu(self: Page, text: string, opts: ControlOptions?): Page
		return self:_section():submenu(text, opts)
	end

	function Page.setTitle(self: Page, text: string): ()
		self.title = text
		markDirty(self.window)
	end

	function Page.onDestroy(self: Page, fn: () -> ()): ()
		if self.destroyed then
			local ok, err = try(fn)
			if not ok then
				report(`{pagePath(self)} cleanup failed: {err}`)
			end
			return
		end
		self.janitor:give(fn)
	end

	function Page.track(self: Page, item: unknown): ()
		if self.destroyed then
			local janitor = newJanitor()
			if janitor:give(item) then
				janitor:destroy()
			end
			return
		end
		if not self.janitor:give(item) then
			report(`{pagePath(self)}: track() got something it cannot clean up ({typeof(item)})`)
		end
	end

	function Page.clear(self: Page, keepScroll: boolean?): ()
		local scroll = self.scrollTarget
		for index = #self.sections, 1, -1 do
			local section = self.sections[index]
			section:Destroy()
		end
		self.implicit = nil
		if keepScroll == true then

			self.keptScroll = scroll
			self.keptUntil = os.clock() + 1
		else
			self.keptScroll = nil
			self.scroll = 0
			self.scrollTarget = 0
		end
		relayout(self)
	end

	local function taskChanged(self: Task): ()
		self.window.runtime.dirty = true
	end

	function Task.set(self: Task, fields: TaskUpdate): ()
		if self.destroyed or type(fields) ~= "table" then
			return
		end
		if type(fields.title) == "string" then
			self.title = fields.title
		end
		if type(fields.phase) == "string" then
			self.phase = fields.phase
		end
		if type(fields.detail) == "string" then
			self.detail = fields.detail
		end
		local done, total = fields.done, fields.total
		if type(done) == "number" and isFinite(done) then
			self.done = math.max(0, done)
		end
		if type(total) == "number" and isFinite(total) then
			self.total = math.max(0, total)
		end
		taskChanged(self)
	end

	function Task.step(self: Task, n: number?): ()
		if self.destroyed then
			return
		end
		local add = if type(n) == "number" and isFinite(n) then n else 1
		self.done = math.max(0, self.done + add)
		taskChanged(self)
	end

	function Task.finish(self: Task, message: string?, ok: boolean?): ()
		if self.destroyed or self.finished then
			return
		end
		self.finished = true
		self.ok = ok ~= false
		self.endedAt = os.clock()
		if type(message) == "string" and message ~= "" then
			self.phase = message
		end
		self.detail = ""
		taskChanged(self)
	end

	function Task.isStopped(self: Task): boolean
		return self.stopped
	end

	function Task.Destroy(self: Task): ()
		if self.destroyed then
			return
		end
		self.destroyed = true
		self.closing = true
		taskChanged(self)
	end

	function Page.task(self: Page, title: string, opts: TaskOptions?): Task
		if type(title) ~= "string" then
			fail(pagePath(self), "task needs a title")
		end
		if opts ~= nil and type(opts) ~= "table" then
			fail(`{pagePath(self)} > {title}`, "a task's options must be a table")
		end
		local total = opts and opts.total
		local onStop = opts and opts.onStop
		local window = self.window
		local card = setmetatable({} :: TaskFields, Task)
		card.page = self
		card.window = window
		card.title = title
		card.phase = ""
		card.detail = ""
		card.done = 0
		card.total = if type(total) == "number" and isFinite(total) then math.max(0, total) else 0
		card.onStop = if type(onStop) == "function" then onStop else nil
		card.stopped = false
		card.finished = false
		card.ok = true
		card.born = os.clock()
		card.endedAt = nil

		card.destroyed = self.destroyed or window.destroyed
		card.closing = card.destroyed
		card.closedAt = nil
		card.shownAt = nil
		card.lastY = nil
		if not card.destroyed then
			table.insert(window.runtime.tasks, card)
			window.runtime.dirty = true
		end
		return card
	end

	function Page.status(self: Page, id: string, text: string?, color: Color3?): ()
		if self.destroyed then
			return
		end
		if type(id) ~= "string" then
			fail(pagePath(self), "status needs an id (text)")
		end
		local window = self.window
		local statuses = window.statuses
		local found: number? = nil
		for index, entry in statuses do
			if entry.id == id then
				found = index
				break
			end
		end
		if text == nil then
			if found and rawequal(statuses[found].page, self) then
				table.remove(statuses, found)
				markDirty(window)
			end
			return
		end
		local entry: StatusEntry = {
			id = id,
			text = tostring(text),
			color = if typeof(color) == "Color3" then color else nil,
			page = self,
		}
		if found then
			statuses[found] = entry
		else
			table.insert(statuses, entry)
		end
		markDirty(window)
	end

	function Page.prompt(self: Page, id: string, spec: PromptSpec): ()
		if self.destroyed then
			return
		end
		if type(id) ~= "string" then
			fail(pagePath(self), "prompt needs an id (text)")
		end
		if type(spec) ~= "table" or type(spec.keys) ~= "table" then
			fail(pagePath(self), "a prompt needs keys ({} for none)")
		end
		local keys: { PromptKey } = {}
		for _, key in spec.keys do
			if type(key) == "table" and key.key ~= nil then
				local callback = key.callback
				table.insert(keys, {
					key = tostring(key.key),
					text = if key.text ~= nil then tostring(key.text) else "",
					callback = if type(callback) == "function" then callback else nil,
				})
			end
		end
		local lines: { string } = {}
		local given = spec.lines
		if type(given) == "table" then
			for _, line in given do
				if type(line) == "string" then
					table.insert(lines, line)
				end
			end
		end
		local title = if type(spec.title) == "string" then spec.title else ""
		local window = self.window
		local runtime = window.runtime
		for _, entry in runtime.prompts do
			if entry.id == id and rawequal(entry.window, window) then
				entry.page = self
				entry.title = title
				entry.lines = lines
				entry.keys = keys
				runtime.dirty = true
				return
			end
		end
		table.insert(runtime.prompts, {
			id = id,
			page = self,
			window = window,
			title = title,
			lines = lines,
			keys = keys,
			shownAt = nil,
		})
		runtime.dirty = true
	end

	function Page.hidePrompt(self: Page, id: string): ()
		local runtime = self.window.runtime
		for index, entry in runtime.prompts do
			if entry.id == id and rawequal(entry.page, self) then
				table.remove(runtime.prompts, index)
				table.insert(runtime.promptsGone, entry)
				runtime.dirty = true
				return
			end
		end
	end

	local function dropHud(page: Page): ()
		local window = page.window
		local statuses = window.statuses
		for index = #statuses, 1, -1 do
			if rawequal(statuses[index].page, page) then
				table.remove(statuses, index)
			end
		end
		local runtime = window.runtime
		local prompts = runtime.prompts
		for index = #prompts, 1, -1 do
			local entry = prompts[index]
			if rawequal(entry.page, page) then
				table.remove(prompts, index)
				table.insert(runtime.promptsGone, entry)
			end
		end
		for _, card in runtime.tasks do
			if rawequal(card.page, page) then
				card:Destroy()
			end
		end
		runtime.dirty = true
	end

	function Control.Destroy(self: Control): ()
		if self.destroyed then
			return
		end
		self.destroyed = true
		local section = self.section
		local runtime = section.page.window.runtime
		local editing = runtime.editing
		if editing and rawequal(editing.control, self) then
			runtime:finishEdit(false)
		end
		if runtime.capturing and rawequal(runtime.capturing, self) then
			runtime:endCapture()
		end

		local window = section.page.window
		if window.picking and rawequal(window.picking, self) then
			window.picking = nil
		end
		if window.tip and rawequal(window.tip, self) then
			window.tip = nil
		end
		if self.linkKey then
			local linked: any = runtime.linked
			linked[self] = nil
			runtime:_bindLinks()
		end
		local index = table.find(section.controls, self)
		if index then
			table.remove(section.controls, index)
		end
		local submenu = self.submenu
		if submenu then
			submenu:Destroy()
		end
		relayout(section.page)
	end

	function Section.Destroy(self: Section): ()
		if self.destroyed then
			return
		end
		self.destroyed = true
		for index = #self.controls, 1, -1 do
			self.controls[index]:Destroy()
		end
		local page = self.page
		local index = table.find(page.sections, self)
		if index then
			table.remove(page.sections, index)
		end
		relayout(page)
	end

	function Page.Destroy(self: Page): ()
		if self.destroyed then
			return
		end
		self.destroyed = true
		for index = #self.sections, 1, -1 do
			local section = self.sections[index]
			for controlIndex = #section.controls, 1, -1 do
				section.controls[controlIndex]:Destroy()
			end
			section.destroyed = true
		end
		table.clear(self.sections)
		self.janitor:destroy()
		dropHud(self)
		local window = self.window

		for index, open in window.stack do
			if rawequal(open, self) then
				for _ = #window.stack, index, -1 do
					table.remove(window.stack)
				end
				break
			end
		end
		local tab = self.tab
		if tab and self.owner == nil then
			local index = table.find(tab.pages, self)
			if index then
				table.remove(tab.pages, index)
				tab.pageIndex = math.clamp(tab.pageIndex, 1, math.max(1, #tab.pages))
			end
			if tab.implicit and rawequal(tab.implicit, self) then
				tab.implicit = nil
			end
		end
		markDirty(window)
	end

	local function newTab(window: Window, name: string, builtin: boolean): Tab
		local self = setmetatable({} :: TabFields, Tab)
		self.window = window
		self.name = name
		self.pages = {}
		self.pageIndex = 1
		self.implicit = nil
		self.builtin = builtin
		self.destroyed = false
		return self
	end

	function Tab.page(self: Tab, name: string): Page
		if type(name) ~= "string" or name == "" then
			fail(self.name, "a page needs a name")
		end
		local page = newPage(self.window, self, name, nil)
		if self.destroyed then
			page.destroyed = true
			return page
		end
		for index, existing in self.pages do
			if existing.name == name then
				existing:Destroy()
				table.insert(self.pages, index, page)
				markDirty(self.window)
				return page
			end
		end
		table.insert(self.pages, page)
		markDirty(self.window)
		return page
	end

	function Tab._page(self: Tab): Page
		local implicit = self.implicit
		if implicit and not implicit.destroyed then
			return implicit
		end
		local page = newPage(self.window, self, self.name, nil)
		page.destroyed = self.destroyed
		if not self.destroyed then
			table.insert(self.pages, 1, page)
		end
		self.implicit = page
		return page
	end

	function Tab.section(self: Tab, name: string?, opts: SectionOptions?): Section
		return self:_page():section(name, opts)
	end

	function Tab.label(self: Tab, text: string, opts: ControlOptions?): Control
		return self:_page():label(text, opts)
	end

	function Tab.grid(
		self: Tab,
		text: string,
		cards: { GridCard },
		callback: ((key: any, card: GridCard) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():grid(text, cards, callback, opts)
	end

	function Tab.separator(self: Tab, text: string?, opts: ControlOptions?): Control
		return self:_page():separator(text, opts)
	end

	function Tab.button(self: Tab, text: string, callback: (() -> ())?, opts: ControlOptions?): Control
		return self:_page():button(text, callback, opts)
	end

	function Tab.toggle(
		self: Tab,
		text: string,
		default: boolean?,
		callback: ((on: boolean) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():toggle(text, default, callback, opts)
	end

	function Tab.slider(
		self: Tab,
		text: string,
		default: number,
		callback: ((value: number) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():slider(text, default, callback, opts)
	end

	function Tab.dropdown(
		self: Tab,
		text: string,
		choices: { any },
		default: any,
		callback: ((value: any, text: string) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():dropdown(text, choices, default, callback, opts)
	end

	function Tab.rangeslider(
		self: Tab,
		text: string,
		low: number,
		high: number,
		callback: ((low: number, high: number) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():rangeslider(text, low, high, callback, opts)
	end

	function Tab.multidropdown(
		self: Tab,
		text: string,
		choices: { any },
		default: any,
		callback: ((values: { any }, texts: { string }) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():multidropdown(text, choices, default, callback, opts)
	end

	function Tab.keybind(
		self: Tab,
		text: string,
		default: (string | Enum.KeyCode)?,
		callback: ((key: Enum.KeyCode?) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():keybind(text, default, callback, opts)
	end

	function Tab.colorpicker(
		self: Tab,
		text: string,
		default: Color3?,
		callback: ((color: Color3) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():colorpicker(text, default, callback, opts)
	end

	function Tab.input(
		self: Tab,
		text: string,
		default: string?,
		callback: ((text: string) -> ())?,
		opts: ControlOptions?
	): Control
		return self:_page():input(text, default, callback, opts)
	end

	function Tab.submenu(self: Tab, text: string, opts: ControlOptions?): Page
		return self:_page():submenu(text, opts)
	end

	function Tab.Destroy(self: Tab): ()
		if self.destroyed then
			return
		end
		self.destroyed = true
		for index = #self.pages, 1, -1 do
			self.pages[index]:Destroy()
		end
		local window = self.window
		local index = table.find(window.tabs, self)
		if index then
			local wasCurrent = index == window.tabIndex
			table.remove(window.tabs, index)
			if index < window.tabIndex or window.tabIndex > #window.tabs then
				window.tabIndex = math.max(1, window.tabIndex - 1)
			end
			if wasCurrent then
				table.clear(window.stack)
			end
		end
		markDirty(window)
	end

	function Window._currentTab(self: Window): Tab?
		return self.tabs[self.tabIndex]
	end

	function Window._currentPage(self: Window): Page?
		local search = self.search
		if search then
			return search.page
		end
		local count = #self.stack
		if count > 0 then
			local top = self.stack[count]
			if not top.destroyed then
				return top
			end
			table.clear(self.stack)
		end
		local tab = self:_currentTab()
		if tab == nil then
			return nil
		end
		return tab.pages[tab.pageIndex]
	end

	function Window._applySettings(self: Window): ()
		local settings = self.settings
		local runtime = self.runtime
		local before = self.theme
		self.theme = if settings.theme == "Custom"
			then customTheme(settings.custom)
			else applyAccent(themeNamed(settings.theme), settings.accent)
		self:_themeChanged(before)
		local touch = settings.touchLayout == "On"
			or (settings.touchLayout == "Auto" and runtime.touchDevice)
		self.touchLayout = touch
		self.metrics = metricsFor(settings.density, touch)
		local viewport = runtime.viewport
		self.docked = touch and math.min(viewport.X, viewport.Y) < Config.PHONE_SHORT_SIDE
		for _, tab in self.tabs do
			for _, page in tab.pages do
				page.layoutDirty = true
			end
		end
		for _, page in self.stack do
			page.layoutDirty = true
		end
		self:_place()
		markDirty(self)
	end

	function Window._applyColors(self: Window): ()
		local settings = self.settings
		local before = self.theme
		self.theme = if settings.theme == "Custom"
			then customTheme(settings.custom)
			else applyAccent(themeNamed(settings.theme), settings.accent)
		self:_themeChanged(before)
		markDirty(self)
	end

	local function themeColors(theme: Theme): { [string]: Color3 }
		local colors: { [string]: Color3 } = {}
		for _, field in THEME_FIELDS do
			colors[field.key] = (theme :: any)[field.key]
		end
		return colors
	end

	function Window._themeChanged(self: Window, before: Theme?): ()
		if before == nil or #self.themeListeners == 0 or self.destroyed then
			return
		end
		local theme = self.theme
		local differs = false
		for _, field in THEME_FIELDS do
			if (before :: any)[field.key] ~= (theme :: any)[field.key] then
				differs = true
				break
			end
		end
		if not differs then
			return
		end
		local listeners = self.themeListeners
		for _, listener in table.clone(listeners) do

			spawnCallback(`{self.title} theme change`, function(colors: { [string]: Color3 })
				if not self.destroyed and table.find(listeners, listener) ~= nil then
					listener(colors)
				end
			end, themeColors(theme))
		end
	end

	function Window._place(self: Window): ()
		local runtime = self.runtime
		local safe = runtime.safe
		local margin = Config.WINDOW_MARGIN

		local left, right = math.ceil(safe.x), math.floor(safe.x + safe.w)
		local top, bottom = math.ceil(math.max(safe.y, runtime.inset)), math.floor(safe.y + safe.h)
		local roomW, roomH = math.max(0, right - left), math.max(0, bottom - top)
		if self.docked then
			local portrait = roomH > roomW
			local w = if portrait
				then roomW
				else math.min(Config.DOCK_W, math.floor(roomW * Config.DOCK_SHARE))
			self.rect = { x = right - w, y = top, w = w, h = roomH }
			return
		end
		local settings = self.settings
		local defaultW = if self.touchLayout then Config.TABLET_W else Config.WINDOW_W
		local maxW = math.max(200, roomW - margin * 2)
		local maxH = math.max(160, roomH - margin)
		local w = math.clamp(
			math.round(settings.winW or defaultW),
			math.min(Config.WINDOW_MIN_W, maxW),
			maxW
		)
		local h = math.clamp(
			math.round(settings.winH or Config.WINDOW_H),
			math.min(Config.WINDOW_MIN_H, maxH),
			maxH
		)
		local x = math.round(settings.winX or (right - w - margin))
		local y = math.round(settings.winY or (top + margin))
		x = math.clamp(x, left, math.max(left, right - w))
		y = math.clamp(y, top, math.max(top, bottom - h))
		self.rect = { x = x, y = y, w = w, h = h }
	end

	function Window._queueSave(self: Window): ()
		if self.saveQueued or self.destroyed then
			return
		end
		self.saveQueued = true
		task.delay(Config.SAVE_DELAY, function()
			self.saveQueued = false
			if not self.destroyed then
				Store.save(self.folder, self.settings)
			end
		end)
	end

	function Window._rememberRect(self: Window): ()
		if self.docked then
			return
		end
		local rect = self.rect
		local settings = self.settings
		settings.winX = math.round(rect.x)
		settings.winY = math.round(rect.y)
		settings.winW = math.round(rect.w)
		settings.winH = math.round(rect.h)
		self:_queueSave()
	end

	function Window._barsHeight(self: Window): number
		local metrics = self.metrics
		local height = metrics.title + metrics.tabs
		if self.search then
			return height
		end
		local tab = self:_currentTab()
		if tab and #tab.pages >= 2 then
			height += metrics.pages
		end
		if #self.stack > 0 then
			height += metrics.tabs
		end
		return height
	end

	function Window._profileHeight(self: Window): number
		return if self.profile then self.metrics.title else 0
	end

	function Window._content(self: Window): Rect
		local rect = self.rect
		local top = rect.y + self:_barsHeight()
		local bottom = if self.profile
			then rect.y + rect.h - self:_profileHeight()
			else rect.y + rect.h - 1
		return { x = rect.x + 1, y = top, w = rect.w - 2, h = math.max(0, bottom - top) }
	end

	function Window._tipText(self: Window, control: Control): string?
		local runtime = self.runtime
		local capturing = runtime.capturing
		local note = runtime.captureNote
		if capturing and note and rawequal(capturing, control) then
			return note
		end
		if
			control.kind == "label"
			or control.kind == "separator"
			or self.search ~= nil
			or control.target ~= nil
		then
			return nil
		end
		local reason = control.reason
		if not control.enabled and reason and reason ~= "" then
			return reason
		end

		local dropdown = control.dropdown
		local picked = dropdown and dropdown.choices[dropdown.index]
		if picked and picked.description then
			return picked.description
		end
		local text = control.description
		if text == nil or text == "" then
			return nil
		end
		return text
	end

	function Window._tipLines(self: Window, control: Control, width: number): ({ string }?, number)
		local text = self:_tipText(control)
		if text == nil then
			return nil, 0
		end
		local metrics = self.metrics
		local measure = self.runtime.measure
		local font = fontFor("regular", metrics.small)
		local lines = measure:wrap(text, width - metrics.pad * 2, metrics.small, font)
		local lineH = math.ceil(measure:height(metrics.small, font)) + 2
		return lines, #lines * lineH + 6
	end

	function Window._pickerSize(self: Window): (number, number, number, number)
		local metrics = self.metrics
		local touch = metrics.touch
		local barH = if touch then 12 else 8
		local boxH = metrics.row - (if touch then 11 else 9)
		local rest = 4 + 12 + barH + 12 + boxH + 10
		local room = self:_content().h - metrics.row - rest - 4
		local fieldH = math.clamp(room, 60, if touch then 150 else 120)
		return fieldH, barH, boxH, fieldH + rest
	end

	type GridShape = {
		columns: number,
		cardW: number,
		cardH: number,
		icon: number,
		rows: number,
		titleH: number,
		detailH: number,
		noteH: number,
	}
	local GRID_GAP = 6
	local GRID_TOP = 4
	local GRID_BOTTOM = 6

	local function gridShape(window: Window, grid: GridState, width: number): GridShape
		local metrics = window.metrics
		local measure = window.runtime.measure
		local narrowest = if grid.cardWidth > 0
			then grid.cardWidth
			elseif metrics.touch then 104
			else 92
		local inner = math.max(1, width - metrics.pad * 2)
		local columns = math.max(1, math.floor((inner + GRID_GAP) / (narrowest + GRID_GAP)))
		local cardW = math.floor((inner - GRID_GAP * (columns - 1)) / columns)
		local icon = if metrics.touch then 40 else 32
		local titleH = math.ceil(measure:height(metrics.small, fontFor("medium", metrics.small)))
		local detailH = math.ceil(measure:height(metrics.mono, fontFor("mono", metrics.mono)))
		local noteH = if grid.notes
			then math.ceil(measure:height(metrics.small, fontFor("regular", metrics.small))) + 1
			else 0
		return {
			columns = columns,
			cardW = cardW,
			cardH = 8 + icon + 6 + titleH + 2 + detailH + noteH + 8,
			icon = icon,
			rows = math.ceil(#grid.cards / columns),
			titleH = titleH,
			detailH = detailH,
			noteH = noteH,
		}
	end

	local function controlHeight(window: Window, control: Control, width: number): (number, { string }?)
		local metrics = window.metrics
		local kind = control.kind
		local grid = control.grid
		if grid then
			local shape = gridShape(window, grid, width)
			if shape.rows == 0 then
				return metrics.row, nil
			end
			return GRID_TOP + shape.rows * shape.cardH + (shape.rows - 1) * GRID_GAP + GRID_BOTTOM, nil
		end
		if kind == "label" then
			local measure = window.runtime.measure
			local font = fontFor("regular", metrics.text)
			local lines = measure:wrap(control.text, width - metrics.pad * 2, metrics.text, font)
			local lineHeight = math.ceil(measure:height(metrics.text, font)) + 3
			return #lines * lineHeight + 12, lines
		elseif kind == "button" then
			return metrics.button + 8, nil
		elseif kind == "slider" then
			return metrics.sliderRow, nil
		elseif kind == "separator" then
			return metrics.separator, nil
		end
		return metrics.row, nil
	end

	local function labelSegments(
		runs: { LabelRun },
		lines: { string },
		measure: TextMeasure,
		size: number,
		font: FontRef
	): { { LabelSegment } }
		local owner: { number } = {}
		local texts: { string } = {}
		for runIndex, run in runs do
			for _ = 1, #run.text do
				table.insert(owner, runIndex)
			end
			table.insert(texts, run.text)
		end
		local source = table.concat(texts)
		local sourceLength = #source
		local pos = 1
		local lineRuns: { number } = {}
		local result: { { LabelSegment } } = {}
		for _, line in lines do
			table.clear(lineRuns)
			local length = #line
			local i = 1
			while i <= length do
				if string.byte(line, i) == 32 then

					lineRuns[i] = owner[pos] or owner[pos - 1] or 1
					i += 1
					continue
				end

				while pos <= sourceLength do
					local b = string.byte(source, pos)
					if b ~= 32 and (b < 9 or b > 13) then
						break
					end
					pos += 1
				end
				local matching = true
				while i <= length and string.byte(line, i) ~= 32 do
					if matching and pos <= sourceLength and string.byte(source, pos) == string.byte(line, i) then
						lineRuns[i] = owner[pos]
						pos += 1
					else

						matching = false
						lineRuns[i] = owner[pos - 1] or owner[pos] or 1
					end
					i += 1
				end

				while pos <= sourceLength do
					local b = string.byte(source, pos)
					if b == 32 or (b >= 9 and b <= 13) then
						break
					end
					pos += 1
				end
			end
			local segments: { LabelSegment } = {}
			local start = 1
			for index = 2, length + 1 do
				local color = runs[lineRuns[start]].color
				if index <= length and runs[lineRuns[index]].color == color then
					continue
				end
				table.insert(segments, {
					text = string.sub(line, start, index - 1),
					color = color,
					x = measure:width(string.sub(line, 1, start - 1), size, font),
				})
				start = index
			end
			if #segments == 0 then
				table.insert(segments, { text = "", color = nil, x = 0 })
			end
			table.insert(result, segments)
		end
		return result
	end

	local function panelKey(section: Section): { panel: boolean }
		local key = PANEL_KEYS[section]
		if key == nil then
			key = { panel = true }
			PANEL_KEYS[section] = key
		end
		return key
	end

	function Window._layout(self: Window, page: Page, width: number): PageLayout
		local metrics = self.metrics
		local picking = self.picking
		local _, _, _, pickH = self:_pickerSize()
		local key =
			`{width}|{metrics.row}|{metrics.text}|{metrics.gap}|{fontLabel()}|{self.runtime.fontEpoch}|{pickH}`
		local cached = page.layout
		if cached and not page.layoutDirty and cached.key == key then
			return cached
		end
		page.layoutDirty = false
		local gap = metrics.gap
		local columns = if width >= Config.TWO_COLUMNS_AT then 2 else 1
		local inner = math.max(0, width - gap * 2)
		local columnWidth = if columns == 2 then math.floor((inner - gap) / 2) else inner
		local rowWidth = columnWidth - 2
		type Block = {
			section: Section,
			controls: { Control },
			heights: { number },
			lines: { { string }? },
			tips: { { string }? },
			tipHs: { number },
			panelHs: { number },
			height: number,
			base: number,
		}
		local blocks: { Block } = {}
		local total = 0
		for _, section in page.sections do
			if section.destroyed or not section.visible then
				continue
			end
			local block: Block = {
				section = section,
				controls = {},
				heights = {},
				lines = {},
				tips = {},
				tipHs = {},
				panelHs = {},
				height = 0,
				base = 0,
			}

			local folded = section.collapsed
			local hasRows = false
			for _, control in section.controls do
				if control.visible and not control.destroyed then
					local height, lines = controlHeight(self, control, rowWidth)
					block.base += height
					hasRows = true
					if folded then
						continue
					end

					local tipLines, tipH = nil, 0
					local tip = self.tip
					if tip and rawequal(tip, control) then
						tipLines, tipH = self:_tipLines(control, rowWidth)
					end
					local panelH = if picking and rawequal(picking, control) then pickH else 0
					height += tipH + panelH
					table.insert(block.controls, control)
					table.insert(block.heights, height)
					table.insert(block.tipHs, tipH)
					table.insert(block.panelHs, panelH)
					block.tips[#block.controls] = tipLines
					block.lines[#block.controls] = lines
					block.height += height
				end
			end
			if not hasRows then
				continue
			end

			local chrome = 2 + (if section.name then metrics.header + 3 else 5) + 5
			block.height += if folded then 2 + metrics.header else chrome
			block.base += chrome
			table.insert(blocks, block)
			total += block.base + gap
		end

		local split = #blocks + 1
		if columns == 2 then
			local running = 0
			for index, block in blocks do
				if index > 1 and running >= total / 2 then
					split = index
					break
				end
				running += block.base + gap
			end
		end
		local items: { LayoutItem } = {}
		local order: { LayoutItem } = {}
		local secondOrder: { LayoutItem } = {}
		local columnY = { gap, gap }
		for index, block in blocks do
			local column = if index >= split then 2 else 1
			local panelX = gap + (if column == 2 then columnWidth + gap else 0)
			local panelY = columnY[column]
			local section = block.section
			table.insert(items, {
				kind = "panel",
				section = section,
				control = nil,
				key = panelKey(section),
				x = panelX,
				y = panelY,
				w = columnWidth,
				h = block.height,
			})
			local x = panelX + 1
			local y = panelY + 1
			if section.name then
				table.insert(items, {
					kind = "header",
					section = section,
					control = nil,
					key = section,
					x = x,
					y = y,
					w = rowWidth,
					h = metrics.header,
				})
				y += metrics.header + 3
			else
				y += 5
			end
			for controlIndex, control in block.controls do
				local height = block.heights[controlIndex]
				local lines = block.lines[controlIndex]
				if control.kind == "label" and lines then

					local lineHeight = (height - 12) / math.max(1, #lines)
					local runs = control.runs
					local segments = if runs
						then labelSegments(
							runs,
							lines,
							self.runtime.measure,
							metrics.text,
							fontFor("regular", metrics.text)
						)
						else nil
					for lineIndex, line in lines do
						local first, last = lineIndex == 1, lineIndex == #lines
						local lineH = lineHeight + (if first then 6 else 0) + (if last then 6 else 0)
						local keys = LINE_KEYS[control]
						if keys == nil then
							keys = {}
							LINE_KEYS[control] = keys
						end
						local lineKey = keys[lineIndex]
						if lineKey == nil then
							lineKey = {}
							keys[lineIndex] = lineKey
						end
						table.insert(items, {
							kind = "control",
							section = section,
							control = control,
							key = lineKey,
							x = x,
							y = y,
							w = rowWidth,
							h = lineH,
							lines = { line },
							segments = if segments then segments[lineIndex] else nil,
							first = first,
							last = last,
						})
						y += lineH
					end
					continue
				end
				local grid = control.grid
				if grid and #grid.cards > 0 then

					local shape = gridShape(self, grid, rowWidth)
					local keys = LINE_KEYS[control]
					if keys == nil then
						keys = {}
						LINE_KEYS[control] = keys
					end
					for rowIndex = 1, shape.rows do
						local first, last = rowIndex == 1, rowIndex == shape.rows
						local rowH = shape.cardH
							+ (if first then GRID_TOP else 0)
							+ (if last then GRID_BOTTOM else GRID_GAP)
						local rowKey = keys[rowIndex]
						if rowKey == nil then
							rowKey = {}
							keys[rowIndex] = rowKey
						end
						local from = (rowIndex - 1) * shape.columns + 1
						table.insert(items, {
							kind = "control",
							section = section,
							control = control,
							key = rowKey,
							x = x,
							y = y,
							w = rowWidth,
							h = rowH,
							first = first,
							last = last,
							cells = { from, math.min(#grid.cards, from + shape.columns - 1) },
						})
						y += rowH
					end
					continue
				end
				local item: LayoutItem = {
					kind = "control",
					section = section,
					control = control,
					key = control,
					x = x,
					y = y,
					w = rowWidth,
					h = height,
					lines = nil,
					tip = block.tips[controlIndex],
					tipH = block.tipHs[controlIndex],
					panelH = block.panelHs[controlIndex],
				}
				table.insert(items, item)
				if control.kind ~= "label" and control.kind ~= "separator" and control.kind ~= "grid" then
					table.insert(if column == 2 then secondOrder else order, item)
				end
				y += height
			end
			columnY[column] = panelY + block.height + gap
		end
		for _, item in secondOrder do
			table.insert(order, item)
		end
		local layout: PageLayout = {
			items = items,
			order = order,
			columns = columns,
			columnWidth = columnWidth,
			height = math.max(columnY[1], columnY[2]),
			width = width,
			key = key,
		}
		page.layout = layout
		return layout
	end

	function Window._maxScroll(self: Window, page: Page): number
		local content = self:_content()
		local layout = self:_layout(page, content.w)
		return math.max(0, layout.height - content.h)
	end

	function Window._wholeRows(self: Window): boolean
		return self.settings.scroll == "Row by row" or self.settings.opacity == "See-through"
	end

	function Window._rowTop(self: Window, page: Page, target: number, atLeast: boolean): number
		local layout = page.layout
		local maxScroll = self:_maxScroll(page)
		if layout == nil then
			return math.clamp(target, 0, maxScroll)
		end
		local current = page.scrollTarget
		local below = math.huge
		local above = 0
		local before = 0
		for _, item in layout.items do

			if item.kind == "header" then
				continue
			end
			local y = item.y
			if atLeast then
				if y >= target - 0.5 and y < below then
					below = y
				end
			elseif y > current + 0.5 and y < below then
				below = y
			end
			if y <= target + 0.5 and y > above then
				above = y
			end
			if y < current - 0.5 and y > before then
				before = y
			end
		end
		local chosen
		if atLeast then
			chosen = below
		elseif target > current + 0.5 then
			chosen = math.max(above, below)
		elseif target < current - 0.5 then
			chosen = math.min(above, before)
		else
			chosen = current
		end
		if chosen == math.huge or chosen >= maxScroll - 0.5 then
			return maxScroll
		end
		return math.clamp(chosen, 0, maxScroll)
	end

	function Window._scrollTo(
		self: Window,
		page: Page,
		target: number,
		instant: boolean,
		atLeast: boolean?
	): ()
		page.keptScroll = nil
		local maxScroll = self:_maxScroll(page)
		if self:_wholeRows() then
			target = self:_rowTop(page, target, atLeast == true)
			page.scrollTarget = target
			page.scroll = target
		else
			target = math.clamp(target, 0, maxScroll)
			page.scrollTarget = target
			if instant or self.settings.reduceMotion then
				page.scroll = target
			end
		end
		markDirty(self)
	end

	type Painter = {
		canvas: Canvas,
		theme: Theme,
		metrics: Metrics,
		measure: TextMeasure,
		runtime: Runtime,
		window: Window,
		base: number,
	}

	local function textWidth(p: Painter, text: string, size: number, weight: string): number
		return p.measure:width(text, size, fontFor(weight, size))
	end

	local function textAt(
		p: Painter,
		x: number,
		middle: number,
		text: string,
		size: number,
		weight: string,
		color: Color3,
		opacity: number?
	): number
		local font = fontFor(weight, size)
		local height = p.measure:height(size, font)
		local width = p.measure:width(text, size, font)
		Paint.text(p.canvas, x, middle - height / 2, text, size, font, color, opacity, width, height)
		return width
	end

	local function textTop(
		p: Painter,
		x: number,
		top: number,
		text: string,
		size: number,
		weight: string,
		color: Color3
	): number
		local font = fontFor(weight, size)
		local width = p.measure:width(text, size, font)
		Paint.text(p.canvas, x, top, text, size, font, color, nil, width, p.measure:height(size, font))
		return width
	end

	local function textRight(
		p: Painter,
		right: number,
		middle: number,
		text: string,
		size: number,
		weight: string,
		color: Color3,
		opacity: number?
	): number
		local width = textWidth(p, text, size, weight)
		textAt(p, right - width, middle, text, size, weight, color, opacity)
		return width
	end

	local function fitText(
		p: Painter,
		text: string,
		maxWidth: number,
		size: number,
		weight: string
	): string
		return p.measure:fit(text, maxWidth, size, fontFor(weight, size))
	end

	local function cross(p: Painter, cx: number, cy: number, half: number, color: Color3): ()
		local icon = p.runtime.icons.close
		if icon then
			Paint.icon(p.canvas, cx, cy, if half >= 4 then 15 else 11, icon, color)
			return
		end
		cx, cy = math.floor(cx), math.floor(cy)
		Paint.line(p.canvas, cx - half, cy - half, cx + half, cy + half, color, 1, 2)
		Paint.line(p.canvas, cx - half, cy + half, cx + half, cy - half, color, 1, 2)
	end

	local function chevron(p: Painter, cx: number, cy: number, angle: number, color: Color3): ()
		local icons = p.runtime.icons
		if angle == -90 and icons.chevron_right then
			Paint.icon(p.canvas, cx, cy, 15, icons.chevron_right, color)
			return
		elseif angle == 90 and icons.chevron_left then
			Paint.icon(p.canvas, cx, cy, 15, icons.chevron_left, color)
			return
		elseif icons.expand_more then
			Paint.icon(p.canvas, cx, cy, 15, icons.expand_more, color, nil, angle)
			return
		end
		cx, cy = math.floor(cx), math.floor(cy)
		local turn = math.rad(angle)
		local cos, sin = math.cos(turn), math.sin(turn)
		local function at(x: number, y: number): (number, number)

			local px, py = cx + x * cos - y * sin, cy + x * sin + y * cos
			if angle % 90 == 0 then
				return math.round(px), math.round(py)
			end
			return px, py
		end
		local ax, ay = at(-4, -2)
		local bx, by = at(0, 2)
		local ex, ey = at(4, -2)
		Paint.line(p.canvas, ax, ay, bx, by, color, 1, 2)
		Paint.line(p.canvas, bx, by, ex, ey, color, 1, 2)
	end

	local function arrowSide(p: Painter, cx: number, cy: number, direction: number, color: Color3): ()
		chevron(p, cx, cy, if direction > 0 then -90 else 90, color)
	end

	local function magnifier(p: Painter, cx: number, cy: number, color: Color3): ()
		local icon = p.runtime.icons.search
		if icon then
			Paint.icon(p.canvas, cx, cy, 15, icon, color)
			return
		end
		cx, cy = math.floor(cx), math.floor(cy)
		Paint.border(p.canvas, cx - 5, cy - 5, 8, 8, color, 1, 2)
		Paint.line(p.canvas, cx + 2, cy + 2, cx + 5, cy + 5, color, 1, 2)
	end

	local function caret(p: Painter, x: number, middle: number, size: number): ()
		local runtime = p.runtime
		local phase = (runtime.now % (Config.CARET_BLINK * 2)) / (Config.CARET_BLINK * 2)
		local shown = math.clamp(1.6 - math.abs(phase * 2 - 1) * 2.2, 0, 1)
		Paint.rect(p.canvas, x, middle - size / 2, 1, size, p.theme.text, shown)
		runtime:wake(runtime.now)
	end

	local function typedText(
		p: Painter,
		x: number,
		middle: number,
		editing: Editing,
		size: number,
		weight: string,
		color: Color3,
		maxW: number
	): number
		local text = editing.text
		local cursor = math.clamp(editing.cursor, 1, #text + 1)

		local reach = Config.SHOWN_BYTES
		local low, high = math.max(1, cursor - reach), cursor
		while low < high do
			local mid = (low + high) // 2
			if textWidth(p, string.sub(text, mid, cursor - 1), size, weight) > maxW then
				low = mid + 1
			else
				high = mid
			end
		end
		local first = low
		while first > 1 and first < cursor and continues(text, first) do
			first += 1
		end
		local shown = string.sub(text, first, first + reach - 1)
		if textWidth(p, shown, size, weight) > maxW then

			local keep, over = 0, #shown
			while keep < over do
				local mid = (keep + over + 1) // 2
				if textWidth(p, string.sub(shown, 1, mid), size, weight) <= maxW then
					keep = mid
				else
					over = mid - 1
				end
			end
			while keep > 0 and continues(shown, keep + 1) do
				keep -= 1
			end
			shown = string.sub(shown, 1, keep)
		end
		local last = first + #shown
		editing.view = { x = x, first = first, size = size, weight = weight }
		local function at(position: number): number
			local stop = math.clamp(position, first, last)
			return x + textWidth(p, string.sub(text, first, stop - 1), size, weight)
		end
		local selection = editing.selection
		local from, to = cursor, cursor
		if selection >= 1 and selection ~= cursor then
			from, to = math.min(selection, cursor), math.max(selection, cursor)
		end
		local left, right = at(from), at(to)
		Paint.rect(
			p.canvas,
			left,
			middle - size / 2 - 1,
			right - left,
			size + 2,
			p.theme.accent,
			if to > from then 0.35 else 0
		)
		local width = textAt(p, x, middle, shown, size, weight, color)
		caret(p, at(cursor), middle, size)
		return width
	end

	local function untypedText(
		p: Painter,
		x: number,
		middle: number,
		text: string,
		size: number,
		weight: string,
		color: Color3
	): number
		Paint.rect(p.canvas, x, middle - size / 2 - 1, 0, size + 2, p.theme.accent, 0)
		local width = textAt(p, x, middle, text, size, weight, color)
		Paint.rect(p.canvas, x, middle - size / 2, 1, size, p.theme.text, 0)
		return width
	end

	function Window._isHovered(self: Window, kind: string, control: Control?, index: number?): boolean
		local hover = self.runtime.hoverRegion
		if hover == nil or self.runtime.press ~= nil or not rawequal(hover.window, self) then
			return false
		end
		if hover.kind ~= kind then
			return false
		end
		if control then
			return hover.control ~= nil and rawequal(hover.control, control)
		end
		return index == nil or hover.index == index
	end

	function Window._anim(
		self: Window,
		owner: any,
		field: string,
		target: number,
		duration: number,
		move: boolean?
	): (number, boolean)
		return self.runtime:anim(
			owner,
			field,
			target,
			if self.settings.reduceMotion then 0 else duration,
			move
		)
	end

	function Window._key(self: Window, name: string): { name: string }
		local key = self.keys[name]
		if key == nil then
			key = { name = name }
			self.keys[name] = key
		end
		return key
	end

	function Window._group(self: Window, p: Painter, name: string): ()
		Paint.group(p.canvas, self:_key(name))
	end

	function Window._scope(self: Window, p: Painter, name: string): ()
		p.canvas.scope = self:_key(name)
	end

	function Window._crossText(
		self: Window,
		p: Painter,
		owner: any,
		anchor: number,
		rel: number,
		middle: number,
		text: string,
		size: number,
		weight: string,
		color: Color3
	): boolean
		local canvas = p.canvas
		local state = self.crossTexts[owner]
		if state == nil then
			state = { texts = { text, "" }, rels = { rel, rel }, active = 1 }
			self.crossTexts[owner] = state
		end
		local changed = false
		if state.texts[state.active] ~= text then
			state.active = 3 - state.active
			state.texts[state.active] = text
			changed = true
		end
		state.rels[state.active] = rel
		local groupTween = canvas.tween
		if changed and not self.settings.reduceMotion then
			canvas.tween = math.max(groupTween, Anim.HOVER)
		end
		for slot = 1, 2 do
			textAt(
				p,
				anchor + state.rels[slot],
				middle,
				state.texts[slot],
				size,
				weight,
				color,
				if slot == state.active then 1 else 0
			)
		end
		canvas.tween = groupTween
		return changed
	end

	local function litText(
		p: Painter,
		x: number,
		middle: number,
		text: string,
		needle: string,
		size: number,
		weight: string,
		lit: Color3,
		dim: Color3
	): number
		local first, last = nil, nil
		if needle ~= "" then
			first, last = string.find(string.lower(text), string.lower(needle), 1, true)
		end
		if first == nil or last == nil then
			local width = textAt(p, x, middle, text, size, weight, lit)
			textAt(p, x, middle, "", size, weight, dim)
			textAt(p, x, middle, "", size, weight, dim)
			return width
		end
		local before = textAt(p, x, middle, string.sub(text, 1, first - 1), size, weight, dim)
		local match = textAt(p, x + before, middle, string.sub(text, first, last), size, weight, lit)
		local after =
			textAt(p, x + before + match, middle, string.sub(text, last + 1), size, weight, dim)
		return before + match + after
	end

	function Window._sliderRoom(
		self: Window,
		p: Painter,
		control: Control,
		number: string,
		highNumber: string?
	): number
		local slider = control.slider
		if slider == nil then
			return 0
		end
		local metrics = p.metrics
		local key = `{slider.min}|{slider.max}|{slider.step}|{metrics.mono}`
		local room = self.sliderRooms[control]
		if room == nil or room.key ~= key then
			local samples = {
				slider.min,
				slider.max,
				snapSlider(slider, slider.min + slider.step),
				snapSlider(slider, slider.max - slider.step),
				snapSlider(slider, (slider.min + slider.max) / 2),
			}
			local width = 0
			for _, sample in samples do
				local _, shown = sliderPieces(slider, sample)
				width = math.max(width, textWidth(p, shown, metrics.mono, "mono"))
			end
			room = { key = key, width = width }
			self.sliderRooms[control] = room
		end
		room.width = math.max(
			room.width,
			textWidth(p, number, metrics.mono, "mono"),
			if highNumber then textWidth(p, highNumber, metrics.mono, "mono") else 0
		)
		return room.width
	end

	function Window._glideHandle(
		self: Window,
		p: Painter,
		control: Control,
		key: any,
		field: string,
		target: number,
		following: boolean
	): number
		local runtime = self.runtime
		local states = runtime.anims[control]
		local last = states and states[field]
		local distance = if last then math.abs(target - last.target) else 0
		local now = runtime.now
		local glideEnds = self.sliderGlides[key] or 0
		local glide = math.clamp(distance * 0.45, 0.1, 0.3)
		if following then

			if glideEnds > now then
				glide = glideEnds - now
			elseif self.sliderFollowing[key] or distance <= 0.002 then
				glide = 0
			end
		end
		self.sliderFollowing[key] = following
		local ratio, gliding = self:_anim(control, field, target, glide, true)
		if gliding then
			p.canvas.easing = "linear"
			if not following or glideEnds <= now then
				self.sliderGlides[key] = now + glide
			end
		end
		return ratio
	end

	function Window._drawSliderValue(
		self: Window,
		p: Painter,
		control: Control,
		index: number,
		numberRight: number,
		middle: number,
		prefix: string,
		number: string,
		suffix: string,
		color: Color3,
		typedRoom: number
	): number
		local runtime = self.runtime
		local theme, metrics, canvas = p.theme, p.metrics, p.canvas
		local size = metrics.mono
		local editing = runtime.editing
		local typing = editing ~= nil
			and editing.mode == "number"
			and rawequal(editing.control, control)
			and (editing.index or 0) == index
		local focus = self:_anim(control, `typing{index}`, if typing then 1 else 0, Anim.HOVER)
		local hover = runtime.hoverRegion
		local onValue = control.enabled
			and hover ~= nil
			and hover.index == index
			and self:_isHovered("sliderValue", control)
		local glow = self:_anim(control, `valueGlow{index}`, if onValue then 1 else 0, Anim.HOVER)
		local shownW = if typing and editing
			then math.min(textWidth(p, editing.text, size, "mono"), typedRoom)
			else textWidth(p, number, size, "mono")
		local numberLeft = numberRight - shownW
		local fieldH = metrics.field - 2
		local fieldY = math.round(middle - fieldH / 2)
		local fieldW = math.max(shownW, size) + 5
		local fieldX = numberRight + 2 - fieldW
		Paint.rect(canvas, fieldX, fieldY, fieldW, fieldH, theme.field, focus * 0.8)

		Paint.rect(
			canvas,
			fieldX,
			fieldY + fieldH - 1,
			fieldW,
			1,
			theme.outline:Lerp(theme.accent, focus),
			math.max(focus, glow * 0.7)
		)
		local around = if typing then theme.subtext else color
		local prefixW = textRight(p, numberLeft, middle, prefix, size, "mono", around)
		if typing and editing then
			typedText(p, numberLeft, middle, editing, size, "mono", theme.text, typedRoom)
		else
			untypedText(p, numberLeft, middle, number, size, "mono", color)
		end
		textAt(p, numberRight, middle, suffix, size, "mono", around)
		return numberLeft - prefixW
	end

	function Window._drawSlider(
		self: Window,
		p: Painter,
		control: Control,
		x: number,
		y: number,
		w: number,
		h: number,
		nameMiddle: number,
		right: number,
		hovered: boolean,
		hoverFade: number,
		regionTop: number,
		regionHeight: number
	): number
		local slider = control.slider
		if slider == nil then
			return right
		end
		local runtime = self.runtime
		local theme, metrics, canvas = p.theme, p.metrics, p.canvas
		local enabled = control.enabled
		local high = slider.high
		local drag = runtime.drag
		local dragging = drag ~= nil and drag.kind == "slider" and rawequal(drag.control, control)
		local mono = metrics.mono
		local color = if not enabled
			then theme.disabled
			else theme.subtext:Lerp(theme.text, math.max(hoverFade, if dragging then 1 else 0))
		local trackX = x + metrics.pad
		local trackW = w - metrics.pad * 2
		local prefix, number, suffix = sliderPieces(slider, slider.value)
		local highNumber: string? = nil
		if high then
			local _, shown = sliderPieces(slider, high)
			highNumber = shown
		end
		local room = self:_sliderRoom(p, control, number, highNumber)
		local typedRoom = math.max(room, trackW * 0.4)
		local prefixW = textWidth(p, prefix, mono, "mono")
		local numberRight = right - textWidth(p, suffix, mono, "mono")

		local firstRight = numberRight
		local highLeft = right
		if highNumber then
			local left = self:_drawSliderValue(
				p,
				control,
				2,
				numberRight,
				nameMiddle,
				prefix,
				highNumber,
				suffix,
				color,
				typedRoom
			)
			highLeft = math.min(left, numberRight - room - prefixW)
			local joinW = textWidth(p, Config.RANGE_JOIN, mono, "mono")
			firstRight = highLeft - joinW
			textAt(p, firstRight, nameMiddle, Config.RANGE_JOIN, mono, "mono", color)
		end
		local firstLeft = self:_drawSliderValue(
			p,
			control,
			if high then 1 else 0,
			firstRight,
			nameMiddle,
			prefix,
			number,
			if high then "" else suffix,
			color,
			typedRoom
		)
		local valueLeft = math.min(firstLeft, firstRight - room - prefixW)

		local trackMiddle = y + h - math.floor(h * 0.27)
		local trackH = if metrics.touch then 3 else 2
		local span = slider.max - slider.min
		local pointer = if enabled and dragging and drag ~= nil and drag.moved
			then math.clamp((drag.point.X - trackX) / math.max(1, trackW), 0, 1)
			else nil
		local held = if pointer and drag then drag.index else -1

		local grow =
			self:_anim(control, "knob", if hovered or dragging then 1 else 0, Anim.HOVER, true)
		local groupEasing = canvas.easing
		local first = (slider.value - slider.min) / span
		local second = if high then (high - slider.min) / span else first
		local firstFollows = held == (if high then 1 else 0)
		local secondFollows = high ~= nil and held == 2

		if firstFollows and pointer then
			first = if high then math.min(pointer, second) else pointer
		elseif secondFollows and pointer then
			second = math.max(pointer, first)
		end
		first = self:_glideHandle(p, control, control, "ratio", first, firstFollows)
		if high then
			second = self:_glideHandle(p, control, slider, "ratioHigh", second, secondFollows)
		end
		local accent = if enabled then theme.accent else theme.disabled
		local trackY = math.round(trackMiddle - trackH / 2)
		Paint.rect(canvas, trackX, trackY, trackW, trackH, theme.track)
		if high then
			Paint.rect(
				canvas,
				trackX + trackW * first,
				trackY,
				trackW * (second - first),
				trackH,
				accent,
				nil,
				"sliderFill"
			)
		else
			Paint.rect(canvas, trackX, trackY, trackW * first, trackH, accent, nil, "sliderFill")
		end

		local knob = (if metrics.touch then 14 else 8) + grow * 2
		local knobY = trackMiddle - knob / 2
		local ring = theme.surface:Lerp(theme.hover, hoverFade)
		local handle = if enabled then theme.text else theme.disabled
		local function drawHandle(ratio: number): ()
			local knobX = trackX + trackW * ratio - knob / 2
			Paint.rect(canvas, knobX - 2, knobY - 2, knob + 4, knob + 4, ring)
			Paint.rect(canvas, knobX, knobY, knob, knob, handle)
		end
		drawHandle(first)
		if high then
			drawHandle(second)
		end
		canvas.easing = groupEasing
		if regionHeight > 0 and enabled then
			local reach = if metrics.touch then 12 else 6

			local barTop = math.max(
				regionTop,
				nameMiddle + (if metrics.touch then 8 else math.ceil((metrics.field - 2) / 2))
			)
			local barBottom = math.min(y + h, regionTop + regionHeight)
			if barBottom > barTop then
				runtime:addRegion(
					"slider",
					trackX - reach,
					barTop,
					trackW + reach * 2,
					barBottom - barTop,
					self,
					control,
					0
				)
			end
			self.sliderBars[control] = { x = trackX, w = trackW }
		end

		local valueBottom = nameMiddle + math.ceil((metrics.field - 2) / 2)
		local valueH = math.max(0, math.min(valueBottom, regionTop + regionHeight) - regionTop)
		local firstEnd = if high then firstRight + 3 else right + 4
		runtime:addRegion(
			"sliderValue",
			valueLeft - 4,
			regionTop,
			firstEnd - (valueLeft - 4),
			valueH,
			self,
			control,
			if high then 1 else 0
		)
		if high then
			runtime:addRegion(
				"sliderValue",
				highLeft - 3,
				regionTop,
				right + 4 - (highLeft - 3),
				valueH,
				self,
				control,
				2
			)
		end
		return valueLeft
	end

	local function cardOwner(grid: GridState, key: any): { card: boolean }
		local owner = grid.owners[key]
		if owner == nil then
			owner = { card = true }
			grid.owners[key] = owner
		end
		return owner
	end

	function Window._drawGrid(
		self: Window,
		p: Painter,
		item: LayoutItem,
		control: Control,
		x: number,
		y: number,
		w: number,
		enabled: boolean,
		clickable: boolean,
		inLane: boolean,
		clipTop: number,
		clipBottom: number
	): ()
		local grid = control.grid

		clickable = clickable and control.callback ~= nil
		if grid == nil then
			return
		end
		local runtime = self.runtime
		local theme, metrics, canvas = p.theme, p.metrics, p.canvas
		local pad = metrics.pad
		local cells = item.cells
		if cells == nil then

			textAt(
				p,
				x + pad,
				y + item.h / 2,
				fitText(p, grid.emptyText, w - pad * 2, metrics.text, "regular"),
				metrics.text,
				"regular",
				theme.disabled
			)
			return
		end
		local shape = gridShape(self, grid, w)
		local still = self.settings.reduceMotion
		local hover = runtime.hoverRegion
		local hoveredIndex = if hover ~= nil
				and runtime.press == nil
				and hover.kind == "card"
				and hover.control ~= nil
				and rawequal(hover.control, control)
			then hover.index
			else 0
		local cardY = y + (if item.first then GRID_TOP else 0)
		local cardW, cardH, icon = shape.cardW, shape.cardH, shape.icon
		for slot = 1, shape.columns do
			local index = cells[1] + slot - 1
			local card = if index <= cells[2] then grid.cards[index] else nil
			local cardX = x + pad + (slot - 1) * (cardW + GRID_GAP)
			local shown = if card then 1 else 0
			local owner = if card then cardOwner(grid, card.key) else nil
			local lit = card ~= nil and enabled and clickable and index == hoveredIndex
			local hoverFade = 0
			local press, pressTween = 0, -1
			if owner then
				hoverFade = self:_anim(owner, "hover", if lit then 1 else 0, Anim.HOVER)
				press, pressTween = runtime:flash(owner, "press", if still then 0 else Anim.PRESS)
			end

			local lift = if enabled then hoverFade * 0.05 else 0
			Paint.surface(
				canvas,
				cardX,
				cardY,
				cardW,
				cardH,
				theme.barTop:Lerp(theme.text, lift),
				theme.popup:Lerp(theme.text, lift * 0.7),
				shown
			)
			local groupTween = canvas.tween
			if pressTween >= 0 then
				canvas.tween = pressTween
			end
			Paint.rect(canvas, cardX, cardY, cardW, cardH, theme.press, press * shown)
			canvas.tween = groupTween
			Paint.border(
				canvas,
				cardX,
				cardY,
				cardW,
				cardH,
				theme.fieldBorder:Lerp(theme.outline, hoverFade),
				shown
			)
			if pressTween >= 0 then
				canvas.tween = pressTween
			end
			Paint.border(canvas, cardX, cardY, cardW, cardH, theme.accent, press * 0.7 * shown)
			canvas.tween = groupTween

			local iconX = cardX + math.floor((cardW - icon) / 2)
			local iconY = cardY + 8
			local image: any = if card then card.image else nil
			local layers: { GridLayer } = {}
			if type(image) == "table" then
				layers = image
			elseif type(image) == "string" then
				layers = { { image = image, pixel = false } }
			end
			local faded = if card and (card.dim or not enabled) then 0.45 else 1
			for layerIndex = 1, 2 do
				local layer = layers[layerIndex]
				if layer then
					local size = math.round(icon * (layer.scale or 1))
					local offset = layer.rectOffset
					local rectSize = layer.rectSize
					Paint.sprite(
						canvas,
						iconX + math.floor((icon - size) / 2),
						iconY + math.floor((icon - size) / 2),
						size,
						size,
						layer.image,
						layer.color or Color3.new(1, 1, 1),
						shown * faded,
						if offset then offset.X else 0,
						if offset then offset.Y else 0,
						if rectSize then rectSize.X else 0,
						if rectSize then rectSize.Y else 0,
						layer.pixel ~= false
					)
				else
					Paint.sprite(canvas, iconX, iconY, icon, icon, "", theme.text, 0, 0, 0, 0, 0, false)
				end
			end

			local bare = if card and #layers == 0 then shown else 0
			Paint.border(canvas, iconX + 2, iconY + 2, icon - 4, icon - 4, theme.fieldBorder, bare)
			local letter = if card then string.upper(string.sub(card.title, 1, 1)) else ""
			local letterW = textWidth(p, letter, metrics.text, "medium")
			textAt(
				p,
				iconX + math.floor((icon - letterW) / 2),
				iconY + icon / 2,
				letter,
				metrics.text,
				"medium",
				theme.subtext,
				bare
			)

			local textY = iconY + icon + 6
			local room = cardW - 10
			local titleColor = if card and (card.dim or not enabled) then theme.disabled else theme.text
			local title = if card then fitText(p, card.title, room, metrics.small, "medium") else ""
			local titleW = textWidth(p, title, metrics.small, "medium")
			textAt(
				p,
				cardX + math.floor((cardW - titleW) / 2),
				textY + shape.titleH / 2,
				title,
				metrics.small,
				"medium",
				titleColor,
				shown
			)
			local detail = if card and card.detail
				then fitText(p, card.detail, room, metrics.mono, "mono")
				else ""
			local detailW = textWidth(p, detail, metrics.mono, "mono")
			local detailMiddle = textY + shape.titleH + 2 + shape.detailH / 2
			local detailColor = if card and (card.dim or not enabled) then theme.disabled else theme.subtext
			if owner then

				self:_crossText(
					p,
					owner,
					cardX,
					math.floor((cardW - detailW) / 2),
					detailMiddle,
					detail,
					metrics.mono,
					"mono",
					detailColor
				)
			else
				textAt(p, cardX, detailMiddle, "", metrics.mono, "mono", detailColor, 0)
				textAt(p, cardX, detailMiddle, "", metrics.mono, "mono", detailColor, 0)
			end
			do
				local note = if card and card.note and shape.noteH > 0
					then fitText(p, card.note, room, metrics.small, "regular")
					else ""
				local noteW = textWidth(p, note, metrics.small, "regular")
				textAt(
					p,
					cardX + math.floor((cardW - noteW) / 2),
					detailMiddle + shape.detailH / 2 + 1 + shape.noteH / 2,
					note,
					metrics.small,
					"regular",
					theme.disabled,
					if shape.noteH > 0 then shown else 0
				)
			end
			if card and clickable then

				local top = if inLane then cardY else math.max(cardY, clipTop)
				local bottom = if inLane then cardY + cardH else math.min(cardY + cardH, clipBottom)
				if bottom > top then
					runtime:addRegion("card", cardX, top, cardW, bottom - top, self, control, index)
				end
			end
		end
	end

	function Window._drawControl(
		self: Window,
		p: Painter,
		item: LayoutItem,
		x: number,
		y: number,
		w: number,
		h: number,
		clipTop: number,
		clipBottom: number
	): ()
		local control = item.control
		if control == nil then
			return
		end
		local runtime = self.runtime
		local theme, metrics, canvas = p.theme, p.metrics, p.canvas
		local pad = metrics.pad
		local still = self.settings.reduceMotion

		local fullH = h
		local panelH = item.panelH or 0
		h -= (item.tipH or 0) + panelH
		local middle = y + h / 2
		local enabled = control.enabled
		local textColor = if not enabled then theme.disabled else (control.color or theme.text)

		local tinted = control.tintKind ~= nil and control.tintUntil > runtime.now
		if tinted then
			runtime:wake(control.tintUntil)
		elseif control.tintKind ~= nil and control.tintUntil <= runtime.now then
			control.tintKind = nil
		end
		local tintColor: Color3? = if tinted
			then (if control.tintKind == "error" then theme.bad else theme.good)
			else nil
		self:_anim(control, "tint", if tinted then 1 else 0, Anim.PRESS)

		local tintLine: Color3? = if tintColor then tintColor:Lerp(theme.surface, 0.45) else nil
		if tintColor then
			textColor = tintColor
		end

		local inLane = runtime.laneWindow ~= nil
		local regionTop = if inLane then y else math.max(y, clipTop)
		local regionBottom = y + (if panelH > 0 then h else fullH)
		if not inLane then
			regionBottom = math.min(regionBottom, clipBottom)
		end
		local regionHeight = regionBottom - regionTop
		local kind = control.kind

		local hover = runtime.hoverRegion
		local hoverKind = hover and hover.kind
		local hovered = enabled
			and kind ~= "label"
			and kind ~= "separator"
			and hover ~= nil
			and runtime.press == nil
			and rawequal(hover.control, control)
			and hoverKind ~= "colorArea"
			and hoverKind ~= "colorHue"
			and hoverKind ~= "colorField"
			and hoverKind ~= "colorPanel"
		local hoverFade = self:_anim(control, "hover", if hovered then 1 else 0, Anim.HOVER)

		local press, pressTween = runtime:flash(control, "press", if still then 0 else Anim.PRESS)
		local function pressShade(fx: number, fy: number, fw: number, fh: number): ()
			local groupTween = canvas.tween
			if pressTween >= 0 then
				canvas.tween = pressTween
			end
			Paint.rect(canvas, fx, fy, fw, fh, theme.press, press)
			canvas.tween = groupTween
		end

		local function keyChip(chipRight: number, chipMiddle: number, chipH: number): number
			local waiting = runtime.captureLink
				and runtime.capturing ~= nil
				and rawequal(runtime.capturing, control)
			local key = control.linkKey
			local note = control.keyNote
			local refused = note ~= nil and note > runtime.now
			if refused and note then
				runtime:wake(note)
			end
			if key == nil and not waiting and not refused and control.keyCallback == nil then
				return chipRight
			end
			local conflict = if waiting then runtime.captureConflict else nil
			local text = if refused
				then "Opens the menu"
				elseif conflict then keyLabel(conflict.key)
				elseif key and not waiting then keyLabel(key)
				elseif waiting then "Press a key"
				else "None"
			local plain = (waiting and conflict == nil) or refused or (key == nil and not waiting)
			local weight = if plain then "regular" else "mono"
			local size = if plain then metrics.small else metrics.mono - 1
			local chipW = math.max(chipH + 2, textWidth(p, text, size, weight) + 12)
			local chipX = chipRight - chipW
			local chipY = math.round(chipMiddle - chipH / 2)
			local glow = self:_anim(
				control,
				"chipGlow",
				if self:_isHovered("keyChip", control) then 1 else 0,
				Anim.HOVER
			)
			local border = theme.fieldBorder:Lerp(theme.outline, glow)
			local breathing = waiting and not still
			if waiting then
				border = if breathing then theme.fieldBorder else theme.accent
			end
			Paint.rect(canvas, chipX, chipY, chipW, chipH, theme.field)
			local chipFlash, chipTween = runtime:flash(control, "chip", if still then 0 else Anim.PRESS)
			local groupTween = canvas.tween
			if chipTween >= 0 then
				canvas.tween = chipTween
			end
			Paint.rect(canvas, chipX, chipY, chipW, chipH, theme.accent, chipFlash * 0.25)
			canvas.tween = groupTween
			if breathing then
				canvas.loop = 1.3
				canvas.loopColor = theme.accent
			end
			Paint.border(canvas, chipX, chipY, chipW, chipH, border)
			canvas.loop = 0
			canvas.loopColor = nil
			local textW = textWidth(p, text, size, weight)
			textAt(
				p,
				chipX + math.floor((chipW - textW) / 2),
				chipMiddle,
				text,
				size,
				weight,
				if conflict then theme.warn elseif waiting then theme.accent else theme.subtext
			)
			if regionHeight > 0 then
				runtime:addRegion("keyChip", chipX, chipY, chipW, chipH, self, control, 0)
			end
			return chipX
		end

		if kind == "grid" then
			self:_drawGrid(p, item, control, x, y, w, enabled, regionHeight > 0, inLane, clipTop, clipBottom)
			return
		end

		if kind ~= "button" and kind ~= "label" and kind ~= "separator" then

			local fillH = h + (item.tipH or 0)
			Paint.rect(canvas, x, y, w, fillH, theme.hover, hoverFade)
			pressShade(x, y, w, fillH)
		end
		if regionHeight > 0 and kind ~= "label" and kind ~= "separator" and kind ~= "grid" then
			runtime:addRegion("row", x, regionTop, w, regionHeight, self, control, 0)
		end

		if kind == "label" then
			local lines: { string } = item.lines or { control.text }
			local top = y + (if item.first then 6 else 0) + 1
			local segments = item.segments
			if segments then

				local plain = control.color or theme.subtext
				for _, segment in segments do
					textTop(
						p,
						x + pad + segment.x,
						top,
						segment.text,
						metrics.text,
						"regular",
						tintColor or segment.color or plain
					)
				end
				return
			end
			textTop(
				p,
				x + pad,
				top,
				lines[1] or "",
				metrics.text,
				"regular",
				tintColor or control.color or theme.subtext
			)
			return
		end

		if kind == "separator" then

			local lineX = x + pad
			local name = control.text
			if name ~= "" then
				local fitted = fitText(p, name, w - pad * 2 - 24, metrics.small, "regular")
				lineX += textAt(
					p,
					x + pad,
					middle,
					fitted,
					metrics.small,
					"regular",
					tintColor or control.color or theme.disabled
				) + 8
			else
				textAt(p, x + pad, middle, "", metrics.small, "regular", theme.disabled)
			end
			Paint.rect(canvas, lineX, math.round(middle), x + w - pad - lineX, 1, theme.rowLine)
			return
		end

		if kind == "button" then
			local button = control.button
			local boxX, boxY = x + pad, y + 4
			local boxW, boxH = w - pad * 2, metrics.button

			local lift = if enabled then hoverFade * 0.05 else 0
			Paint.surface(
				canvas,
				boxX,
				boxY,
				boxW,
				boxH,
				theme.barTop:Lerp(theme.text, lift),
				theme.popup:Lerp(theme.text, lift * 0.7)
			)
			pressShade(boxX, boxY, boxW, boxH)
			local text = control.text
			local color = textColor
			local armedAt = button and button.armedAt
			local armed = button ~= nil and armedAt ~= nil and button.confirm ~= nil
			local border = tintLine
				or (if armed
					then theme.warn:Lerp(theme.fieldBorder, 0.45)
					else theme.fieldBorder:Lerp(theme.outline, hoverFade))
			Paint.border(canvas, boxX, boxY, boxW, boxH, border)
			do
				local groupTween = canvas.tween
				if pressTween >= 0 then
					canvas.tween = pressTween
				end
				Paint.border(canvas, boxX, boxY, boxW, boxH, theme.accent, press * 0.7)
				canvas.tween = groupTween
			end
			local barY = boxY + boxH - 2
			if button and armedAt and button.confirm then
				text = button.confirm
				if self.touchLayout then
					text = string.gsub(text, "^Press ", "Tap ")
				end
				color = theme.warn

				local left = math.clamp(1 - (runtime.now - armedAt) / Config.CONFIRM_TIME, 0, 1)
				if not still then
					canvas.runOut = armedAt + Config.CONFIRM_TIME
				end
				Paint.rect(canvas, boxX + 1, barY, (boxW - 2) * (if still then 1 else left), 1, theme.warn)
				canvas.runOut = 0
			else
				Paint.rect(canvas, boxX + 1, barY, 0, 1, theme.warn)
			end

			if button and button.running then
				local segment = math.min(48, math.floor(boxW / 4))
				if not still then
					canvas.loop = 1
					canvas.loopMove = boxW - 2 - segment
				end
				Paint.rect(
					canvas,
					if still then boxX + (boxW - segment) / 2 else boxX + 1,
					barY,
					segment,
					2,
					theme.accent
				)
				canvas.loop = 0
				canvas.loopMove = 0
			else
				Paint.rect(canvas, boxX + 1, barY, 0, 2, theme.accent)
			end

			local flashing = button ~= nil
				and button.flashText ~= nil
				and button.flashUntil > runtime.now
			if button and flashing then
				text = button.flashText or text
				color = theme.good
				runtime:wake(button.flashUntil)
			end

			local chipLeft = keyChip(boxX + boxW - 5, boxY + boxH / 2, boxH - 8)
			local chipRoom = if chipLeft < boxX + boxW - 5 then boxX + boxW - chipLeft else 0
			local check = runtime.icons.check
			local iconRoom = if flashing and check then 19 else 0
			text = fitText(p, text, w - pad * 4 - chipRoom * 2 - iconRoom, metrics.text, "medium")
			local width = textWidth(p, text, metrics.text, "medium")
			local center = x + w / 2
			local start = -(width + iconRoom) / 2
			local middleY = boxY + boxH / 2
			local changed = self:_crossText(
				p,
				control,
				center,
				start + iconRoom,
				middleY,
				text,
				metrics.text,
				"medium",
				color
			)
			local groupTween = canvas.tween
			if changed and not still then
				canvas.tween = math.max(groupTween, Anim.HOVER)
			end
			if check then
				Paint.icon(
					canvas,
					center + start + 7,
					middleY,
					15,
					check,
					theme.good,
					if flashing then 1 else 0
				)
			end
			canvas.tween = groupTween
			return
		end

		local right = x + w - pad
		local valueLeft = right
		local nameMiddle = middle

		if kind == "toggle" then
			local toggle = control.toggle
			local fill =
				self:_anim(control, "switch", if toggle and toggle.on then 1 else 0, Anim.SWITCH, true)
			local sw, sh = metrics.switchW, metrics.switchH
			local sx, sy = right - sw, math.round(middle - sh / 2)
			valueLeft = sx
			local accent = if enabled then theme.accent else theme.disabled

			Paint.rect(canvas, sx, sy, sw, sh, theme.track)
			Paint.rect(canvas, sx, sy, sw, sh, accent, fill)
			local edge = tintLine or theme.fieldBorder:Lerp(theme.outline, hoverFade)
			Paint.border(canvas, sx, sy, sw, sh, edge:Lerp(accent, fill))
			local knob = metrics.knob
			local gap = math.floor((sh - knob) / 2)
			local offX = sx + gap
			local onX = sx + sw - gap - knob
			Paint.rect(
				canvas,
				offX + (onX - offX) * fill,
				sy + gap,
				knob,
				knob,
				(if enabled then theme.off else theme.disabled):Lerp(theme.onAccent, fill)
			)

			local chipLeft = keyChip(sx - 8, middle, metrics.field - 4)
			if chipLeft < sx - 8 then
				valueLeft = chipLeft
			end
		elseif kind == "slider" then

			nameMiddle = y + math.floor(h * 0.34)
			valueLeft = self:_drawSlider(
				p,
				control,
				x,
				y,
				w,
				h,
				nameMiddle,
				right,
				hovered,
				hoverFade,
				regionTop,
				regionHeight
			)
		elseif kind == "dropdown" then
			local dropdown = control.dropdown
			local fieldW = math.clamp(math.floor(w * 0.5), 96, if metrics.touch then 240 else 200)
			local fieldH = metrics.field
			local fieldX = right - fieldW
			local fieldY = math.round(middle - fieldH / 2)
			valueLeft = fieldX
			local popup = self.popup
			local isOpen = popup ~= nil
				and popup.control ~= nil
				and rawequal(popup.control, control)
				and not popup.closing

			local open = self:_anim(control, "open", if isOpen then 1 else 0, Anim.OPEN, true)
			Paint.rect(canvas, fieldX, fieldY, fieldW, fieldH, theme.field)
			local border = tintLine
				or theme.fieldBorder:Lerp(theme.outline, hoverFade * 0.8):Lerp(theme.popupLine, open)
			Paint.border(canvas, fieldX, fieldY, fieldW, fieldH, border)
			local choice = dropdown and dropdown.choices[dropdown.index]
			local summary = ""
			if dropdown and dropdown.multi then
				dropdown.room = fieldW - 28
				summary = control:_summary()
			end

			if isOpen and popup and fieldY + fieldH > clipTop and fieldY < clipBottom then
				self:_followField(popup, fieldY, fieldH, fieldW, right)
			end
			local picked = choice ~= nil or summary ~= ""

			local shownText = if choice
				then choice.text
				elseif picked then summary
				else (if dropdown and dropdown.placeholder then dropdown.placeholder else "None")
			local text = fitText(p, shownText, fieldW - 28, metrics.text, "regular")
			self:_crossText(
				p,
				control,
				fieldX + 8,
				0,
				middle,
				text,
				metrics.text,
				"regular",
				if picked or not enabled or tintColor then textColor else theme.placeholder
			)
			local arrowColor = if enabled then theme.subtext:Lerp(theme.text, open) else theme.disabled
			chevron(p, fieldX + fieldW - 11, middle, 180 * open, arrowColor)
		elseif kind == "keybind" then
			local keybind = control.keybind
			local capturing = runtime.capturing ~= nil and rawequal(runtime.capturing, control)

			local conflict = if capturing then runtime.captureConflict else nil
			local text = if conflict
				then keyLabel(conflict.key)
				elseif capturing then "Press a key"
				else control:getText()
			local plain = capturing and conflict == nil
			local weight = if plain then "regular" else "mono"
			local size = if plain then metrics.small else metrics.mono - 1
			local chipH = metrics.field - 2
			local chipW = math.max(36, textWidth(p, text, size, weight) + 16)

			local shownW, resizing = self:_anim(control, "chipW", chipW, Anim.HOVER, true)
			local chipX = right - shownW
			local chipY = math.round(middle - chipH / 2)
			valueLeft = chipX
			local border = tintLine or theme.fieldBorder:Lerp(theme.outline, hoverFade)
			if capturing then

				if still then
					border = theme.accent
				else
					border = theme.fieldBorder
					canvas.loop = 1.3
					canvas.loopColor = theme.accent
				end
			end
			local loop, loopColor = canvas.loop, canvas.loopColor
			canvas.loop = 0
			canvas.loopColor = nil
			Paint.rect(canvas, chipX, chipY, shownW, chipH, theme.field)

			local chipFlash, chipTween = runtime:flash(control, "chip", if still then 0 else Anim.PRESS)
			local groupTween = canvas.tween
			if chipTween >= 0 then
				canvas.tween = chipTween
			end
			Paint.rect(canvas, chipX, chipY, shownW, chipH, theme.accent, chipFlash * 0.25)
			canvas.tween = groupTween
			canvas.loop = loop
			canvas.loopColor = loopColor
			Paint.border(canvas, chipX, chipY, shownW, chipH, border)
			canvas.loop = 0
			canvas.loopColor = nil
			local color = if conflict
				then theme.warn
				elseif capturing then theme.accent
				elseif keybind and keybind.key then textColor:Lerp(theme.subtext, 0.25)
				else theme.subtext

			local before = self.chipTexts[control]
			self.chipTexts[control] = text
			if resizing and canvas.tweenMove and before ~= nil and before ~= text then
				canvas.reveal = Anim.HOVER
			end
			local textW = textWidth(p, text, size, weight)
			textAt(p, chipX + math.floor((chipW - textW) / 2), middle, text, size, weight, color)
			canvas.reveal = 0
		elseif kind == "color" then
			local picker = control.picker
			local swatchH = metrics.field - 8
			local swatchW = swatchH + 12
			local swatchX = right - swatchW
			local swatchY = math.round(middle - swatchH / 2)
			local isOpen = self.picking ~= nil and rawequal(self.picking, control)
			local open = self:_anim(control, "open", if isOpen then 1 else 0, Anim.OPEN)
			local color = if picker then picker.value else theme.text

			local drag = runtime.drag
			local dragged = drag ~= nil and drag.moved and rawequal(drag.control, control)
			self:_anim(
				control,
				"shade",
				math.round(color.R * 255) * 65536
					+ math.round(color.G * 255) * 256
					+ math.round(color.B * 255),
				if dragged then 0 else Anim.HOVER
			)
			Paint.rect(canvas, swatchX, swatchY, swatchW, swatchH, color)
			Paint.border(
				canvas,
				swatchX,
				swatchY,
				swatchW,
				swatchH,
				tintLine or theme.fieldBorder:Lerp(theme.outline, math.max(open, hoverFade * 0.8))
			)
			local code = `#{string.upper(color:ToHex())}`
			local codeW = textRight(
				p,
				swatchX - 8,
				middle,
				code,
				metrics.mono - 1,
				"mono",
				theme.disabled:Lerp(theme.subtext, math.max(open, hoverFade))
			)
			valueLeft = swatchX - 8 - codeW
		elseif kind == "input" then
			local input = control.input
			local fieldW = math.clamp(math.floor(w * 0.5), 96, if metrics.touch then 280 else 240)
			local fieldH = metrics.field
			local fieldX = right - fieldW
			local fieldY = math.round(middle - fieldH / 2)
			valueLeft = fieldX
			local editing = runtime.editing
			local typing = editing ~= nil
				and rawequal(editing.control, control)
				and (editing.mode == "text" or editing.mode == "code")
			local focus = self:_anim(control, "typing", if typing then 1 else 0, Anim.HOVER)

			Paint.rect(canvas, fieldX, fieldY, fieldW, fieldH, theme.field:Lerp(theme.text, focus * 0.015))
			Paint.border(
				canvas,
				fieldX,
				fieldY,
				fieldW,
				fieldH,
				tintLine
					or theme.fieldBorder
						:Lerp(theme.outline, hoverFade * 0.8)
						:Lerp(theme.accent:Lerp(theme.fieldBorder, 0.35), focus)
			)
			Paint.rect(canvas, fieldX, fieldY + fieldH - 1, fieldW, 1, theme.accent, focus)
			local value = if typing and editing then editing.text elseif input then input.value else ""
			if value == "" and not typing then
				untypedText(
					p,
					fieldX + 8,
					middle,
					fitText(
						p,
						if input then input.placeholder else "",
						fieldW - 16,
						metrics.text,
						"regular"
					),
					metrics.text,
					"regular",
					theme.placeholder
				)
			elseif typing and editing then
				typedText(
					p,
					fieldX + 8,
					middle,
					editing,
					metrics.text,
					"regular",
					textColor,
					fieldW - 18
				)
			else

				local shown = string.sub(value, 1, Config.SHOWN_BYTES)
				local maxW = fieldW - 18
				if textWidth(p, shown, metrics.text, "regular") > maxW then
					local keep, over = 0, #shown
					while keep < over do
						local cut = (keep + over + 1) // 2
						if textWidth(p, string.sub(shown, 1, cut), metrics.text, "regular") <= maxW then
							keep = cut
						else
							over = cut - 1
						end
					end
					while keep > 0 and continues(shown, keep + 1) do
						keep -= 1
					end
					shown = string.sub(shown, 1, keep)
				end
				untypedText(p, fieldX + 8, middle, shown, metrics.text, "regular", textColor)
			end
		elseif kind == "submenu" then

			self:_anim(control, "shift", if hovered then 1 else 0, Anim.HOVER, true)
			local shift = hoverFade * 2
			local color = if enabled then theme.subtext:Lerp(theme.text, hoverFade) else theme.disabled
			chevron(p, right - 4 + shift, middle, -90, color)
			valueLeft = right - 10
		end

		local label = fitText(p, control.text, valueLeft - x - pad - 10, metrics.text, "regular")

		local search = self.search
		local needle = if search then search.text else ""
		litText(
			p,
			x + pad,
			nameMiddle,
			label,
			needle,
			metrics.text,
			"regular",
			textColor,
			if enabled and needle ~= "" then theme.subtext else textColor
		)
	end

	function Window._drawHeader(
		self: Window,
		p: Painter,
		item: LayoutItem,
		x: number,
		y: number,
		w: number,
		h: number,
		clipTop: number,
		clipBottom: number
	): ()
		local section = item.section
		local name = section.name
		if name == nil then
			return
		end
		local metrics, theme, canvas = p.metrics, p.theme, p.canvas
		local pad = metrics.pad
		local middle = y + (h - 1) / 2
		local fold = self:_anim(section, "fold", if section.collapsed then 1 else 0, Anim.FOLD, true)
		local collapsible = section.collapsible
		local hover = 0
		if collapsible then
			local hovered = self:_isHovered("sectionHeader", nil, section.headerId)
			hover = self:_anim(section, "headerHover", if hovered then 1 else 0, Anim.HOVER)
			Paint.rect(canvas, x, y, w, h - 1, theme.hover, hover)
		end
		local room = w - pad * 2 - (if collapsible then 18 else 0)
		local text = fitText(p, name, room, metrics.text, "medium")
		textAt(p, x + pad, middle, text, metrics.text, "medium", theme.text:Lerp(theme.subtext, 0.12))
		if collapsible then

			chevron(
				p,
				x + w - pad - 4,
				middle,
				180 * (1 - fold),
				theme.disabled:Lerp(theme.subtext, 0.5):Lerp(theme.text, hover)
			)

			local inLane = self.runtime.laneWindow ~= nil
			local regionTop = if inLane then y else math.max(y, clipTop)
			local regionH = (if inLane then y + h else math.min(y + h, clipBottom)) - regionTop
			if regionH > 0 then
				self.headerSlots[section.headerId] = section
				self.runtime:addRegion(
					"sectionHeader",
					x,
					regionTop,
					w,
					regionH,
					self,
					nil,
					section.headerId
				)
			end
		end
		Paint.rect(canvas, x, y + h - 1, w, 1, theme.rowLine, 1 - fold)
	end

	function Window._drawPanel(
		self: Window,
		p: Painter,
		x: number,
		y: number,
		w: number,
		h: number,
		clampTop: number,
		bottom: number
	): ()
		local theme, metrics, canvas = p.theme, p.metrics, p.canvas
		local drawTop = math.max(y, clampTop)
		local drawBottom = math.min(y + h, bottom)
		local topIn = y >= clampTop - 0.5
		local bottomIn = y + h <= bottom + 0.5
		Paint.rect(canvas, x, drawTop, w, math.max(0, drawBottom - drawTop), theme.surface)
		local band = math.min(metrics.header + 30, h)
		local bandH = if topIn then math.max(0, math.min(y + band, drawBottom) - y) else 0
		Paint.fade(canvas, x, y, w, bandH, theme.surfaceTop, nil, 1)
		Paint.rect(canvas, x, y, w, 1, theme.edge, if topIn then 1 else 0)
		local sideTop = if topIn then y + 1 else drawTop
		local sideBottom = if bottomIn then y + h - 1 else drawBottom
		local sideH = math.max(0, sideBottom - sideTop)
		Paint.rect(canvas, x, sideTop, 1, sideH, theme.panelLine)
		Paint.rect(canvas, x + w - 1, sideTop, 1, sideH, theme.panelLine)
		Paint.rect(canvas, x, y + h - 1, w, 1, theme.panelLine, if bottomIn then 1 else 0)
	end

	function Window._drawPicker(
		self: Window,
		p: Painter,
		control: Control,
		px: number,
		py: number,
		pw: number
	): ()
		local picker = control.picker
		if picker == nil then
			return
		end
		local runtime = self.runtime
		local theme, metrics, canvas = p.theme, p.metrics, p.canvas
		local fieldH, barH, boxH, panelH = self:_pickerSize()
		local scope = canvas.scope
		self:_scope(p, "panel")
		runtime:addRegion("colorPanel", px, py, pw, panelH, self, control, 0)
		local drag = runtime.drag
		local mine = drag ~= nil and rawequal(drag.control, control)
		local dragKind = if mine and drag then drag.kind else ""

		local dragged = mine and drag ~= nil and drag.moved
		local now = runtime.now
		local glideEnds = self.sliderGlides[control] or 0
		local glide = Anim.SLIDER
		if dragged then
			if glideEnds > now then
				glide = glideEnds - now
			elseif self.sliderFollowing[control] then
				glide = 0
			end
		end
		self.sliderFollowing[control] = dragged == true
		local pickerEasing = canvas.easing
		local saturation, glideS = self:_anim(control, "pickS", picker.s, glide, true)
		local value, glideV = self:_anim(control, "pickV", picker.v, glide, true)
		local hue, glideH = self:_anim(control, "pickH", picker.h, glide, true)
		if glideS or glideV or glideH then
			canvas.easing = "linear"
			if not dragged or glideEnds <= now then
				self.sliderGlides[control] = now + glide
			end
		end
		local images = runtime.icons
		local white = Color3.new(1, 1, 1)

		local fx, fy, fw = px, py + 4, pw
		Paint.rect(canvas, fx, fy, fw, fieldH, Color3.fromHSV(picker.h, 1, 1))
		if images.pickWhite and images.pickBlack then
			Paint.picture(canvas, fx, fy, fw, fieldH, images.pickWhite, white)
			Paint.picture(canvas, fx, fy, fw, fieldH, images.pickBlack, white)
		else
			Paint.rect(canvas, fx, fy, fw, fieldH, picker.value)
		end
		local onArea = self:_isHovered("colorArea", control) or dragKind == "area"
		local areaGlow = self:_anim(control, "areaGlow", if onArea then 1 else 0, Anim.HOVER)
		Paint.border(canvas, fx, fy, fw, fieldH, theme.fieldBorder:Lerp(theme.outline, areaGlow))
		local hx = math.round(fx + saturation * (fw - 1))
		local hy = math.round(fy + (1 - value) * (fieldH - 1))
		Paint.border(canvas, hx - 5, hy - 5, 11, 11, Color3.new(0, 0, 0))
		Paint.border(canvas, hx - 4, hy - 4, 9, 9, white)
		runtime:addRegion("colorArea", fx, fy, fw, fieldH, self, control, 0)

		local by = fy + fieldH + 12
		if images.pickHue then
			Paint.picture(canvas, fx, by, fw, barH, images.pickHue, white)
		else
			Paint.rect(canvas, fx, by, fw, barH, Color3.fromHSV(picker.h, 1, 1))
		end
		Paint.border(canvas, fx, by, fw, barH, theme.fieldBorder)
		local onHue = self:_isHovered("colorHue", control) or dragKind == "hue"
		local grow = self:_anim(control, "hueKnob", if onHue then 1 else 0, Anim.HOVER, true)
		local knobW = (if metrics.touch then 10 else 7) + grow
		local knobH = barH + 6 + grow * 2
		local knobX = fx + hue * (fw - 1) - knobW / 2
		local barMiddle = by + barH / 2
		Paint.rect(canvas, knobX - 1, barMiddle - knobH / 2 - 1, knobW + 2, knobH + 2, theme.field)
		Paint.rect(canvas, knobX, barMiddle - knobH / 2, knobW, knobH, white)
		canvas.easing = pickerEasing
		local reach = if metrics.touch then 12 else 6
		runtime:addRegion("colorHue", fx - reach, by - 6, fw + reach * 2, barH + 12, self, control, 0)
		self.colorGeometry = { x = fx, y = fy, w = fw, h = fieldH, barX = fx, barW = fw }

		local boxY = by + barH + 12
		local editing = runtime.editing
		local hover = runtime.hoverRegion
		local color = picker.value
		local function box(index: number, bx: number, bw: number, label: string, text: string): ()
			local typing = editing ~= nil
				and rawequal(editing.control, control)
				and editing.index == index
				and (editing.mode == "channel" or editing.mode == "hex")
			local hovered = hover ~= nil
				and hover.index == index
				and self:_isHovered("colorField", control)
			local glow =
				self:_anim(control, `box{index}`, if hovered or typing then 1 else 0, Anim.HOVER)
			Paint.rect(canvas, bx, boxY, bw, boxH, theme.field)
			Paint.border(
				canvas,
				bx,
				boxY,
				bw,
				boxH,
				theme.fieldBorder:Lerp(
					if typing then theme.accent:Lerp(theme.fieldBorder, 0.35) else theme.outline,
					glow
				)
			)
			local middle = boxY + (boxH - 1) / 2
			local labelW = textAt(p, bx + 7, middle, label, metrics.small, "regular", theme.disabled)
			local valueX = bx + 8 + labelW + 6
			if typing and editing then
				typedText(
					p,
					valueX,
					middle,
					editing,
					metrics.mono,
					"mono",
					theme.text,
					bx + bw - valueX - 6
				)
			else

				Paint.rect(canvas, valueX, middle, 1, 1, theme.text, 0)
				textAt(p, valueX, middle, text, metrics.mono, "mono", theme.text)
				Paint.rect(canvas, valueX, middle, 1, 1, theme.text, 0)
			end
			runtime:addRegion("colorField", bx, boxY, bw, boxH, self, control, index)
		end
		local gap = 6
		local hexW = math.max(90, math.floor((fw - gap * 3) * 0.34))
		local channelW = math.floor((fw - hexW - gap * 3) / 3)
		box(4, fx, hexW, "#", string.upper(color:ToHex()))
		local channels =
			{ math.round(color.R * 255), math.round(color.G * 255), math.round(color.B * 255) }
		for index, label in { "R", "G", "B" } do
			local bx = fx + hexW + gap + (index - 1) * (channelW + gap)
			local bw = if index == 3 then fx + fw - bx else channelW
			box(index, bx, bw, label, tostring(channels[index]))
		end
		canvas.scope = scope
	end

	function Window._drawExtras(
		self: Window,
		p: Painter,
		item: LayoutItem,
		x: number,
		y: number,
		clipBottom: number
	): ()
		local control = item.control
		local tipH, panelH = item.tipH or 0, item.panelH or 0
		if control == nil or (tipH <= 0 and panelH <= 0) then
			return
		end
		local metrics, canvas = p.metrics, p.canvas
		local pad = metrics.pad
		local topH = item.h - tipH - panelH
		if panelH > 0 then
			self:_drawPicker(p, control, x + pad, y + topH + tipH, item.w - pad * 2)
		end
		local lines = item.tip
		if tipH > 0 and lines then
			local scope = canvas.scope
			self:_scope(p, "tip")
			local font = fontFor("regular", metrics.small)
			local lineH = math.ceil(p.measure:height(metrics.small, font)) + 2
			for index, line in lines do
				local lineY = y + topH - 3 + (index - 1) * lineH

				textTop(
					p,
					x + pad,
					lineY,
					if lineY + lineH <= clipBottom then line else "",
					metrics.small,
					"regular",
					p.theme.subtext:Lerp(p.theme.disabled, 0.45)
				)
			end
			canvas.scope = scope
		end
	end

	local function itemShown(
		item: LayoutItem,
		scroll: number,
		top: number,
		bottom: number,
		clampTop: number,
		mask: number,
		wholeRows: boolean
	): boolean
		local y = top + item.y - scroll
		if item.kind == "panel" then
			return y + item.h > clampTop and y < bottom
		end
		local h = item.h
		local needed = if (item.panelH or 0) > 0 then h else h - (item.tipH or 0)
		if y + h <= top or y >= bottom or y + needed > bottom + 0.5 then
			return false
		end
		return not (y < top and (wholeRows or top - y > mask))
	end

	function Window._drawContent(self: Window, p: Painter, page: Page): ()
		local content = self:_content()
		self.contentRect = content
		if content.h <= 0 then
			return
		end
		local runtime = self.runtime
		local layout = self:_layout(page, content.w)

		local reveal = self.reveal
		if reveal then
			if
				reveal.destroyed
				or runtime.now > self.revealUntil
				or not rawequal(reveal.section.page, page)
			then
				self.reveal = nil
			else
				for _, item in layout.items do
					if item.control and rawequal(item.control, reveal) then
						local target = page.scrollTarget
						if item.y + item.h > target + content.h then
							target = item.y + item.h - content.h
						end
						if item.y < target then
							target = item.y
						end
						if math.abs(target - page.scrollTarget) > 0.5 then
							self:_scrollTo(page, target, false, true)
						end
						break
					end
				end
			end
		end
		local maxScroll = math.max(0, layout.height - content.h)

		local kept = page.keptScroll
		if kept then
			if runtime.now > page.keptUntil then
				page.keptScroll = nil
			else
				local want = math.min(kept, maxScroll)
				page.scrollTarget = want
				page.scroll = want
				page.drawnScroll = math.round(want)
				if maxScroll >= kept then
					page.keptScroll = nil
				end
			end
		end
		if page.scrollTarget > maxScroll then
			page.scrollTarget = maxScroll
		end
		if page.scroll > maxScroll then
			page.scroll = maxScroll
		end

		local scroll = math.round(page.scroll)
		local scrolled = scroll ~= page.drawnScroll
		if scrolled then
			page.drawnScroll = scroll
			page.scrolledAt = runtime.now
		end
		local top, bottom = content.y, content.y + content.h
		local mask = self:_barsHeight() - 1
		local wholeRows = self:_wholeRows()
		local zone = self.metrics.row
		local strength = if wholeRows then 0 else math.clamp((maxScroll - scroll) / zone, 0, 1)
		local canvas = p.canvas
		local outer = canvas.alpha
		table.clear(self.sliderBars)
		table.clear(self.headerSlots)
		runtime:addRegion("content", content.x, content.y, content.w, content.h, self, nil, 0)
		self:_scope(p, "content")
		self.laneShift = 0

		canvas.moveOk = not scrolled

		local slide = self.slideRows and not scrolled and page.scroll == page.scrollTarget
		self.slideRows = false

		local snap = self.snapRows
		self.snapRows = false

		local function begin(item: LayoutItem): any
			Paint.group(canvas, item.key)
			local spot = self.rowSpots[item.key]

			local sameColumn = spot == nil or (spot.x == item.x and spot.w == item.w)
			local moved = spot ~= nil
				and spot.build == runtime.builds - 1
				and spot.x == item.x
				and spot.w == item.w
				and (spot.y ~= item.y or spot.h ~= item.h)
			if spot then
				spot.x, spot.y, spot.w, spot.h, spot.build =
					item.x, item.y, item.w, item.h, runtime.builds
			else
				self.rowSpots[item.key] =
					{ x = item.x, y = item.y, w = item.w, h = item.h, build = runtime.builds }
			end
			if
				not snap
				and ((slide and sameColumn) or (moved and not scrolled and not self.settings.reduceMotion))
			then
				canvas.tween = Anim.FOLD
				canvas.tweenMove = true
				canvas.easing = "fold"
			end
			local rowScope = canvas.scope
			local shownControl: any = item.control
				or (if item.kind == "header" or item.kind == "panel" then item.section else nil)
			local appearUntil = if shownControl then self.appearing[shownControl] else nil
			if shownControl and appearUntil then
				if runtime.now < appearUntil then
					canvas.scope = shownControl
					canvas.enters[shownControl] =
						{ duration = Anim.OPEN, dx = 0, dy = 0, delay = Anim.FOLD * 0.3 }
				else
					self.appearing[shownControl] = nil
				end
			end
			return rowScope
		end

		local clampTop = if wholeRows then top else top - mask
		local rowLanes = self.rowLanes
		if not rawequal(self.lanePage, page) then
			self.lanePage = page
			self.laneSlot = 3 - self.laneSlot
			local taken = rowLanes[self.laneSlot]
			if taken.used then
				taken.liftX = taken.info.ox - content.x
				taken.liftY = taken.info.oy - (top - scroll)
			end
		end
		local slot = self.laneSlot
		local rowLane, otherLane = rowLanes[slot], rowLanes[3 - slot]
		local lane = rowLane.info
		local laneKey = self:_key(if slot == 1 then "lane1" else "lane2")
		local laneOk = runtime.renderer.laneReady(laneKey)
		self.laneTop = top
		self.laneBottom = bottom

		local loose = laneOk and not wholeRows
		local press = runtime.press
		local touching = (press ~= nil and rawequal(press.window, self))
			or (runtime.flingVelocity ~= 0 and rawequal(runtime.flingWindow, self))
		local over = if loose and touching then math.max(zone * 2, math.floor(content.h / 4)) else 0
		if laneOk then
			rowLane.used = true
			lane.x = content.x
			lane.y = clampTop
			lane.w = content.w
			lane.h = bottom - clampTop
			lane.ox = content.x + rowLane.liftX
			lane.oy = top - scroll + rowLane.liftY
			lane.z = p.base + 1001
			lane.motion = nil

			local enter = canvas.enters[self:_key("content")]
			if enter and (enter.dx ~= 0 or enter.dy ~= 0) then
				local frameEnter = canvas.enters[self:_key("frame")]
				lane.motion = enter
				lane.enters = true
				lane.moves = frameEnter ~= nil and frameEnter.dx == enter.dx and frameEnter.dy == enter.dy
				self.laneMotionUntil = runtime.now + enter.delay + enter.duration
			end
			Paint.lane(canvas, laneKey, lane)
			runtime.laneWindow = self
			local otherKey = self:_key(if slot == 1 then "lane2" else "lane1")
			if otherLane.used and runtime.renderer.laneReady(otherKey) then

				otherLane.info.z = p.base + 1000
				otherLane.info.motion = nil
				canvas.lanes[otherKey] = otherLane.info
			end
		end
		local reachTop, reachBottom = clampTop - over, bottom + over

		Paint.layer(canvas, p.base + 1000)
		for _, item in layout.items do
			if item.kind ~= "panel" then
				continue
			end
			local y = top + item.y - scroll
			if loose then
				if y + item.h <= reachTop or y >= reachBottom then
					continue
				end
			elseif not itemShown(item, scroll, top, bottom, clampTop, mask, wholeRows) then
				continue
			end
			canvas.alpha = outer
			local rowScope = begin(item)
			if laneOk then
				self:_drawPanel(p, content.x + item.x, y, item.w, item.h, -math.huge, math.huge)
			else
				self:_drawPanel(p, content.x + item.x, y, item.w, item.h, clampTop, bottom)
			end
			canvas.scope = rowScope
		end

		Paint.layer(canvas, p.base + 1100)
		for _, item in layout.items do
			if item.kind == "panel" then
				continue
			end
			local y = top + item.y - scroll
			local h = item.h

			if loose then
				if y + h <= reachTop or y >= reachBottom then
					continue
				end
			elseif not itemShown(item, scroll, top, bottom, clampTop, mask, wholeRows) then
				continue
			end
			canvas.alpha = outer
			local rowScope = begin(item)
			local x = content.x + item.x

			runtime.laneNeed = y + (if (item.panelH or 0) > 0 then h else h - (item.tipH or 0))
			if item.kind == "header" then
				self:_drawHeader(p, item, x, y, item.w, h, top, bottom)
			else
				self:_drawControl(p, item, x, y, item.w, h, top, bottom)
				self:_drawExtras(p, item, x, y, bottom)
			end
			canvas.scope = rowScope
		end
		canvas.alpha = outer
		canvas.moveOk = true
		if laneOk then
			Paint.endLane(canvas)
			runtime.laneWindow = nil
		end

		local fast = self.fastScroll
		local fade, strip = fast.fade, fast.strip
		table.clear(fade)
		table.clear(strip)
		local fadeFixed = true

		self.laneClear = if strength > 0
			then math.min(bottom, bottom - zone + zone * 0.25 / strength)
			else bottom
		Paint.layer(canvas, p.base + 1900)
		if strength > 0 then
			local rowScope = canvas.scope
			canvas.scope = self:_key("fade")
			self:_group(p, if slot == 1 then "fadeEdge1" else "fadeEdge2")
			local stripTop = bottom - zone
			for index, item in layout.items do
				if item.kind ~= "panel" then
					continue
				end
				local y = top + item.y - scroll

				if y - over < bottom and y + item.h + over > stripTop then
					table.insert(strip, index)
				end
				local from = math.max(stripTop, y + 1)
				local to = math.min(bottom, y + item.h - 1)
				if to <= from then
					continue
				end
				if from == stripTop and to == bottom then
					fade[index] = true
				else
					fadeFixed = false
				end

				Paint.fade(
					canvas,
					content.x + item.x + 1,
					from,
					item.w - 2,
					to - from,
					p.theme.surface,
					strength * (to - stripTop) / zone,
					2
				)
			end
			canvas.scope = rowScope
		end
		Paint.layer(canvas, p.base + 2000)

		local moving = maxScroll > 0 and runtime.now - page.scrolledAt < 0.9
		self.barFadeAt = if moving then page.scrolledAt + 0.9 else math.huge
		local barH, barPart = 0, 0
		if maxScroll > 0 then
			self:_group(p, "scrollBar")
			local barShown = self:_anim(page, "bar", if moving then 1 else 0, Anim.BAR)

			barH = math.floor(math.max(24, content.h * content.h / layout.height))
			local barY = math.round(top + 2 + (content.h - 4 - barH) * scroll / maxScroll)
			Paint.rect(canvas, content.x + content.w - 4, barY, 2, barH, p.theme.outline, barShown)
			barPart = canvas.part
		end

		fast.ok = moving
			and loose
			and self.reveal == nil
			and page.keptScroll == nil
			and self.popup == nil
			and self.tip == nil
			and self.picking == nil
			and runtime.now >= self.rowsAt
			and runtime.now >= self.laneMotionUntil
		fast.build = runtime.builds
		fast.page = page
		fast.layout = layout
		fast.scroll = scroll
		fast.over = over
		fast.top = top
		fast.bottom = bottom
		fast.zone = zone
		fast.strength = strength
		fast.fadeFixed = fadeFixed
		fast.maxScroll = maxScroll
		fast.contentH = content.h
		fast.lane = laneKey
		fast.ox = lane.ox
		fast.oy = lane.oy
		fast.barKey = self:_key("scrollBar")
		fast.barPart = barPart
		fast.barX = content.x + content.w - 4
		fast.barH = barH

		for _, edge in EDGE_NAMES do
			self:_group(p, edge)
			local shown, edgeTween =
				runtime:flash(page, edge, if self.settings.reduceMotion then 0 else 0.3)
			if edgeTween >= 0 then
				canvas.tween = edgeTween
			end
			Paint.rect(
				canvas,
				content.x,
				if edge == "edgeTop" then top else bottom - 1,
				content.w,
				1,
				p.theme.accent,
				shown * 0.6
			)
		end
		if #layout.items == 0 then
			local metrics = self.metrics
			self:_group(p, "empty")
			textAt(
				p,
				content.x + metrics.pad + metrics.gap,
				top + metrics.row / 2 + metrics.gap,
				"Nothing here yet",
				metrics.text,
				"regular",
				p.theme.subtext
			)
		end
	end

	function Window._titleButton(self: Window, p: Painter, kind: string, right: number): (number, number)
		local rect, metrics = self.rect, p.metrics
		local h = metrics.title
		local size = metrics.iconButton
		local x = right - size
		local top = if metrics.touch then rect.y else rect.y + math.floor((h - 1 - size) / 2)
		local boxH = if metrics.touch then h - 1 else size
		local shade = self:_anim(self, kind, if self:_isHovered(kind) then 1 else 0, Anim.HOVER)
		Paint.rect(p.canvas, x, top, size, boxH, p.theme.hover:Lerp(p.theme.text, 0.03), shade)
		self.runtime:addRegion(kind, x, rect.y, size, h, self, nil, 0)
		return shade, x
	end

	function Window._drawTitle(self: Window, p: Painter): ()
		local rect, theme, metrics, canvas = self.rect, p.theme, p.metrics, p.canvas
		local runtime = self.runtime
		local h = metrics.title
		local middle = rect.y + math.floor((h - 1) / 2)
		self:_group(p, "title")
		Paint.surface(canvas, rect.x, rect.y, rect.w, h, theme.barTop, theme.bar)
		Paint.rect(canvas, rect.x, rect.y + h - 1, rect.w, 1, theme.line)
		local spacing = if metrics.touch then 0 else 2
		local right = rect.x + rect.w - (if metrics.touch then 1 else 6)
		local closeShade, closeX = self:_titleButton(p, "close", right)
		local size = metrics.iconButton
		cross(p, closeX + (size - 1) / 2, middle, 4, theme.subtext:Lerp(theme.text, closeShade))
		if metrics.touch then
			Paint.rect(canvas, closeX, rect.y, 1, h - 1, theme.line)
		end
		local left = closeX

		local settingsTab = self.settingsTab
		if settingsTab then
			local currentTab = self:_currentTab()
			local onSettings = currentTab ~= nil and rawequal(currentTab, settingsTab)
			local open = self:_anim(self, "settingsOn", if onSettings then 1 else 0, Anim.SEARCH)
			local gearShade, gearX = self:_titleButton(p, "settings", left - spacing)
			local color = theme.subtext:Lerp(theme.text, math.max(gearShade, open))
			local cx = gearX + size / 2
			local icons = runtime.icons
			if icons.settings then
				Paint.icon(canvas, cx, middle, 15, icons.settings, color)
			else
				Paint.border(canvas, cx - 5, middle - 5, 11, 11, color)
				Paint.rect(canvas, cx - 1, middle - 1, 3, 3, color)
			end

			Paint.rect(canvas, cx - 5, rect.y + h - 3, 10, 2, theme.accent, open)
			left = gearX
		end
		local searching = self:_anim(self, "searchOn", if self.search then 1 else 0, Anim.SEARCH)
		local searchShade, searchX = self:_titleButton(p, "search", left - spacing)
		magnifier(
			p,
			searchX + size / 2,
			middle,
			theme.subtext:Lerp(theme.text, math.max(searchShade, searching))
		)
		Paint.rect(canvas, searchX + size / 2 - 5, rect.y + h - 3, 10, 2, theme.accent, searching)
		if not self.docked then
			runtime:addRegion("title", rect.x, rect.y, searchX - rect.x, h, self, nil, 0)
		end
		local pad = metrics.pad + 2
		local room = searchX - rect.x - pad * 2
		local title = fitText(p, self.title, room, metrics.titleText, "semibold")
		local width =
			textAt(p, rect.x + pad, middle + 0.5, title, metrics.titleText, "semibold", theme.text)
		local subtitleRoom = room - width - 21
		local hasSubtitle = self.subtitle ~= "" and subtitleRoom > 30
		local barX = rect.x + pad + width + 10
		Paint.rect(canvas, barX, middle - 5, 1, 12, theme.outline:Lerp(theme.line, 0.4), if hasSubtitle then 1 else 0)
		textAt(
			p,
			barX + 11,
			middle + 1,
			if hasSubtitle then fitText(p, self.subtitle, subtitleRoom, metrics.text, "regular") else "",
			metrics.text,
			"regular",
			theme.subtext
		)
	end

	function Window._drawStrip(
		self: Window,
		p: Painter,
		y: number,
		h: number,
		names: { string },
		current: number,
		offset: number,
		kind: string
	): number
		local rect, theme, metrics, canvas = self.rect, p.theme, p.metrics, p.canvas
		local runtime = self.runtime
		local pad = metrics.pad
		local tabs = kind == "tab"
		local size = if tabs then metrics.text else metrics.small
		local gap = if tabs then 0 else 2
		local inner = 10
		local widths: { number } = {}
		local total = 0
		for index, name in names do
			widths[index] = textWidth(p, name, size, "regular") + inner * 2
			total += widths[index] + (if index > 1 then gap else 0)
		end

		local left = if tabs then rect.x + pad + 2 - inner else rect.x + 1 + metrics.gap
		local right = rect.x + rect.w - 1 - (if tabs then pad - inner else metrics.gap)
		if tabs and self.searchWidth > 0 then
			right -= self.searchWidth
		end
		local overflow = total > right - left
		local arrow = metrics.arrow
		if overflow then

			left = rect.x + 1 + arrow
			right = rect.x + rect.w - 1 - arrow - (if tabs then self.searchWidth else 0)
		end
		offset = math.clamp(offset, 1, math.max(1, #names))
		if not overflow then
			offset = 1
		end
		if current < offset then
			offset = current
		end

		local function lastFitting(from: number): number
			local x = left
			local last = from - 1
			for index = from, #names do
				local width = widths[index]
				if x + width > right + 0.5 then
					break
				end
				last = index
				x += width + gap
			end
			return last
		end
		while overflow and current > lastFitting(offset) and offset < current do
			offset += 1
		end
		local last = if overflow then lastFitting(offset) else #names
		if last < offset and names[current] then

			offset, last = current, current
			names[current] =
				fitText(p, names[current], math.max(0, right - left - inner * 2), size, "regular")
			widths[current] = textWidth(p, names[current], size, "regular") + inner * 2
		end
		local xs: { [number]: number } = {}
		local x = left
		for index = offset, last do
			xs[index] = x
			x += widths[index] + gap
		end

		local currentX = xs[current]
		local marked = not (tabs and self.stripUnmarked)
		local shown = if currentX and marked then 1 else 0
		local markX = rect.x + self:_anim(self, `{kind}MarkX`, (currentX or left) - rect.x, Anim.TAB, true)
		local markW = self:_anim(self, `{kind}MarkW`, widths[current] or 0, Anim.TAB, true)
		if tabs then
			Paint.fade(canvas, markX, y, markW, h - 1, theme.accent, 0.09 * shown, 2)
			Paint.rect(canvas, markX, y + h - 2, markW, 2, theme.accent, shown)
		else
			local chipH = metrics.field
			local chipY = y + math.floor((h - chipH) / 2)
			Paint.rect(canvas, markX, chipY, markW, chipH, theme.active, shown)
			Paint.border(canvas, markX, chipY, markW, chipH, theme.fieldBorder, shown)
		end
		for index = offset, last do
			local name = names[index]
			local width = widths[index]
			local tabX = xs[index]
			local hovered = self:_isHovered(kind, nil, index)
			local glow = self:_anim(self, `{kind}Hover{index}`, if hovered then 1 else 0, Anim.HOVER)
			local lit = self:_anim(
				self,
				`{kind}Lit{index}`,
				if index == current and marked then 1 else 0,
				Anim.TAB
			)
			local color = theme.subtext:Lerp(theme.disabled, 0.3):Lerp(theme.text, math.max(glow * 0.7, lit))
			textAt(p, tabX + inner, y + h / 2 + (if tabs then 0 else 0.5), name, size, "regular", color)
			runtime:addRegion(kind, tabX - gap / 2, y, width + gap, h, self, nil, index)
		end
		if overflow then
			if offset > 1 then
				local hovered = self:_isHovered(`{kind}Prev`)
				arrowSide(
					p,
					rect.x + 1 + arrow / 2,
					y + h / 2,
					-1,
					if hovered then theme.text else theme.subtext
				)
				runtime:addRegion(`{kind}Prev`, rect.x, y, arrow, h, self, nil, 0)
			end
			if last < #names then
				local hovered = self:_isHovered(`{kind}Next`)
				local arrowX = right + arrow / 2
				arrowSide(p, arrowX, y + h / 2, 1, if hovered then theme.text else theme.subtext)
				runtime:addRegion(`{kind}Next`, right, y, arrow, h, self, nil, 0)
			end
		end
		return offset
	end

	function Window._drawBars(self: Window, p: Painter): ()
		local rect, theme, metrics, canvas = self.rect, p.theme, p.metrics, p.canvas
		local runtime = self.runtime
		self:_drawTitle(p)
		local y = rect.y + metrics.title
		local search = self.search
		if search then
			local h = metrics.tabs
			local middle = y + (h - 1) / 2

			self:_group(p, "tabBar")
			Paint.rect(canvas, rect.x, y, rect.w, h, theme.bar:Lerp(theme.background, 0.45))
			Paint.rect(canvas, rect.x, y + h - 1, rect.w, 1, theme.rowLine)
			self:_scope(p, "search")
			local pad = metrics.pad
			local left = rect.x + 1 + pad
			local closeW = h
			local closeX = rect.x + rect.w - 1 - closeW
			local editing = runtime.editing
			local typing = editing ~= nil
				and editing.mode == "search"
				and rawequal(editing.window, self)
			magnifier(p, left + 6, middle, theme.subtext)
			local textX = left + 21
			if search.text == "" and not typing then
				untypedText(
					p,
					textX,
					middle,
					"Search everything",
					metrics.text,
					"regular",
					theme.placeholder
				)
			elseif typing and editing then
				typedText(
					p,
					textX,
					middle,
					editing,
					metrics.text,
					"regular",
					theme.text,
					closeX - textX - 8
				)
			else
				local shown = fitText(p, search.text, closeX - textX - 8, metrics.text, "regular")
				untypedText(p, textX, middle, shown, metrics.text, "regular", theme.text)
			end
			local shade = self:_anim(
				self,
				"searchClose",
				if self:_isHovered("searchClose") then 1 else 0,
				Anim.HOVER
			)
			Paint.rect(canvas, closeX, y, closeW, h - 1, theme.hover, shade)
			cross(p, closeX + (closeW - 1) / 2, middle, 3, theme.subtext:Lerp(theme.text, shade))
			self:_scope(p, "frame")
			runtime:addRegion("searchField", rect.x + 1, y, closeX - rect.x - 1, h, self, nil, 0)
			runtime:addRegion("searchClose", closeX, y, closeW, h, self, nil, 0)
			return
		end

		self:_group(p, "tabBar")
		Paint.rect(canvas, rect.x, y, rect.w, metrics.tabs, theme.bar:Lerp(theme.background, 0.45))
		Paint.rect(canvas, rect.x, y + metrics.tabs - 1, rect.w, 1, theme.rowLine)

		local names: { string } = {}
		for _, tab in self.tabs do
			if not (self.settingsTab and rawequal(tab, self.settingsTab)) then
				table.insert(names, tab.name)
			end
		end
		local onSettings = self.tabIndex > #names
		self.stripUnmarked = onSettings
		local shownTab = if onSettings
			then math.clamp(self.lastTab, 1, math.max(1, #names))
			else self.tabIndex
		self.tabOffset = self:_drawStrip(p, y, metrics.tabs, names, shownTab, self.tabOffset, "tab")
		self.stripUnmarked = false
		y += metrics.tabs

		local tab = self:_currentTab()
		if tab and #tab.pages >= 2 then
			local h = metrics.pages
			self:_group(p, "pageBar")
			Paint.rect(canvas, rect.x, y, rect.w, h, theme.background)
			Paint.rect(canvas, rect.x, y + h - 1, rect.w, 1, theme.background)
			if metrics.touch then
				local pad = metrics.pad
				local fieldX = rect.x + 1 + pad
				local fieldW = rect.w - 2 - pad * 2
				local fieldH = h - 15
				local fieldY = y + 7
				local middle = fieldY + fieldH / 2
				local popup = self.popup
				local isOpen = popup ~= nil and popup.kind == "pages" and not popup.closing

				local open = self:_anim(self, "pagesOpen", if isOpen then 1 else 0, Anim.OPEN, true)
				Paint.rect(canvas, fieldX, fieldY, fieldW, fieldH, theme.field)
				Paint.border(
					canvas,
					fieldX,
					fieldY,
					fieldW,
					fieldH,
					theme.fieldBorder:Lerp(theme.outline, open)
				)
				local page = tab.pages[tab.pageIndex]
				local text =
					fitText(p, if page then page.title else "", fieldW - 36, metrics.text, "regular")
				textAt(p, fieldX + 8, middle, text, metrics.text, "regular", theme.text)
				chevron(
					p,
					fieldX + fieldW - 12,
					middle,
					180 * open,
					theme.subtext:Lerp(theme.text, open)
				)
				runtime:addRegion("pagesMenu", fieldX, fieldY, fieldW, fieldH, self, nil, 0)
			else
				local pageNames: { string } = {}
				for _, page in tab.pages do
					table.insert(pageNames, page.title)
				end
				self.pageOffset =
					self:_drawStrip(p, y, h, pageNames, tab.pageIndex, self.pageOffset, "pageTab")
			end
			y += h
		end

		local count = #self.stack
		if count > 0 then
			local h = metrics.tabs
			self:_group(p, "pathBar")
			Paint.rect(canvas, rect.x, y, rect.w, h, theme.background)
			Paint.rect(canvas, rect.x, y + h - 1, rect.w, 1, theme.rowLine)
			local backW = h

			local shade =
				self:_anim(self, "back", if self:_isHovered("back") then 1 else 0, Anim.HOVER, true)
			Paint.rect(canvas, rect.x, y, backW, h - 1, theme.hover, shade)
			arrowSide(
				p,
				rect.x + backW / 2 - shade * 2,
				y + (h - 1) / 2,
				-1,
				theme.subtext:Lerp(theme.text, shade)
			)
			Paint.rect(canvas, rect.x + backW, y, 1, h - 1, theme.line)
			runtime:addRegion("back", rect.x, y, backW, h, self, nil, 0)
			local parts: { string } = {}
			local first = tab and tab.pages[tab.pageIndex]
			if first then
				table.insert(parts, first.title)
			end
			for _, page in self.stack do
				table.insert(parts, page.title)
			end
			local pad = metrics.pad
			local x = rect.x + backW + pad
			local limit = rect.x + rect.w - 1 - pad
			for index, part in parts do
				local isLast = index == #parts
				local text = if isLast then part else `{part} /`
				text = fitText(p, text, limit - x, metrics.small, "regular")
				local width = textAt(
					p,
					x,
					y + (h - 1) / 2,
					text,
					metrics.small,
					"regular",
					if isLast then theme.text else theme.subtext
				)
				x += width + 6
				if x >= limit then
					break
				end
			end
		end
	end

	function Window._setColor(self: Window, control: Control, h: number, s: number, v: number): ()
		local picker = control.picker
		if picker == nil then
			return
		end
		picker.h = h
		picker.s = s
		picker.v = v
		local color = Color3.fromHSV(h, s, v)
		if color ~= picker.value then
			picker.value = color
			control:_fire(color)
		end
		markDirty(self)
	end

	function Window._colorFromPoint(self: Window, control: Control, part: string, point: Vector2): ()
		local picker = control.picker
		local geometry = self.colorGeometry
		if picker == nil or geometry == nil then
			return
		end
		if part == "area" then
			local saturation = math.clamp((point.X - geometry.x) / math.max(1, geometry.w - 1), 0, 1)
			local value = 1 - math.clamp((point.Y - geometry.y) / math.max(1, geometry.h - 1), 0, 1)
			self:_setColor(control, picker.h, saturation, value)
		else
			local hue = math.clamp((point.X - geometry.barX) / math.max(1, geometry.barW - 1), 0, 1)
			self:_setColor(control, hue, picker.s, picker.v)
		end
	end

	function Window._colorTyped(self: Window, control: Control, index: number, text: string): ()
		local picker = control.picker
		if picker == nil then
			return
		end
		local color = picker.value
		if index == 4 then
			if #text ~= 6 then
				return
			end
			local ok, parsed = pcall(Color3.fromHex, text)
			if not ok then
				return
			end
			color = parsed
		else
			local number = tonumber(text)
			if number == nil then
				return
			end
			local channels =
				{ math.round(color.R * 255), math.round(color.G * 255), math.round(color.B * 255) }
			channels[index] = math.clamp(math.round(number), 0, 255)
			color = Color3.fromRGB(channels[1], channels[2], channels[3])
		end
		local h, s, v = color:ToHSV()
		if v == 0 then
			h, s = picker.h, picker.s
		elseif s == 0 then
			h = picker.h
		end
		self:_setColor(control, h, s, v)
	end

	local function popupKey(popup: Popup, slot: number): { slot: number }
		local key = popup.keys[slot]
		if key == nil then
			key = { slot = slot }
			popup.keys[slot] = key
		end
		return key
	end

	local function popupPanel(p: Painter, popup: Popup, followed: boolean): boolean
		local canvas, theme = p.canvas, p.theme
		Paint.group(canvas, popupKey(popup, 0))
		local window = p.window
		local glide = if followed then Anim.FOLD else Anim.OPEN
		local _, taller = window:_anim(popup, "height", popup.h, glide, true)
		local _, wider = window:_anim(popup, "width", popup.w, glide, true)
		local _, moved = window:_anim(popup, "left", popup.x, glide, true)
		local _, shifted = window:_anim(popup, "top", popup.y, glide, true)
		local resized = taller or wider or moved or shifted
		if resized and followed then
			canvas.easing = "fold"
		end

		Paint.rect(canvas, popup.x - 1, popup.y + 2, popup.w + 2, popup.h + 3, Color3.new(), 0.3)
		Paint.rect(canvas, popup.x, popup.y, popup.w, popup.h, theme.popup)
		Paint.border(canvas, popup.x, popup.y, popup.w, popup.h, theme.popupLine)
		Paint.layer(canvas, p.base + 5500)
		return resized
	end

	function Window._drawPopup(self: Window, p: Painter): ()
		local popup = self.popup
		if popup == nil then
			return
		end
		local theme, metrics, canvas = p.theme, p.metrics, p.canvas
		local runtime = self.runtime
		local top = popup.y

		local followed = popup.followed == true
		popup.followed = false
		local resized = popupPanel(p, popup, followed)
		local function part(slot: number): ()
			Paint.group(canvas, popupKey(popup, slot))
			if resized then
				canvas.tween = if followed then Anim.FOLD else Anim.OPEN
				canvas.tweenMove = true
				if followed then
					canvas.easing = "fold"
				end
			end
		end
		runtime:addShield(popup.x, popup.y, popup.w, popup.h)
		runtime:addRegion("popup", popup.x, popup.y, popup.w, popup.h, self, nil, 0)
		local rowH = metrics.popupRow
		local x = popup.x + 1
		local w = popup.w - 2
		if popup.searchable then
			local editing = runtime.editing
			local typing = editing ~= nil
				and editing.mode == "filter"
				and rawequal(editing.window, self)
			part(-1)
			local middle = top + 1 + (rowH - 1) / 2
			magnifier(p, x + 16, middle, theme.subtext)
			local text = popup.filter
			local textX = x + 31
			if text == "" and not typing then
				untypedText(p, textX, middle, "Search", metrics.text, "regular", theme.placeholder)
			elseif typing and editing then
				typedText(p, textX, middle, editing, metrics.text, "regular", theme.text, w - 40)
			else
				local fitted = fitText(p, text, w - 40, metrics.text, "regular")
				untypedText(p, textX, middle, fitted, metrics.text, "regular", theme.text)
			end
			Paint.rect(canvas, x + 4, top + rowH, w - 8, 1, theme.popupLine)
			runtime:addRegion("popupSearch", x, popup.y + 1, w, rowH, self, nil, 0)
		end
		local listY = top + 1 + popup.listTop
		local rows = popup.rows
		local control = popup.control
		local dropdown = control and control.dropdown
		if dropdown and dropdown.multi then

			part(-5)
			local stripTop = top + 1 + (if popup.searchable then rowH else 0)
			local middle = stripTop + (rowH - 1) / 2
			local count = #dropdown.picks
			local limit = dropdown.limit
			local clearW = textWidth(p, "Clear", metrics.small, "regular") + 18
			local glow = self:_anim(
				popup,
				"clear",
				if count > 0 and self:_isHovered("popupClear") then 1 else 0,
				Anim.HOVER
			)
			textAt(
				p,
				x + 9,
				middle,
				fitText(
					p,
					if limit then `{count} of {limit} selected` else `{count} selected`,
					w - clearW - 18,
					metrics.small,
					"regular"
				),
				metrics.small,
				"regular",
				theme.subtext
			)
			textRight(
				p,
				x + w - 9,
				middle,
				"Clear",
				metrics.small,
				"regular",
				if count > 0 then theme.subtext:Lerp(theme.text, glow) else theme.disabled
			)
			Paint.rect(canvas, x + 4, stripTop + rowH - 1, w - 8, 1, theme.popupLine)
			if count > 0 then
				runtime:addRegion("popupClear", x + w - clearW, stripTop, clearW, rowH, self, nil, 0)
			end
		end
		if #popup.shown == 0 then

			part(-3)
			textAt(
				p,
				x + 10,
				listY + rowH / 2,
				fitText(
					p,
					if #popup.choices == 0
						then (if dropdown then dropdown.emptyText else "Nothing here")
						else "No matches",
					w - 20,
					metrics.text,
					"regular"
				),
				metrics.text,
				"regular",
				if #popup.choices == 0 then theme.subtext else theme.placeholder
			)
		end
		popup.hovered = nil
		for slot = 1, rows do
			local index = popup.shown[popup.scroll + slot]
			if index == nil then
				break
			end
			local text = popup.choices[index]
			local choice = dropdown and dropdown.choices[index]
			local multi = dropdown ~= nil and dropdown.multi
			local chosen = if multi and dropdown and choice
				then dropdown.selected[choice.value] == true
				else index == popup.current

			local full = multi
				and dropdown ~= nil
				and dropdown.limit ~= nil
				and #dropdown.picks >= dropdown.limit
			local dim = (choice ~= nil and choice.dim == true) or (full and not chosen)
			local y = listY + (slot - 1) * rowH
			part(slot)
			self:_anim(popup, `chosen{index}`, if chosen then 1 else 0, Anim.HOVER)

			local hovered = self:_isHovered("popupItem", nil, index)
			if hovered then
				popup.hovered = index
			end
			local hover = self:_anim(popup, `hover{index}`, if hovered then 1 else 0, Anim.HOVER, true)
			Paint.rect(canvas, x, y, w, rowH, theme.popup:Lerp(theme.text, 0.06), hover)

			local check = runtime.icons.check
			if check then
				Paint.icon(canvas, x + w - 14, y + rowH / 2, 13, check, theme.accent, if chosen then 1 else 0)
			else
				Paint.rect(canvas, x + w - 12, y + rowH / 2 - 2, 4, 4, theme.accent, if chosen then 1 else 0)
			end
			local label = fitText(p, text, w - 34, metrics.text, "regular")
			local filter = popup.filter

			local base = if dim
				then theme.disabled:Lerp(theme.subtext, hover)
				elseif chosen then theme.accent
				else theme.subtext:Lerp(theme.text, math.max(hover, 0.7))
			litText(
				p,
				x + 9 + hover * 2,
				y + rowH / 2,
				label,
				filter,
				metrics.text,
				"regular",
				if filter ~= "" and not dim then (if chosen then theme.accent else theme.text) else base,
				if filter ~= "" and not dim then theme.subtext else base
			)
			runtime:addRegion(
				"popupItem",
				x,
				popup.y + 1 + popup.listTop + (slot - 1) * rowH,
				w,
				rowH,
				self,
				nil,
				index
			)
		end
		if popup.footer > 0 then

			part(-4)
			local footY = top + 1 + popup.listTop + rows * rowH
			Paint.rect(canvas, x + 4, footY, w - 8, 1, theme.popupLine)
			local shownIndex = popup.hovered or popup.current
			local about = dropdown and dropdown.choices[shownIndex]
			local font = fontFor("regular", metrics.small)
			local lineH = math.ceil(p.measure:height(metrics.small, font)) + 2
			local lines = if about and about.description
				then p.measure:wrap(about.description, w - 20, metrics.small, font)
				else {}
			for line = 1, 2 do
				local shown = lines[line] or ""
				if line == 2 and #lines > 2 then
					shown = fitText(p, `{shown} {lines[3]}`, w - 20, metrics.small, "regular")
				end
				textTop(
					p,
					x + 10,
					footY + 5 + (line - 1) * lineH,
					shown,
					metrics.small,
					"regular",
					theme.subtext
				)
			end
		end
		if #popup.shown > rows then

			local trackH = rows * rowH - 4
			local barH = math.max(12, trackH * rows / #popup.shown)
			local barY = listY + 2 + (trackH - barH) * popup.scroll / (#popup.shown - rows)

			Paint.layer(canvas, p.base + 5800)
			part(-2)
			Paint.rect(canvas, popup.x + popup.w - 4, barY, 2, barH, theme.outline)
		end
	end

	function Window._drawProfile(self: Window, p: Painter): ()
		local profile = self.profile
		if profile == nil then
			return
		end
		local rect, theme, metrics, canvas = self.rect, p.theme, p.metrics, p.canvas
		local runtime = self.runtime
		local h = self:_profileHeight()
		local y = rect.y + rect.h - h
		local middle = y + h / 2
		self:_scope(p, "frame")
		self:_group(p, "profile")
		Paint.rect(canvas, rect.x, y, rect.w, h, theme.bar:Lerp(theme.background, 0.45))
		Paint.rect(canvas, rect.x, y, rect.w, 1, theme.rowLine)
		local pad = metrics.pad
		local size = h - 12
		local px, py = rect.x + 1 + pad, math.round(middle - size / 2)

		local picture = profile.shown
		Paint.rect(canvas, px, py, size, size, theme.track, if picture then 0 else 1)
		Paint.picture(canvas, px, py, size, size, picture or "", NO_TINT, if picture then 1 else 0)
		local name = profile.name
		local first = string.match(name, "^" .. utf8.charpattern) or ""
		local letter = if picture then "" else string.upper(first)
		local letterSize = math.max(metrics.small - 1, math.floor(size * 0.5))
		local letterW = textWidth(p, letter, letterSize, "semibold")
		textAt(p, px + (size - letterW) / 2, middle, letter, letterSize, "semibold", theme.text)
		local mask = runtime.icons.profileMask
		Paint.picture(
			canvas,
			px,
			py,
			size,
			size,
			mask or "",
			theme.bar:Lerp(theme.background, 0.45),
			if mask then 1 else 0
		)

		local right = rect.x + rect.w - 1 - pad - (if self.docked then 0 else 4)
		local text, color = "", theme.text
		local endsAt = profile.endsAt
		if endsAt then
			local remaining = endsAt - DateTime.now().UnixTimestampMillis / 1000
			local left = math.max(0, math.ceil(remaining))
			text = timeLeftText(left)
			color = if left <= 0 then theme.bad elseif left < 3600 then theme.warn else theme.text
			if left > 0 then

				local step = if left < 3600 then 1 else 60
				local nextLeft = step * math.floor(left / step) - 1
				runtime:wake(runtime.now + math.max(0.05, remaining - nextLeft + 0.02))
			end
		end
		local textW = textWidth(p, text, metrics.text, "regular")
		self:_crossText(
			p,
			self:_key("profileTime"),
			right,
			-textW,
			middle,
			text,
			metrics.text,
			"regular",
			color
		)

		local nameX = px + size + 9
		local room = math.max(0, right - textW - 12 - nameX)
		textAt(
			p,
			nameX,
			middle,
			fitText(p, name, room, metrics.text, "semibold"),
			metrics.text,
			"semibold",
			theme.text
		)
	end

	function Window._drawGrip(self: Window, p: Painter): ()
		local rect, metrics = self.rect, p.metrics
		local right, bottom = rect.x + rect.w - 3, rect.y + rect.h - 3
		local hovered = self:_isHovered("grip")
			or self:_isHovered("resizeRight")
			or self:_isHovered("resizeBottom")
		local glow = self:_anim(self, "grip", if hovered then 1 else 0, Anim.HOVER)
		local color = p.theme.outline:Lerp(p.theme.text, glow)
		for _, spot in GRIP_SPOTS do
			Paint.rect(p.canvas, right - spot[1] - 2, bottom - spot[2] - 2, 2, 2, color)
		end
		local runtime = self.runtime
		local edge = metrics.edge
		runtime:addRegion(
			"resizeRight",
			rect.x + rect.w - edge,
			rect.y + metrics.title,
			edge,
			rect.h - metrics.title,
			self,
			nil,
			0
		)
		runtime:addRegion("resizeBottom", rect.x, rect.y + rect.h - edge, rect.w, edge, self, nil, 0)
		runtime:addRegion(
			"grip",
			rect.x + rect.w - metrics.grip,
			rect.y + rect.h - metrics.grip,
			metrics.grip,
			metrics.grip,
			self,
			nil,
			0
		)
	end

	function Window._drawWatermark(self: Window, p: Painter, slot: number): ()
		local runtime = self.runtime
		local theme, metrics, canvas = p.theme, p.metrics, p.canvas
		self:_scope(p, "mark")
		self:_group(p, "mark")
		local pad = 10
		local h = if metrics.touch then 40 else 30
		local key = actionLabel(self.bindings, "toggle")
		local titleW = textWidth(p, self.title, metrics.titleText, "semibold")
		local subtitleW = if self.subtitle ~= ""
			then textWidth(p, self.subtitle, metrics.small, "regular") + 10
			else 0
		local keyW = if key and not metrics.touch
			then textWidth(p, key, metrics.mono, "mono") + 16 + 10
			else 0
		local w = pad * 2 + titleW + subtitleW + keyW
		local safe = runtime.safe

		type Segment = { text: string, color: Color3, width: number }
		local segments: { Segment } = {}
		local statuses = self.statuses
		if #statuses > 0 then
			local room = safe.w - Config.WINDOW_MARGIN * 2 - w - 21
			local used = 0
			local function segmentWidth(text: string): number
				return 12 + textWidth(p, text, metrics.small, "regular")
			end
			for index, entry in statuses do
				local text = fitText(p, entry.text, Config.STATUS_TEXT_W, metrics.small, "regular")
				local width = segmentWidth(text)
				local rest = #statuses - index
				local after = if rest > 0 then 10 + segmentWidth(`+{rest}`) else 0
				local gap = if index > 1 then 10 else 0
				if used + gap + width + after > room then
					break
				end
				used += gap + width
				table.insert(segments, {
					text = text,
					color = entry.color or theme.good,
					width = width,
				})
			end
			local hidden = #statuses - #segments
			if hidden > 0 then
				local text = `+{hidden}`
				local width = segmentWidth(text)
				local gap = if #segments > 0 then 10 else 0
				if used + gap + width <= room then
					used += gap + width
					table.insert(segments, { text = text, color = theme.subtext, width = width })
				end
			end
			if #segments > 0 then
				w += 21 + used
			end
		end
		local x = math.max(safe.x + Config.WINDOW_MARGIN, safe.x + safe.w - Config.WINDOW_MARGIN - w)
		local y = math.max(safe.y, runtime.inset) + 8 + (slot - 1) * (h + 6)
		local glow =
			self:_anim(self, "watermark", if self:_isHovered("watermark") then 1 else 0, Anim.HOVER)
		Paint.surface(
			canvas,
			x,
			y,
			w,
			h,
			theme.barTop:Lerp(theme.text, glow * 0.04),
			theme.bar:Lerp(theme.text, glow * 0.03)
		)
		Paint.border(canvas, x, y, w, h, theme.line:Lerp(theme.outline, glow))
		local middle = y + h / 2
		local cursor = x + pad
		cursor += textAt(p, cursor, middle, self.title, metrics.titleText, "semibold", theme.text)
		if subtitleW > 0 then
			cursor += 10
			cursor += textAt(
				p,
				cursor,
				middle + 1,
				self.subtitle,
				metrics.small,
				"regular",
				theme.subtext
			)
		end
		if key and keyW > 0 then
			cursor += 10
			local chipH = h - 12
			Paint.rect(canvas, cursor, middle - chipH / 2, keyW - 10, chipH, theme.field)
			Paint.border(canvas, cursor, middle - chipH / 2, keyW - 10, chipH, theme.fieldBorder)
			textAt(p, cursor + 8, middle, key, metrics.mono, "mono", theme.subtext)
			cursor += keyW - 10
		end
		if #segments > 0 then
			cursor += 10
			Paint.rect(canvas, cursor, middle - 6, 1, 12, theme.outline:Lerp(theme.line, 0.4))
			cursor += 11
			for index, segment in segments do
				if index > 1 then
					cursor += 10
				end
				Paint.rect(canvas, cursor, math.round(middle - 3), 6, 6, segment.color)
				textAt(p, cursor + 12, middle, segment.text, metrics.small, "regular", theme.subtext)
				cursor += segment.width
			end
		end
		runtime:addShield(x, y, w, h)
		runtime:addRegion("watermark", x, y, w, h, self, nil, 0)
	end

	function Window._sendHighlight(self: Window, popup: Popup?): ()
		local control: Control? = nil
		local choice: Choice? = nil
		if popup and not popup.closing and popup.kind == "dropdown" then
			control = popup.control
			local dropdown = control and control.dropdown
			local index = popup.hovered
			if dropdown and index then
				choice = dropdown.choices[index]
			end
		end
		local before = self.highlightOwner
		local beforeValue = self.highlightValue
		local value = if choice then choice.value else nil
		local same = before ~= nil and control ~= nil and rawequal(before, control)
		if (same or (before == nil and control == nil)) and beforeValue == value then
			return
		end
		self.highlightOwner = control
		self.highlightValue = value

		if before and not same and beforeValue ~= nil then
			local old = before.dropdown
			if old and old.onHighlight and not before.destroyed then
				spawnCallback(`{controlPath(before)} (highlight)`, old.onHighlight, nil, nil)
			end
		end
		local heard = if same then beforeValue else nil
		local dropdown = control and control.dropdown
		if
			control
			and dropdown
			and dropdown.onHighlight
			and not control.destroyed
			and value ~= heard
		then
			local copy = if choice
				then {
					text = choice.text,
					value = choice.value,
					dim = choice.dim,
					description = choice.description,
				}
				else nil
			spawnCallback(`{controlPath(control)} (highlight)`, dropdown.onHighlight, value, copy)
		end
	end

	function Window._build(self: Window, p: Painter): ()
		local canvas = p.canvas
		local rect, theme = self.rect, p.theme
		local runtime = self.runtime

		local themeShift = self.themeShift and not self.settings.reduceMotion
		self.themeShift = false
		local titleH = p.metrics.title
		local folded = self.minimized and not self.docked
		local search = self.search
		if self.opened and search and search.stale then
			self:_refreshSearch(true)
		end
		local popup = if self.opened and not folded then self.popup else nil
		if not self.settings.reduceMotion then
			local enters, exits = canvas.enters, canvas.exits
			local function motion(duration: number, dx: number, dy: number, delay: number): Motion
				return { duration = duration, dx = dx, dy = dy, delay = delay }
			end
			local parts = WINDOW_SCOPES
			if self.opened ~= self.drawnOpen then

				local rise = motion(Anim.WINDOW, 0, 10, 0)
				local sink = motion(Anim.WINDOW_OUT, 0, 6, 0)
				for _, name in parts do
					if self.opened then
						enters[self:_key(name)] = rise
					else
						exits[self:_key(name)] = sink
					end
				end
				if self.opened then
					exits[self:_key("mark")] = motion(Anim.WINDOW_OUT, 0, -6, 0)
				else
					enters[self:_key("mark")] = motion(Anim.WINDOW, 0, -6, Anim.WINDOW_OUT * 0.5)
				end
			elseif self.opened then
				if folded ~= self.drawnFolded then
					local under = if folded
						then motion(Anim.FOLD * 0.4, 0, 0, 0)
						else motion(Anim.FOLD * 0.4, 0, 0, Anim.FOLD * 0.6)
					for _, name in parts do
						if folded then
							exits[self:_key(name)] = under
						else
							enters[self:_key(name)] = under
						end
					end
					if not folded then
						self.rowsAt = runtime.now + Anim.FOLD * 0.6
					end
				end
				if self.foldingRows and not folded then

					exits[self:_key("content")] = motion(Anim.FOLD * 0.4, 0, -4, 0)
				end
				if self.pageEnter and not folded then

					local content = self:_key("content")
					enters[content] = motion(Anim.PAGE, 0, 6, Anim.CLOSE * 0.4)
					exits[content] = motion(Anim.CLOSE, 0, 0, 0)
				end
				if search and not self.drawnSearch then
					enters[self:_key("search")] = motion(Anim.SEARCH, 8, 0, 0)
				end

				local picking, drawnPicking = self.picking, self.drawnPicking
				if not rawequal(picking, drawnPicking) then
					if drawnPicking then
						exits[self:_key("panel")] = motion(Anim.FOLD * 0.4, 0, 0, 0)
					end
					if picking then
						enters[self:_key("panel")] = motion(Anim.OPEN, 0, 4, Anim.FOLD * 0.3)
					end
				end
				local tip, drawnTip = self.tip, self.drawnTip
				if not rawequal(tip, drawnTip) then
					if drawnTip then
						exits[self:_key("tip")] = motion(Anim.FOLD * 0.4, 0, 0, 0)
					end
					if tip then
						enters[self:_key("tip")] = motion(Anim.OPEN, 0, 0, Anim.FOLD * 0.3)
					end
				end
				local drawn = self.drawnPopup
				if not rawequal(popup, drawn) then

					if drawn then
						exits[self:_key("popup")] = motion(Anim.CLOSE, 0, -4, 0)
					end
					if popup then
						enters[self:_key("popup")] = motion(Anim.OPEN, 0, -6, 0)
					end
				end
			end
		end
		self.drawnOpen = self.opened
		self.drawnFolded = folded
		self.drawnSearch = search ~= nil
		self.drawnPopup = popup
		self.drawnPicking = self.picking
		self.drawnTip = self.tip
		self.pageEnter = false
		self.foldingRows = false

		local fadeScope = self:_key("fade")
		local contentEnter = canvas.enters[self:_key("content")]
		if contentEnter then
			local still: Motion =
				{ duration = contentEnter.duration, dx = 0, dy = 0, delay = contentEnter.delay }
			canvas.enters[fadeScope] = if canvas.enters[self:_key("frame")] then contentEnter else still
		end
		local contentExit = canvas.exits[self:_key("content")]
		if contentExit then
			local still: Motion =
				{ duration = contentExit.duration, dx = 0, dy = 0, delay = contentExit.delay }
			canvas.exits[fadeScope] = if canvas.exits[self:_key("frame")] then contentExit else still
		end
		if not self.opened then

			local sink = canvas.exits[self:_key("content")]
			local rowLane = self.rowLanes[self.laneSlot]
			if sink and (sink.dx ~= 0 or sink.dy ~= 0) and rowLane.used then
				local info = rowLane.info
				info.motion = sink
				info.enters = false
				info.moves = true
				canvas.lanes[self:_key(if self.laneSlot == 1 then "lane1" else "lane2")] = info
			end
			self:_sendHighlight(nil)
			return
		end
		canvas.minTween = if themeShift then Anim.THEME else 0
		local ok, err = try(function()
			self:_scope(p, "frame")
			Paint.layer(canvas, p.base)
			local h = if folded then titleH else rect.h
			self:_group(p, "back")
			self:_anim(self, "foldBack", if folded then 1 else 0, Anim.FOLD, true)
			canvas.easing = "fold"
			local opacity = if self.settings.opacity == "See-through" then 0.88 else 1
			Paint.rect(canvas, rect.x, rect.y, rect.w, h, theme.background, opacity)
			runtime:addShield(rect.x, rect.y, rect.w, h)
			runtime:addRegion("window", rect.x, rect.y, rect.w, h, self, nil, 0)
			local page = if folded then nil else self:_currentPage()
			if page then
				Paint.layer(canvas, p.base + 1000)
				local regions = runtime.regionCount
				self:_drawContent(p, page)
				self:_scope(p, "frame")

				local list = self.popup
				if
					list
					and (
						if list.kind == "dropdown"
							then list.drawnAt ~= runtime.builds
							else not rawequal(list.screen, runtime.safe)
					)
				then
					self:_closePopup()
					popup = nil
					self.drawnPopup = nil
					if not self.settings.reduceMotion then
						canvas.exits[self:_key("popup")] =
							{ duration = Anim.CLOSE, dx = 0, dy = -4, delay = 0 }
					end
				end
				if runtime.now < self.rowsAt then

					runtime.regionCount = regions
					runtime:wake(self.rowsAt)
				end
			end
			Paint.layer(canvas, p.base + 3000)
			if folded then
				self:_drawTitle(p)
			else
				self:_drawBars(p)
				self:_drawProfile(p)
			end
			Paint.layer(canvas, p.base + 4000)
			self:_group(p, "border")
			self:_anim(self, "foldBorder", if folded then 1 else 0, Anim.FOLD, true)
			canvas.easing = "fold"
			Paint.border(canvas, rect.x, rect.y, rect.w, h, theme.line)
			canvas.easing = "out"
			if not self.docked and not folded then
				self:_drawGrip(p)
			end
			if popup then
				Paint.layer(canvas, p.base + 5000)
				self:_scope(p, "popup")
				self:_drawPopup(p)
			end

			local ghosts = self.popupGhosts
			for index = #ghosts, 1, -1 do
				local ghost = ghosts[index]
				local gone = ghost.rect
				if folded or runtime.now >= ghost.ends then
					table.remove(ghosts, index)
					continue
				end
				runtime:wake(ghost.ends)
				if popup == nil then
					runtime:addShield(gone.x, gone.y, gone.w, gone.h)
					runtime:addRegion("popup", gone.x, gone.y, gone.w, gone.h, self, nil, 0)
				else
					local left, top = math.max(gone.x, popup.x), math.max(gone.y, popup.y)
					local right = math.min(gone.x + gone.w, popup.x + popup.w)
					local bottom = math.min(gone.y + gone.h, popup.y + popup.h)
					if left >= right or top >= bottom then
						runtime:addShield(gone.x, gone.y, gone.w, gone.h)
					else

						local function shield(x: number, y: number, w: number, h: number): ()
							if w > 0 and h > 0 then
								runtime:addShield(x, y, w, h)
							end
						end
						shield(gone.x, gone.y, gone.w, top - gone.y)
						shield(gone.x, bottom, gone.w, gone.y + gone.h - bottom)
						shield(gone.x, top, left - gone.x, bottom - top)
						shield(right, top, gone.x + gone.w - right, bottom - top)
					end
				end
			end
		end)
		canvas.scope = nil
		canvas.minTween = 0
		self:_sendHighlight(popup)
		if not ok then
			error(err, 0)
		end
	end

	function Window._disarm(self: Window): ()
		local armed = self.armed
		if armed then
			self.armed = nil
			local button = armed.button
			if button then
				button.armedAt = nil
			end
			markDirty(self)
		end
	end

	function Window._slideRows(self: Window, page: Page?): ()
		if page then
			page.layoutDirty = true
		end
		local current = self:_currentPage()
		if current then
			current.layoutDirty = true
		end
		self.slideRows = not self.settings.reduceMotion
		markDirty(self)
	end

	function Window._setPicking(self: Window, control: Control?, slide: boolean?): ()
		local open = self.picking
		if open == control or (open and control and rawequal(open, control)) then
			return
		end
		local runtime = self.runtime
		if open then

			local editing = runtime.editing
			if
				editing
				and rawequal(editing.control, open)
				and (editing.mode == "channel" or editing.mode == "hex")
			then
				runtime:finishEdit(true)
			end
			local drag = runtime.drag
			if
				drag
				and rawequal(drag.control, open)
				and (drag.kind == "area" or drag.kind == "hue")
			then
				runtime.drag = nil
			end
		end
		self.picking = control
		self.colorGeometry = nil
		if slide == false then
			local page = self:_currentPage()
			if page then
				page.layoutDirty = true
			end
			if open then
				open.section.page.layoutDirty = true
			end
			markDirty(self)
		else
			self:_slideRows(if open then open.section.page else nil)
		end
		if control == nil then
			return
		end
		control.section.page.layoutDirty = true

		self.reveal = control
		self.revealUntil = runtime.now + Anim.FOLD + 0.5
	end

	function Window._setTip(self: Window, control: Control?, slide: boolean?): ()
		local open = self.tip
		if open == control or (open and control and rawequal(open, control)) then
			return
		end
		self.tip = control
		if slide == false then
			local page = self:_currentPage()
			if page then
				page.layoutDirty = true
			end
			markDirty(self)
		else
			self:_slideRows(if open then open.section.page else nil)
		end
		if control then
			control.section.page.layoutDirty = true
		end
	end

	function Window._stopRows(
		self: Window,
		inside: (control: Control?) -> boolean,
		keepNumber: boolean
	): ()
		local runtime = self.runtime
		local editing = runtime.editing
		if editing and inside(editing.control) then
			runtime:finishEdit(keepNumber and editing.mode ~= "text" and editing.mode ~= "code")
		end
		if inside(runtime.capturing) then
			runtime:endCapture()
		end
		local drag = runtime.drag
		if drag and inside(drag.control) then
			runtime.drag = nil
		end
		if inside(self.picking) then
			self:_setPicking(nil, false)
		end
		local popup = self.popup
		if popup and inside(popup.control) then
			self:_closePopup()
		end
	end

	function Window._foldSection(self: Window, section: Section): ()
		local runtime = self.runtime
		if section.collapsed then
			local function inside(control: Control?): boolean
				return control ~= nil and rawequal(control.section, section)
			end
			self:_stopRows(inside, true)
			if inside(self.tip) then
				self:_setTip(nil, false)
			end
		end
		if not self.settings.reduceMotion then
			self.slideRows = true
			if section.collapsed then
				self.foldingRows = true
			else
				local fadeUntil = runtime.now + Anim.FOLD + Anim.OPEN
				for _, control in section.controls do
					self.appearing[control] = fadeUntil
				end
			end
		end
		relayout(section.page, true)
	end

	function Window._keyPress(self: Window, control: Control): ()
		if self.destroyed or control.destroyed or not control.enabled or not control.visible then
			return
		end
		local runtime = self.runtime
		local states = runtime.anims[control]
		local hover = states and states.hover
		local shown = self.opened
			and not (self.minimized and not self.docked)
			and hover ~= nil
			and hover.seen >= runtime.builds
		if control.kind == "keybind" then

			if shown and not self.settings.reduceMotion then
				runtime:pulse(control, "press")
				runtime:pulse(control, "chip")
			end
			local onPress = control.pressCallback
			if onPress then
				spawnCallback(controlPath(control), onPress)
				if not shown then
					local cards: any = runtime
					cards:notify(self, control.text)
				end
			end
			return
		end
		self:_activate(control, false)
		if shown then
			if not self.settings.reduceMotion then
				runtime:pulse(control, "chip")
			end
			return
		end

		local after = runtime.anims[control]
		local flashed = after and after.press
		if flashed then
			flashed.flash = 0
		end
		local text = control.text
		local toggle = control.toggle
		local button = control.button
		if toggle then
			text = `{text}: {if toggle.on then "On" else "Off"}`
		elseif button and button.armedAt and button.confirm then
			text = `{text}: {button.confirm}`
		end
		local cards: any = runtime
		cards:notify(self, text)
	end

	function Window._closePopup(self: Window): ()
		local popup = self.popup
		if popup and not popup.closing then
			popup.closing = true
			local editing = self.runtime.editing
			if editing and editing.mode == "filter" and rawequal(editing.window, self) then
				self.runtime:finishEdit(false)
			end

			if not self.settings.reduceMotion then
				table.insert(self.popupGhosts, {
					rect = { x = popup.x, y = popup.y, w = popup.w, h = popup.h },
					ends = os.clock() + Anim.CLOSE,
				})
			end
			self.popup = nil
			markDirty(self)
		end
	end

	function Window._leave(self: Window): ()
		local runtime = self.runtime
		local editing = runtime.editing
		if editing and rawequal(editing.window, self) then
			runtime:finishEdit(editing.mode ~= "text" and editing.mode ~= "code")
		end
		local capturing = runtime.capturing
		if capturing and rawequal(capturing.section.page.window, self) then
			runtime:endCapture()
		end
		local drag = runtime.drag
		if
			drag
			and rawequal(drag.window, self)
			and (drag.kind == "slider" or drag.kind == "area" or drag.kind == "hue")
		then
			runtime.drag = nil
		end
		self:_disarm()
		self:_closePopup()
		self:_setPicking(nil, false)
		self:_setTip(nil, false)
	end

	function Window._fadePage(self: Window): ()
		self.pageEnter = true
		markDirty(self)
	end

	function Window._tabCount(self: Window): number
		return if self.settingsTab then #self.tabs - 1 else #self.tabs
	end

	function Window._setTab(self: Window, index: number): ()
		local count = #self.tabs
		if count == 0 then
			return
		end
		index = math.clamp(index, 1, count)
		if index == self.tabIndex and #self.stack == 0 then
			return
		end
		self:_leave()
		self.search = nil
		if index <= self:_tabCount() then
			self.lastTab = index
		end
		self.tabIndex = index
		table.clear(self.stack)
		self.pageOffset = 1
		self:_fadePage()
	end

	function Window._toggleSettings(self: Window): ()
		local settingsTab = self.settingsTab
		if settingsTab == nil then
			return
		end
		local index = table.find(self.tabs, settingsTab)
		if index == nil then
			return
		end
		if self.tabIndex == index and self.search == nil then
			self:_setTab(math.clamp(self.lastTab, 1, math.max(1, self:_tabCount())))
		else
			self:_setTab(index)
		end
	end

	function Window._setPage(self: Window, index: number): ()
		local tab = self:_currentTab()
		if tab == nil or #tab.pages == 0 then
			return
		end
		index = math.clamp(index, 1, #tab.pages)
		if index == tab.pageIndex and #self.stack == 0 then
			return
		end
		self:_leave()
		self.search = nil
		tab.pageIndex = index
		table.clear(self.stack)
		self:_fadePage()
	end

	function Window._openSubmenu(self: Window, page: Page): ()
		if page.destroyed then
			return
		end
		self:_leave()
		table.insert(self.stack, page)
		self:_fadePage()
	end

	local function newVirtualControl(section: Section, kind: string, text: string): Control
		local control = setmetatable({} :: ControlFields, Control)
		control.section = section
		control.kind = kind
		control.text = text
		control.enabled = true
		control.visible = true
		control.listeners = {}
		control.destroyed = false
		return control
	end

	local function newVirtualSection(page: Page, name: string?): Section
		local section = setmetatable({} :: SectionFields, Section)
		section.page = page
		section.name = name
		section.controls = {}
		section.visible = true
		section.collapsible = false
		section.collapsed = false
		section.foldedAtStart = false
		section.headerId = 0
		section.destroyed = false
		table.insert(page.sections, section)
		return section
	end

	local function matches(text: string?, needle: string): boolean
		return text ~= nil and string.find(string.lower(text), needle, 1, true) ~= nil
	end

	local function gridMatches(control: Control, needle: string): boolean
		local grid = control.grid
		if grid == nil then
			return false
		end
		for _, card in grid.cards do
			if matches(card.title, needle) then
				return true
			end
		end
		return false
	end

	function Window._refreshSearch(self: Window, keepScroll: boolean?): ()
		local search = self.search
		if search == nil then
			return
		end
		search.stale = false
		local page = search.page
		table.clear(page.sections)
		if not keepScroll then
			page.scroll = 0
			page.scrollTarget = 0
		end
		page.layoutDirty = true

		local used: { [string]: boolean } = {}
		local function reuse(key: string, name: string?): Section
			local kept: Section? = if used[key] then nil else search.sections[key]
			if kept then
				kept.name = name
				kept.visible = true
				table.clear(kept.controls)
				table.insert(page.sections, kept)
				used[key] = true
				return kept
			end
			local made = newVirtualSection(page, name)
			if not used[key] then
				search.sections[key] = made
			end
			used[key] = true
			return made
		end
		local needle = string.lower((string.gsub(search.text, "^%s+", "")))
		if needle == "" then
			local hint = reuse("\0hint", nil)
			table.insert(
				hint.controls,
				newVirtualControl(hint, "label", "Type to search every tab and page.")
			)
			search.shown = {}
			markDirty(self)
			return
		end
		local found = 0
		local listed: { [Control]: boolean } = {}
		local visited: { [Page]: boolean } = {}
		local pagesSection: Section? = nil
		local function walk(current: Page, path: string): ()
			if found >= 150 or visited[current] then
				return
			end
			visited[current] = true
			if matches(current.title, needle) and path ~= "" then
				local section: Section = pagesSection or reuse("\0pages", "Pages")
				pagesSection = section

				local row: Control = search.rows[current] or newVirtualControl(section, "goto", path)
				search.rows[current] = row
				row.section = section
				row.text = path
				row.target = current
				table.insert(section.controls, row)
				found += 1
			end
			local results: Section? = nil
			for _, section in current.sections do
				if section.destroyed or not section.visible then
					continue
				end
				for _, control in section.controls do
					if
						control.destroyed
						or not control.visible
						or control.kind == "label"
						or control.kind == "separator"
					then
						continue
					end
					if
						found < 150
						and not listed[control]
						and (
							matches(control.text, needle)
							or matches(section.name, needle)
							or gridMatches(control, needle)
						)
					then
						listed[control] = true
						local into: Section = results or reuse(`path:{path}`, path)
						results = into
						table.insert(into.controls, control)
						found += 1
					end
					local submenu = control.submenu
					if submenu and not submenu.destroyed then
						walk(submenu, `{path} / {submenu.title}`)
					end
				end
			end
		end
		for _, tab in self.tabs do
			if tab.destroyed then
				continue
			end
			for _, tabPage in tab.pages do
				local path = if #tab.pages >= 2 then `{tab.name} / {tabPage.title}` else tab.name
				walk(tabPage, path)
			end
		end
		if found == 0 then
			local none = reuse("\0none", nil)
			table.insert(
				none.controls,
				newVirtualControl(none, "label", `Nothing matches "{search.text}".`)
			)
		end

		local shown: { [Control]: boolean } = {}
		local fades = not self.settings.reduceMotion
		for _, section in page.sections do
			local panel = PANEL_KEYS[section]
			local spot = if panel then self.rowSpots[panel] else nil
			local drawn = spot ~= nil and spot.build >= self.runtime.builds - 1
			for _, control in section.controls do
				shown[control] = true
				if fades and drawn and control.kind ~= "label" and not search.shown[control] then
					self.appearing[control] = self.runtime.now + Anim.FOLD + Anim.OPEN
				end
			end
		end
		search.shown = shown
		markDirty(self)
	end

	function Window._searchTyped(self: Window, text: string): ()
		local search = self.search
		if search then
			search.text = text
			self:_refreshSearch()
		end
	end

	function Window._openSearch(self: Window): ()
		if self.search then
			self.runtime:beginTyping(self, "search", self.search.text, nil)
			return
		end
		self:_leave()
		local page = newPage(self, nil, "Search", nil)
		self.search = { text = "", page = page, stale = false, rows = {}, sections = {}, shown = {} }
		self:_refreshSearch()
		self:_fadePage()
		self.runtime:beginTyping(self, "search", "", nil)
	end

	function Window._closeSearch(self: Window): ()
		if self.search == nil then
			return
		end
		local editing = self.runtime.editing
		if editing and editing.mode == "search" and rawequal(editing.window, self) then
			self.runtime:finishEdit(false)
		end
		self:_closePopup()
		self.search = nil
		self:_fadePage()
	end

	function Window._goTo(self: Window, page: Page): ()
		if page.destroyed then
			return
		end
		local chain: { Page } = {}
		local root = page
		while root.owner do
			table.insert(chain, 1, root)
			root = root.owner.section.page
		end
		local tab = root.tab
		if tab == nil then
			return
		end
		local tabIndex = table.find(self.tabs, tab)
		local pageIndex = table.find(tab.pages, root)
		if tabIndex == nil or pageIndex == nil then
			return
		end
		self:_closeSearch()
		self:_leave()
		self.tabIndex = tabIndex
		tab.pageIndex = pageIndex
		self.stack = chain
		self:_fadePage()
	end

	function Window._back(self: Window): boolean
		if self.popup and not self.popup.closing then
			self:_closePopup()
			return true
		end
		if self.search then
			self:_closeSearch()
			return true
		end
		if #self.stack > 0 then
			self:_leave()
			table.remove(self.stack)
			self:_fadePage()
			return true
		end
		return false
	end

	function Window.isOpen(self: Window): boolean
		return self.opened
	end

	function Window.open(self: Window): ()
		if self.destroyed or self.opened then
			return
		end
		self.opened = true
		self.runtime:focus(self)
		self.runtime:bindNavigation()
		markDirty(self)
	end

	function Window.close(self: Window): ()
		if self.destroyed or not self.opened then
			return
		end
		self:_leave()
		self.popup = nil
		self.opened = false
		self.runtime:bindNavigation()
		markDirty(self)
	end

	function Window.toggle(self: Window): ()
		if self.opened then
			self:close()
		else
			self:open()
		end
	end

	function Window._setSlider(self: Window, control: Control, value: number): ()
		local slider = control.slider
		if slider == nil then
			return
		end
		local snapped = snapSlider(slider, value)
		if snapped ~= slider.value then
			slider.value = snapped
			control:_fire(snapped)
			markDirty(self)
		end
	end

	function Window._setRangeValue(self: Window, control: Control, index: number, value: number): ()
		local slider = control.slider
		local high = slider and slider.high
		if slider == nil or high == nil then
			return
		end
		local snapped = snapSlider(slider, value)
		local low = slider.value
		if index == 1 then
			low = math.min(snapped, high)
		else
			high = math.max(snapped, low)
		end
		if low ~= slider.value or high ~= slider.high then
			slider.value = low
			slider.high = high
			control:_fire(low, high)
			markDirty(self)
		end
	end

	function Window._pickChoice(self: Window, control: Control, index: number): ()
		local dropdown = control.dropdown
		if dropdown == nil then
			return
		end
		local choice = dropdown.choices[index]
		if choice == nil then
			return
		end

		dropdown.index = index
		control:_fire(choice.value, choice.text)

		control.section.page.layoutDirty = true
		markDirty(self)
	end

	function Window._toggleChoice(self: Window, control: Control, index: number): ()
		local dropdown = control.dropdown
		local choice = dropdown and dropdown.choices[index]
		if dropdown == nil or choice == nil then
			return
		end
		if dropdown.selected[choice.value] then
			dropdown.selected[choice.value] = nil
		elseif dropdown.limit and #dropdown.picks >= dropdown.limit then
			control:flash(nil, "error")
			return
		else
			dropdown.selected[choice.value] = true
		end
		refreshPicks(dropdown)
		control:_fire(pickedLists(dropdown))
		markDirty(self)
	end

	function Window._clearChoices(self: Window): ()
		local popup = self.popup
		local control = popup and popup.control
		local dropdown = control and control.dropdown
		if control and dropdown and dropdown.multi and #dropdown.picks > 0 then
			dropdown.selected = {}
			refreshPicks(dropdown)
			control:_fire(pickedLists(dropdown))
			markDirty(self)
		end
	end

	local function filterChoices(choices: { string }, filter: string): { number }
		local shown: { number } = {}
		local needle = string.lower(filter)
		for index, text in choices do
			if needle == "" or string.find(string.lower(text), needle, 1, true) then
				table.insert(shown, index)
			end
		end
		return shown
	end

	function Window._popupSpan(
		self: Window,
		choices: { string },
		fieldW: number,
		anchor: number,
		emptyText: string?
	): (number, number)
		local metrics = self.metrics
		local measure = self.runtime.measure
		local font = fontFor("regular", metrics.text)
		local widest = if #choices == 0 and emptyText
			then measure:width(emptyText, metrics.text, font)
			else 0
		for _, text in choices do
			widest = math.max(widest, measure:width(text, metrics.text, font))
		end
		local safe = self.runtime.safe
		local left = math.ceil(safe.x) + Config.POPUP_EDGE
		local right = math.floor(safe.x + safe.w) - Config.POPUP_EDGE
		local width = math.max(
			fieldW,
			if metrics.touch then 200 else 150,
			math.ceil(widest) + Config.POPUP_ROW_SPARE
		)
		width = math.min(width, right - left)
		return width, math.clamp(math.round(anchor) - width, left, math.max(left, right - width))
	end

	function Window._popupFooter(self: Window): number
		local small = self.metrics.small
		return (math.ceil(self.runtime.measure:height(small, fontFor("regular", small))) + 2) * 2 + 10
	end

	function Window._fitPopup(self: Window, popup: Popup): ()
		local metrics = self.metrics
		local rowH = metrics.popupRow
		local safe = self.runtime.safe
		local control = popup.control
		local dropdown = control and control.dropdown
		popup.screen = safe
		popup.listTop = (if popup.searchable then rowH else 0)
			+ (if dropdown and dropdown.multi then rowH else 0)
		if popup.footer > 0 then
			popup.footer = self:_popupFooter()
		end
		if popup.fieldW and popup.anchor then
			popup.w, popup.x = self:_popupSpan(
				popup.choices,
				popup.fieldW,
				popup.anchor,
				if dropdown then dropdown.emptyText else nil
			)
		end
		local spare = 2 + popup.listTop + popup.footer
		local roomBelow = math.floor((safe.y + safe.h - 4 - popup.fieldBottom - spare) / rowH)
		local roomAbove = math.floor((popup.fieldTop - safe.y - spare) / rowH)
		local wanted = math.max(1, math.min(#popup.choices, metrics.popupMax))
		local room = if popup.upward then roomAbove else roomBelow
		local other = if popup.upward then roomBelow else roomAbove
		if wanted > room and other > room then
			popup.upward = not popup.upward
			room = other
		end
		popup.room = math.max(1, room)
		popup.fullRows = math.max(1, math.min(wanted, popup.room))
		local rows = math.clamp(#popup.shown, 1, popup.fullRows)
		popup.rows = rows
		popup.scroll = math.clamp(popup.scroll, 0, math.max(0, #popup.shown - rows))
		popup.h = rows * rowH + popup.listTop + popup.footer + 2
		if popup.upward then
			popup.bottom = popup.fieldTop
			popup.y = math.max(safe.y, popup.bottom - popup.h)
		else
			popup.y = popup.fieldBottom
			popup.bottom = popup.y + popup.h
		end
		markDirty(self)
	end

	function Window._followField(
		self: Window,
		popup: Popup,
		fieldY: number,
		fieldH: number,
		fieldW: number,
		right: number
	): ()
		local runtime = self.runtime
		popup.drawnAt = runtime.builds
		local top = fieldY - 3
		if
			top == popup.fieldTop
			and right == popup.anchor
			and fieldW == popup.fieldW
			and rawequal(popup.screen, runtime.safe)
		then
			return
		end
		popup.fieldTop = top
		popup.fieldBottom = top + fieldH + 6
		popup.anchor = right
		popup.fieldW = fieldW
		popup.followed = true
		self:_fitPopup(popup)
	end

	function Window._openDropdown(self: Window, control: Control): ()
		local dropdown = control.dropdown
		local page = self:_currentPage()
		if dropdown == nil or page == nil then
			return
		end
		local content = self:_content()
		local layout = self:_layout(page, content.w)
		local found: LayoutItem? = nil
		for _, item in layout.items do
			if item.control and rawequal(item.control, control) then
				found = item
				break
			end
		end
		if found == nil then
			return
		end
		self:_closePopup()
		self.popup = nil
		local metrics = self.metrics
		local rowH = metrics.popupRow
		local rowY = content.y + found.y - math.round(page.scroll)
		local right = content.x + found.x + found.w - metrics.pad

		local fieldW = math.clamp(math.floor(found.w * 0.5), 96, if metrics.touch then 240 else 200)
		local choices: { string } = {}
		local described = false
		for _, choice in dropdown.choices do
			table.insert(choices, choice.text)
			if choice.description then
				described = true
			end
		end
		local width, left = self:_popupSpan(choices, fieldW, right, dropdown.emptyText)
		local searchable = dropdown.search
		local listTop = (if searchable then rowH else 0) + (if dropdown.multi then rowH else 0)

		local footer = if described then self:_popupFooter() else 0

		local fieldH = metrics.field
		local lineH = found.h - (found.tipH or 0) - (found.panelH or 0)
		local fieldTop = math.round(rowY + lineH / 2 - fieldH / 2) - 3
		local fieldBottom = fieldTop + fieldH + 6
		local safe = self.runtime.safe
		local below = safe.y + safe.h - 4 - fieldBottom
		local above = fieldTop - safe.y
		local fit = math.floor((math.max(below, above) - 2 - listTop - footer) / rowH)

		local rows = math.max(1, math.min(#choices, metrics.popupMax, fit))
		local height = rows * rowH + listTop + footer + 2
		local y = fieldBottom
		local upward = y + height > safe.y + safe.h - 4
		if upward then
			y = fieldTop - height
		end
		y = math.max(safe.y, y)
		local current = dropdown.index
		self.popup = {
			kind = "dropdown",
			window = self,
			control = control,
			choices = choices,
			shown = filterChoices(choices, ""),
			filter = "",
			searchable = searchable,
			rows = rows,
			listTop = listTop,
			current = current,
			highlight = current,
			scroll = math.clamp(current - rows, 0, math.max(0, #choices - rows)),
			x = left,
			y = y,
			w = width,
			h = height,
			fieldW = fieldW,
			anchor = right,
			screen = safe,
			keys = {},
			fullRows = rows,
			bottom = y + height,
			upward = upward,
			closing = false,
			room = math.max(
				1,
				math.floor(((if upward then above else below) - 2 - listTop - footer) / rowH)
			),
			fieldTop = fieldTop,
			fieldBottom = fieldBottom,
			footer = footer,
			hovered = nil,
		}
		markDirty(self)
	end

	function Window._refreshPopup(self: Window, control: Control): ()
		local popup = self.popup
		local dropdown = control.dropdown
		if
			popup == nil
			or popup.closing
			or dropdown == nil
			or popup.control == nil
			or not rawequal(popup.control, control)
		then
			return
		end
		local choices: { string } = {}
		local described = false
		for _, choice in dropdown.choices do
			table.insert(choices, choice.text)
			if choice.description then
				described = true
			end
		end
		popup.choices = choices
		popup.shown = filterChoices(choices, popup.filter)
		popup.current = dropdown.index
		if described and popup.footer == 0 then
			popup.footer = self:_popupFooter()
		elseif not described then
			popup.footer = 0
		end
		self:_fitPopup(popup)
	end

	function Window._openPagesMenu(self: Window): ()
		local tab = self:_currentTab()
		if tab == nil then
			return
		end
		local metrics = self.metrics
		local rect = self.rect
		local choices: { string } = {}
		for _, page in tab.pages do
			table.insert(choices, page.title)
		end
		local fieldBottom = rect.y + metrics.title + metrics.tabs + metrics.pages - 8
		local safe = self.runtime.safe
		local room = math.floor((safe.y + safe.h - 4 - fieldBottom - 2) / metrics.popupRow)
		local rows = math.max(1, math.min(#choices, metrics.popupMax, room))
		self.popup = {
			kind = "pages",
			window = self,
			control = nil,
			choices = choices,
			shown = filterChoices(choices, ""),
			filter = "",
			searchable = false,
			rows = rows,
			listTop = 0,
			current = tab.pageIndex,
			highlight = tab.pageIndex,
			scroll = math.clamp(tab.pageIndex - rows, 0, math.max(0, #choices - rows)),
			x = rect.x + 1 + metrics.pad,
			y = fieldBottom,
			w = rect.w - 2 - metrics.pad * 2,
			h = rows * metrics.popupRow + 2,
			keys = {},
			fullRows = rows,
			bottom = fieldBottom + rows * metrics.popupRow + 2,
			upward = false,
			closing = false,
			room = rows,
			fieldTop = fieldBottom,
			fieldBottom = fieldBottom,
			footer = 0,
			hovered = nil,
			screen = safe,
		}
		markDirty(self)
	end

	function Window._filterTyped(self: Window, text: string): ()
		local popup = self.popup
		if popup == nil or not popup.searchable then
			return
		end
		popup.filter = text
		popup.shown = filterChoices(popup.choices, text)
		popup.scroll = 0

		local rows = math.clamp(#popup.shown, 1, popup.fullRows)
		popup.rows = rows
		popup.h = rows * self.metrics.popupRow + popup.listTop + popup.footer + 2
		if popup.upward then
			popup.y = popup.bottom - popup.h
		end
		markDirty(self)
	end

	function Window._popupPick(self: Window, index: number): ()
		local popup = self.popup
		if popup == nil then
			return
		end
		local owner = popup.control
		local list = owner and owner.dropdown
		if owner and list and list.multi then
			if not owner.destroyed then
				self:_toggleChoice(owner, index)
			end
			return
		end
		self:_closePopup()
		if popup.kind == "pages" then
			self:_setPage(index)
			return
		end
		local control = popup.control
		if control and not control.destroyed then
			self:_pickChoice(control, index)
		end
	end

	function Window._activate(self: Window, control: Control, pointer: boolean): ()
		if not control.enabled or control.destroyed then
			return
		end
		local busyButton = control.button
		if busyButton and busyButton.running then
			return
		end
		local runtime = self.runtime
		if not self.settings.reduceMotion then
			control.rippleX = if pointer then runtime.pressX else nil
			runtime:pulse(control, "press")
		end
		local kind = control.kind
		if kind == "toggle" then
			local toggle = control.toggle
			if toggle then
				toggle.on = not toggle.on
				self.fillsMoving = true
				control:_fire(toggle.on)
			end
		elseif kind == "button" then
			local button = control.button

			local function fire(): ()
				if button == nil or not (button.busy or button.done) then
					control:_fire()
					return
				end
				local path = controlPath(control)
				local callback = control.callback
				if button.busy then
					button.running = true
				end
				spawnCallback(path, function()
					local ok = true
					if callback then
						local result = table.pack(xpcall(callback, traceback))
						ok = result[1] == true
						if not ok then
							report(`{path}: {result[2]}`)
						end
					end
					button.running = false
					if ok and button.done then
						control:flash(button.done)
					end
					markDirty(self)
				end)
			end
			if button and button.confirm then
				local armedAt = button.armedAt
				if armedAt and runtime.now - armedAt < Config.CONFIRM_TIME then
					self:_disarm()
					fire()
				else
					self:_disarm()
					button.armedAt = runtime.now
					self.armed = control
					runtime:wake(runtime.now + Config.CONFIRM_TIME)
				end
			else
				fire()
			end
		elseif kind == "dropdown" then
			local popup = self.popup
			if popup and popup.control and rawequal(popup.control, control) and not popup.closing then
				self:_closePopup()
			else
				self:_openDropdown(control)
			end
		elseif kind == "color" then

			local open = self.picking ~= nil and rawequal(self.picking, control)
			self:_closePopup()
			self:_setPicking(if open then nil else control)
		elseif kind == "input" then
			local input = control.input
			if input then
				runtime:beginTyping(
					self,
					if input.paste then "code" else "text",
					input.value,
					control,
					nil,
					input.paste
				)
			end
		elseif kind == "keybind" then
			runtime:beginCapture(self, control)
		elseif kind == "submenu" then
			local page = control.submenu
			if page and self.search then
				self:_goTo(page)
			elseif page then
				self:_openSubmenu(page)
			end
		elseif kind == "goto" then
			local page = control.target
			if page then
				self:_goTo(page)
			end
		elseif kind == "slider" and not pointer then
			runtime:beginEdit(self, control)
		end
		markDirty(self)
	end

	function Window._sliderFromPoint(self: Window, control: Control, x: number): ()
		local slider = control.slider
		local bar = self.sliderBars[control]
		if slider == nil or bar == nil or bar.w <= 0 then
			return
		end
		local ratio = math.clamp((x - bar.x) / bar.w, 0, 1)
		local value = slider.min + (slider.max - slider.min) * ratio
		if slider.high == nil then
			self:_setSlider(control, value)
			return
		end
		local drag = self.runtime.drag
		if drag and rawequal(drag.control, control) and drag.index ~= 0 then
			self:_setRangeValue(control, drag.index, value)
		end
	end

	function Window._pickHandle(self: Window, control: Control, x: number): (number, boolean)
		local slider = control.slider
		local high = slider and slider.high
		local bar = self.sliderBars[control]
		if slider == nil or high == nil or bar == nil then
			return 0, false
		end
		local span = slider.max - slider.min
		local lowX = bar.x + bar.w * (slider.value - slider.min) / span
		local highX = bar.x + bar.w * (high - slider.min) / span
		local touch = self.metrics.touch
		local reach = if touch then 12 else 6
		if highX - lowX < (if touch then 7 else 4) then
			if x < lowX - reach then
				return 1, false
			elseif x > highX + reach then
				return 2, false
			elseif high >= snapSlider(slider, slider.max) then
				return 1, true
			elseif slider.value <= snapSlider(slider, slider.min) then
				return 2, true
			end
			return 0, true
		end
		local toLow, toHigh = math.abs(x - lowX), math.abs(x - highX)
		return if toLow <= toHigh then 1 else 2, math.min(toLow, toHigh) <= reach
	end

	function Window._settleHandle(self: Window, drag: Drag, point: Vector2): ()
		local control = drag.control
		local slider = control and control.slider
		if drag.index == 0 and slider and slider.high then
			local moved = point.X - drag.startPoint.X
			if math.abs(moved) >= 3 then
				drag.index = if moved < 0 then 1 else 2
			end
		end
	end

	function Window._press(self: Window, region: Region, point: Vector2, secondary: boolean): ()
		local runtime = self.runtime
		runtime.pressX = point.X
		runtime:focus(self)
		local kind = region.kind
		if kind == "watermark" then
			self:open()
			return
		end
		local popup = self.popup
		local onPopup = kind == "popupItem"
			or kind == "popup"
			or kind == "popupSearch"
			or kind == "popupClear"
		if popup and not popup.closing and not onPopup then
			self:_closePopup()
			return
		end
		if secondary then
			self:_back()
			return
		end
		local control = region.control
		if
			control
			and not control.enabled
			and (kind == "row" or kind == "slider" or kind == "sliderValue" or kind == "card")
		then

			if self:_tipText(control) then
				self:_setTip(control)
			end
			return
		end
		if kind == "search" then
			if self.search then
				self:_closeSearch()
			else
				self:_openSearch()
			end
		elseif kind == "searchField" then
			self:_openSearch()
		elseif kind == "searchClose" then
			self:_closeSearch()
		elseif control and (kind == "colorArea" or kind == "colorHue") then
			local part = if kind == "colorArea" then "area" else "hue"
			self:_colorFromPoint(control, part, point)
			runtime:startDrag(part, self, point, control, "")
		elseif kind == "colorPanel" then
			return
		elseif control and kind == "keyChip" then

			runtime:beginCapture(self, control)
			if runtime.capturing then
				runtime.captureLink = true
			end
		elseif control and kind == "colorField" then
			local picker = control.picker
			if picker then
				local color = picker.value
				local values =
					{ math.round(color.R * 255), math.round(color.G * 255), math.round(color.B * 255) }
				local text = if region.index == 4
					then string.lower(color:ToHex())
					else tostring(values[region.index])
				runtime:beginTyping(
					self,
					if region.index == 4 then "hex" else "channel",
					text,
					control,
					region.index
				)
			end
		elseif kind == "popupSearch" then
			local open = self.popup
			if open and open.searchable then
				runtime:beginTyping(self, "filter", open.filter, open.control)
			end
		elseif kind == "close" then
			self:close()
		elseif kind == "settings" then
			self:_toggleSettings()
		elseif kind == "title" then
			runtime:startDrag("move", self, point, nil, "")
		elseif kind == "grip" or kind == "resizeRight" or kind == "resizeBottom" then
			runtime:startDrag("resize", self, point, nil, kind)
		elseif kind == "tab" then
			self:_setTab(region.index)
		elseif kind == "tabPrev" then
			self:_setTab(self.tabIndex - 1)
		elseif kind == "tabNext" then
			self:_setTab(math.min(self.tabIndex + 1, self:_tabCount()))
		elseif kind == "pageTab" then
			self:_setPage(region.index)
		elseif kind == "pageTabPrev" or kind == "pageTabNext" then
			local tab = self:_currentTab()
			if tab then
				self:_setPage(tab.pageIndex + (if kind == "pageTabNext" then 1 else -1))
			end
		elseif kind == "pagesMenu" then
			if popup and popup.kind == "pages" and not popup.closing then
				self:_closePopup()
			else
				self:_openPagesMenu()
			end
		elseif kind == "back" then
			self:_back()
		elseif kind == "popupItem" then
			self:_popupPick(region.index)
		elseif kind == "popupClear" then
			self:_clearChoices()
		elseif kind == "sectionHeader" then
			local section = self.headerSlots[region.index]
			if section and not section.destroyed then
				section:setCollapsed(not section.collapsed)
				local key = section.foldKey
				if key then

					local folded: any = self.settings.folded
					folded[key] = if section.collapsed ~= section.foldedAtStart
						then section.collapsed
						else nil
					self:_queueSave()
				end
			end
		elseif control and control.destroyed then
			return
		elseif control and kind == "slider" then
			runtime:startDrag("slider", self, point, control, "")
			local drag = runtime.drag
			if not (drag and drag.grabbed) then
				self:_sliderFromPoint(control, point.X)
			end
		elseif control and kind == "sliderValue" then
			if control.enabled then
				runtime:beginEdit(self, control, region.index)
			end
		elseif control and kind == "row" then
			self:_activate(control, true)
		elseif control and kind == "card" then
			self:_pickCard(control, region.index)
		end
		markDirty(self)
	end

	function Window._pickCard(self: Window, control: Control, index: number): ()
		local grid = control.grid
		local card = if grid then grid.cards[index] else nil
		if grid == nil or card == nil or not control.enabled or control.destroyed then
			return
		end
		if not self.settings.reduceMotion then
			self.runtime:pulse(cardOwner(grid, card.key), "press")
		end
		control:_fire(card.key, table.clone(card))
		markDirty(self)
	end

	function Window._wheel(self: Window, amount: number, point: Vector2): ()
		self.reveal = nil
		local popup = self.popup
		if
			popup
			and not popup.closing
			and contains({ x = popup.x, y = popup.y, w = popup.w, h = popup.h }, point)
		then

			local steps = self:_wheelRows(amount, true)
			if steps ~= 0 then
				local rows = popup.rows
				popup.scroll = math.clamp(popup.scroll - steps, 0, math.max(0, #popup.shown - rows))
				markDirty(self)
			end
			return
		end
		local page = self:_currentPage()
		if page == nil or self.minimized then
			return
		end
		local whole = self:_wholeRows()
		local rows = self:_wheelRows(amount, whole)
		if rows == 0 then
			return
		end
		local target = page.scrollTarget - rows * self.metrics.row

		if
			popup
			and not popup.closing
			and math.clamp(target, 0, self:_maxScroll(page)) ~= page.scrollTarget
		then
			self:_closePopup()
		end
		if target < 0 and page.scrollTarget <= 0.5 then
			self:_edgeFlash(page, true)
		elseif target > self:_maxScroll(page) and page.scrollTarget >= self:_maxScroll(page) - 0.5 then
			self:_edgeFlash(page, false)
		end
		self:_scrollTo(page, target, false)
	end

	function Window._wheelRows(self: Window, amount: number, whole: boolean): number
		local runtime = self.runtime
		local now = os.clock()
		local stream = now - runtime.wheelAt < 0.03
		runtime.wheelAt = now
		local speed = self.settings.scrollSpeed
		local scale = if speed == "Slow" then 0.5 elseif speed == "Fast" then 1.8 else 1
		local rows = math.sign(amount) * (if stream then 1 / 3 else 1.5) * scale
		if not whole then
			return rows
		end
		local carry = runtime.wheelCarry
		if carry ~= 0 and math.sign(carry) ~= math.sign(rows) then
			carry = 0
		end
		carry += rows
		local steps = if carry > 0 then math.floor(carry) else math.ceil(carry)
		runtime.wheelCarry = carry - steps
		return steps
	end

	function Window._edgeFlash(self: Window, page: Page, top: boolean): ()
		local now = os.clock()
		if now - self.edgeAt < 0.3 then
			return
		end
		self.edgeAt = now
		self.runtime:pulse(page, if top then "edgeTop" else "edgeBottom")
	end

	function Window._dragTo(self: Window, drag: Drag, point: Vector2): ()
		local delta = point - drag.startPoint
		local start = drag.startRect
		local safe = self.runtime.safe
		local rect = self.rect

		local left, right = math.ceil(safe.x), math.floor(safe.x + safe.w)
		local top = math.ceil(math.max(safe.y, self.runtime.inset))
		local bottom = math.floor(safe.y + safe.h)
		if drag.kind == "move" then
			rect.x = math.clamp(math.round(start.x + delta.X), left - rect.w + 80, right - 80)
			rect.y = math.clamp(
				math.round(start.y + delta.Y),
				top,
				math.max(top, bottom - self.metrics.title)
			)
		elseif drag.kind == "resize" then
			local minW = math.min(Config.WINDOW_MIN_W, right - left)
			local minH = math.min(Config.WINDOW_MIN_H, bottom - top)
			if drag.edge ~= "resizeBottom" then
				rect.w = math.clamp(math.round(start.w + delta.X), minW, math.max(minW, right - rect.x))
			end
			if drag.edge ~= "resizeRight" then
				rect.h = math.clamp(math.round(start.h + delta.Y), minH, math.max(minH, bottom - rect.y))
			end
			local page = self:_currentPage()
			if page then
				self:_scrollTo(page, page.scrollTarget, true)
			end
		end
		markDirty(self)
	end

	function Window._animate(self: Window, dt: number): boolean
		local moving = false
		local instant = self.settings.reduceMotion
		local function glide(current: number, target: number, rate: number, epsilon: number): number
			if current == target then
				return target
			end
			if instant then
				moving = true
				return target
			end
			local value = approach(current, target, rate, dt, epsilon)
			moving = true
			return value
		end
		local popup = self.popup
		if popup then
			local control = popup.control
			if control and control.destroyed then
				self.popup = nil
				markDirty(self)
			end
		end
		local page = self:_currentPage()
		if page and page.scroll ~= page.scrollTarget then
			page.scroll =
				glide(page.scroll, page.scrollTarget, Config.SCROLL_RATE, Config.SETTLE_PIXELS)
		end
		local armed = self.armed
		if armed then
			local button = armed.button
			local armedAt = button and button.armedAt
			if
				armedAt == nil
				or self.runtime.now - armedAt >= Config.CONFIRM_TIME
				or armed.destroyed
			then
				self:_disarm()
			end
		end
		return moving
	end

	function Window._scrollFast(self: Window, now: number): boolean
		local fast = self.fastScroll
		local runtime = self.runtime
		if not fast.ok or fast.build ~= runtime.builds or self.destroyed or not self.opened then
			return false
		end
		local page = self:_currentPage()
		local layout = fast.layout
		if
			page == nil
			or layout == nil
			or not rawequal(page, fast.page)
			or page.layoutDirty
			or not rawequal(page.layout, layout)
			or page.keptScroll ~= nil
			or self.reveal ~= nil
			or self.popup ~= nil
			or self.tip ~= nil
			or self.picking ~= nil
			or self.slideRows
		then
			return false
		end
		local scroll = math.round(page.scroll)
		if scroll == page.drawnScroll then
			return true
		end
		if scroll < 0 or scroll > fast.maxScroll then
			return false
		end

		local moved = scroll - fast.scroll
		if math.abs(moved) > fast.over then
			return false
		end
		local strength = math.clamp((fast.maxScroll - scroll) / fast.zone, 0, 1)
		if strength ~= fast.strength then
			return false
		end
		local top, bottom = fast.top, fast.bottom

		if strength > 0 then
			if not fast.fadeFixed then
				return false
			end
			local stripTop = bottom - fast.zone
			local fade = fast.fade
			local items = layout.items
			for _, index in fast.strip do
				local item = items[index]
				local y = top + item.y - scroll
				local from = math.max(stripTop, y + 1)
				local to = math.min(bottom, y + item.h - 1)
				if to > from then
					if not fade[index] or from ~= stripTop or to ~= bottom then
						return false
					end
				elseif fade[index] then
					return false
				end
			end
		end
		local renderer = runtime.renderer
		if fast.barPart <= 0 or fast.maxScroll <= 0 then
			return false
		end
		local barY =
			math.round(top + 2 + (fast.contentH - 4 - fast.barH) * scroll / fast.maxScroll)
		if not renderer.nudge(fast.barKey, fast.barPart, fast.barX, barY) then
			return false
		end
		if not renderer.shiftLane(fast.lane, fast.ox, fast.oy - moved) then
			return false
		end

		self.rowLanes[self.laneSlot].info.oy = fast.oy - moved
		page.drawnScroll = scroll
		page.scrolledAt = now
		self.barFadeAt = now + 0.9
		self.laneShift = moved
		return true
	end

	function Runtime.addRegion(
		self: Runtime,
		kind: string,
		x: number,
		y: number,
		w: number,
		h: number,
		window: Window?,
		control: Control?,
		index: number
	): ()
		if w <= 0 or h <= 0 then
			return
		end
		local count = self.regionCount + 1
		self.regionCount = count
		local region = self.regions[count]
		if region == nil then
			region = {
				kind = kind,
				x = x,
				y = y,
				w = w,
				h = h,
				window = nil,
				control = nil,
				index = 0,
				lane = nil,
				need = 0,
			}
			self.regions[count] = region
		end
		region.kind = kind
		region.x = x
		region.y = y
		region.w = w
		region.h = h
		region.window = window
		region.control = control
		region.index = index
		region.lane = self.laneWindow
		region.need = self.laneNeed
	end

	function Runtime.addShield(self: Runtime, x: number, y: number, w: number, h: number): ()
		local count = self.shieldCount + 1
		self.shieldCount = count
		local rect = self.shields[count]
		if rect == nil then
			rect = { x = 0, y = 0, w = 0, h = 0 }
			self.shields[count] = rect
		end
		rect.x = math.floor(x)
		rect.y = math.floor(y)
		rect.w = math.ceil(w)
		rect.h = math.ceil(h)
	end

	function Runtime.wake(self: Runtime, at: number): ()
		if at < self.wakeAt then
			self.wakeAt = at
		end
	end

	function Runtime.defer(self: Runtime, fn: () -> ()): ()
		table.insert(self.deferred, fn)
	end

	function Runtime._warnOnce(self: Runtime, key: string, message: string): ()
		if not self.warned[key] then
			self.warned[key] = true
			report(message)
		end
	end

	function Runtime._hit(self: Runtime, point: Vector2): Region?
		local regions = self.regions
		for index = self.regionCount, 1, -1 do
			local region = regions[index]

			local lane = region.lane
			local y = point.Y
			if lane then
				local shift = lane.laneShift
				if
					y < lane.laneTop
					or y >= lane.laneBottom
					or (region.need - shift > lane.laneBottom + 0.5 and y >= lane.laneClear)
				then
					continue
				end
				y += shift
			end
			if
				point.X >= region.x
				and point.X < region.x + region.w
				and y >= region.y
				and y < region.y + region.h
			then
				return region
			end
		end
		return nil
	end

	function Runtime.anim(
		self: Runtime,
		owner: any,
		field: string,
		target: number,
		duration: number,
		move: boolean?
	): (number, boolean)
		local states = self.anims[owner]
		if states == nil then
			states = {}
			self.anims[owner] = states
		end
		local state = states[field]
		if state == nil then

			states[field] = { target = target, seen = self.builds, flash = 0 }
			return target, false
		end

		local stale = state.seen < self.builds - 1
		state.seen = self.builds
		if state.target ~= target then
			state.target = target
			if duration > 0 and not stale then
				local canvas = self.canvas
				canvas.tween = math.max(canvas.tween, duration)
				if move and canvas.moveOk then
					canvas.tweenMove = true
				end
				return target, true
			end
		end
		return target, false
	end

	function Runtime.pulse(self: Runtime, owner: any, field: string): ()
		local states = self.anims[owner]
		if states == nil then
			states = {}
			self.anims[owner] = states
		end
		local state = states[field]
		if state == nil then
			state = { target = 0, seen = self.builds, flash = 0 }
			states[field] = state
		end
		state.flash = 1
		self.dirty = true
	end

	function Runtime.flash(self: Runtime, owner: any, field: string, duration: number): (number, number)
		local states = self.anims[owner]
		local state = states and states[field]
		if state == nil or state.flash == 0 then
			return 0, -1
		end
		if state.flash == 1 then
			state.flash = 2
			self:wake(self.now)
			return 1, 0
		end
		state.flash = 0
		return 0, duration
	end

	function Runtime.focus(self: Runtime, window: Window): ()
		local index = table.find(self.windows, window)
		if index and index ~= #self.windows then
			table.remove(self.windows, index)
			table.insert(self.windows, window)
		end
		if not (self.focused and rawequal(self.focused, window)) then
			self.focused = window
			self:bindNavigation()
		end
		self.dirty = true
	end

	function Runtime._freeMouse(self: Runtime): ()
		local freed = self.mouseFreed
		local behavior = UserInputService.MouseBehavior
		if freed == nil then
			if behavior ~= Enum.MouseBehavior.LockCenter then

				if self.iconBefore ~= nil and not UserInputService.MouseIconEnabled then
					UserInputService.MouseIconEnabled = true
				end
				return
			end
			freed = { behavior = behavior, locks = 1 }
			self.mouseFreed = freed
			if self.iconBefore == nil then

				self.iconBefore = UserInputService.MouseIconEnabled
			end
		elseif behavior == Enum.MouseBehavior.LockCenter then
			freed.locks += 1
		elseif freed.locks >= 2 then

			self.mouseFreed = nil
			self.iconBefore = true
			return
		else

			freed.locks = 0
		end
		if behavior ~= Enum.MouseBehavior.Default then
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		end
		if not UserInputService.MouseIconEnabled then
			UserInputService.MouseIconEnabled = true
		end
	end

	function Runtime._restoreMouse(self: Runtime): ()
		local freed = self.mouseFreed
		local iconBefore = self.iconBefore
		self.mouseFreed = nil
		self.iconBefore = nil
		if freed == nil and iconBefore == nil then
			return
		end
		local ok, err = try(function()
			if freed and UserInputService.MouseBehavior == Enum.MouseBehavior.Default then
				UserInputService.MouseBehavior = freed.behavior
			end
			if iconBefore == false and UserInputService.MouseIconEnabled then
				UserInputService.MouseIconEnabled = false
			end
		end)
		if not ok then
			self:_warnOnce("mouseBack", `could not give the mouse back to the game: {err}`)
		end
	end

	function Runtime._holdMouse(self: Runtime, open: boolean): ()
		if open == self.mouseHeld then
			return
		end
		self.mouseHeld = open
		if open then
			local ok, err = try(function()
				RunService:BindToRenderStep(
					self.mouseAction,
					Enum.RenderPriority.Last.Value + 1,
					function()
						local done, problem = try(self._freeMouse, self)
						if not done then
							self:_warnOnce("mouseFree", `could not free the mouse: {problem}`)
						end
					end
				)
			end)
			if not ok then
				self.mouseHeld = false
				self:_warnOnce("mouseBind", `could not free the mouse in first person: {err}`)
			end
			return
		end
		pcall(RunService.UnbindFromRenderStep, RunService, self.mouseAction)
		self:_restoreMouse()
	end

	function Runtime.bindNavigation(self: Runtime): ()
		local open = false
		if not self.destroyed then
			for _, window in self.windows do
				if window.opened and not window.destroyed then
					open = true
					break
				end
			end
		end
		self:_holdMouse(open)
		if open == self.bound then
			return
		end
		if not open then
			self.bound = false
			pcall(ContextActionService.UnbindAction, ContextActionService, self.navAction)
			return
		end

		local ok, err = try(function()
			ContextActionService:BindActionAtPriority(
				self.navAction,
				function(
					_: string,
					_state: Enum.UserInputState,
					_input: InputObject
				): Enum.ContextActionResult?
					local region = self:_hit(UserInputService:GetMouseLocation())
					local window = region and region.window
					if region and window and window.opened and region.kind ~= "watermark" then
						return Enum.ContextActionResult.Sink
					end
					return Enum.ContextActionResult.Pass
				end,
				false,
				Config.NAV_PRIORITY,
				Enum.UserInputType.MouseWheel
			)
		end)
		if not ok then
			self:_warnOnce("bind", `could not keep the wheel from the camera: {err}`)
			return
		end
		self.bound = true
	end

	function Runtime._overVeyra(self: Runtime): boolean
		local region = self:_hit(UserInputService:GetMouseLocation())
		local window = region and region.window
		return region ~= nil and window ~= nil and window.opened and region.kind ~= "watermark"
	end

	local function boundKey(control: Control): Enum.KeyCode?
		local keybind = control.keybind
		if keybind then
			return keybind.key
		end
		return control.linkKey
	end

	function Runtime._pressLinked(self: Runtime, key: Enum.KeyCode): ()
		if self.destroyed or self.editing or self.capturing then
			return
		end
		if os.clock() - self.capturedAt < Config.CAPTURE_GRACE then
			return
		end
		local focused = false
		pcall(function()
			focused = (UserInputService:GetFocusedTextBox() :: any) ~= nil
		end)
		if focused then
			return
		end
		local hits: { Control } = {}
		for control in self.linked do
			if boundKey(control) == key and not control.destroyed then
				table.insert(hits, control)
			end
		end
		for _, control in hits do
			control.section.page.window:_keyPress(control)
		end
		self.dirty = true
	end

	function Runtime._bindLinks(self: Runtime): ()
		local names: { string } = {}
		local keys: { Enum.KeyCode } = {}
		local seen: { [Enum.KeyCode]: boolean } = {}
		if not self.destroyed then
			for control in self.linked do
				local key = boundKey(control)
				if key and not control.destroyed and not seen[key] then
					seen[key] = true
					table.insert(keys, key)
					table.insert(names, key.Name)
				end
			end
		end
		table.sort(names)
		local signature = table.concat(names, ",")
		if signature == self.linkSignature then
			return
		end
		self.linkSignature = signature
		pcall(ContextActionService.UnbindAction, ContextActionService, self.linkAction)
		if #keys == 0 then
			return
		end
		local ok, err = try(function()
			ContextActionService:BindActionAtPriority(
				self.linkAction,
				function(
					_: string,
					state: Enum.UserInputState,
					input: InputObject
				): Enum.ContextActionResult?
					if state == Enum.UserInputState.Begin then
						self:_pressLinked(input.KeyCode)
					end
					if self:_overVeyra() then
						return Enum.ContextActionResult.Sink
					end
					return Enum.ContextActionResult.Pass
				end,
				false,
				Config.NAV_PRIORITY,
				table.unpack(keys)
			)
		end)
		if not ok then
			self.linkSignature = ""
			self:_warnOnce("links", `could not listen for the rows' keys: {err}`)
		end
	end

	function Runtime._typed(self: Runtime, editing: Editing): ()
		local window = editing.window
		if editing.mode == "search" then
			window:_searchTyped(editing.text)
		elseif editing.mode == "filter" then
			window:_filterTyped(editing.text)
		end
		self.dirty = true
	end

	function Runtime._onEditText(self: Runtime, text: string): ()
		local editing = self.editing
		if editing == nil or not editing.box then
			return
		end
		local filtered = filterTyped(editing.mode, text, editing.limit)
		local gui = self.gui
		local box = gui and gui.input
		if filtered ~= text and box then
			local cursor = math.clamp(editing.cursor, 1, #filtered + 1)
			self:defer(function()
				if box.Text ~= filtered then
					box.Text = filtered
					box.CursorPosition = cursor
				end
			end)
		end
		editing.text = filtered
		self:_typed(editing)
	end

	function Runtime._onEditCursor(self: Runtime, cursor: number, selection: number): ()
		local editing = self.editing
		if editing == nil or not editing.box then
			return
		end
		if cursor >= 1 then
			editing.cursor = cursor
		end
		editing.selection = selection
		self.dirty = true
	end

	function Runtime._syncBox(self: Runtime): ()
		local editing = self.editing
		local gui = self.gui
		local box = gui and gui.input
		if editing == nil or not editing.box or box == nil then
			return
		end
		local id = editing.id
		local cursor, selection = editing.cursor, editing.selection
		self:defer(function()
			local now = self.editing
			if now == nil or now.id ~= id then
				return
			end
			if not box:IsFocused() then
				box:CaptureFocus()
			end
			box.CursorPosition = cursor
			box.SelectionStart = selection
		end)
	end

	function Runtime.finishEdit(self: Runtime, commit: boolean): ()
		local editing = self.editing
		if editing == nil then
			return
		end
		self.editing = nil
		self.repeatKey = nil
		self.repeatPad = nil
		local gui = self.gui
		local box = gui and gui.input
		if editing.box and box then
			self:defer(function()
				if box:IsFocused() then
					box:ReleaseFocus()
				end
				box.Visible = false
			end)
		else
			pcall(ContextActionService.UnbindAction, ContextActionService, self.editAction)
		end
		self.dirty = true
		local control = editing.control
		local mode = editing.mode
		if control == nil or control.destroyed or not commit then
			return
		end
		if mode == "channel" or mode == "hex" then
			editing.window:_colorTyped(control, editing.index or 1, editing.text)
			return
		end
		if mode == "text" or mode == "code" then
			local input = control.input
			if input and editing.text ~= input.value then
				input.value = editing.text
				control:_fire(editing.text)
			end
			return
		end
		if mode ~= "number" or editing.text == editing.original then
			return
		end
		local number = tonumber(editing.text)
		if number and isFinite(number) then
			local index = editing.index
			if index then
				editing.window:_setRangeValue(control, index, number)
			else
				editing.window:_setSlider(control, number)
			end
		end
	end

	local function wordStart(text: string, cursor: number): number
		local at = cursor
		local stop = math.max(1, cursor - Config.SHOWN_BYTES)
		while at > stop and not string.match(string.sub(text, at - 1, at - 1), "%w") do
			at -= 1
		end
		while at > stop and string.match(string.sub(text, at - 1, at - 1), "%w") do
			at -= 1
		end
		return at
	end

	local function wordEnd(text: string, cursor: number): number
		local at = cursor
		local count = math.min(#text, cursor + Config.SHOWN_BYTES - 1)
		while at <= count and not string.match(string.sub(text, at, at), "%w") do
			at += 1
		end
		while at <= count and string.match(string.sub(text, at, at), "%w") do
			at += 1
		end
		return at
	end

	function Runtime._edit(
		self: Runtime,
		op: string,
		piece: string?,
		word: boolean?,
		extend: boolean?
	): ()
		local editing = self.editing
		if editing == nil then
			return
		end
		local text = editing.text
		local cursor = math.clamp(editing.cursor, 1, #text + 1)
		local anchor = editing.selection
		local from, to: number? = nil, nil
		if anchor >= 1 and anchor ~= cursor then
			from, to = math.min(anchor, cursor), math.max(anchor, cursor)
		end
		local function replace(a: number, b: number, insert: string): ()
			local candidate = string.sub(text, 1, a - 1) .. insert .. string.sub(text, b)
			if filterTyped(editing.mode, candidate, editing.limit) ~= candidate then
				return
			end
			editing.text = candidate
			editing.cursor = a + #insert
			editing.selection = -1
		end
		local function move(target: number): ()
			if extend then
				if editing.selection < 1 then
					editing.selection = cursor
				end
			else
				editing.selection = -1
			end
			editing.cursor = math.clamp(target, 1, #text + 1)
		end
		if op == "insert" and piece then
			local typed = if editing.mode == "hex" then string.lower(piece) else piece
			if from and to then
				replace(from, to, typed)
			else
				replace(cursor, cursor, typed)
			end
		elseif op == "back" then
			if from and to then
				replace(from, to, "")
			elseif cursor > 1 then
				replace(if word then wordStart(text, cursor) else cursor - 1, cursor, "")
			end
		elseif op == "delete" then
			if from and to then
				replace(from, to, "")
			elseif cursor <= #text then
				replace(cursor, if word then wordEnd(text, cursor) else cursor + 1, "")
			end
		elseif op == "left" then
			if from and not extend and not word then
				move(from)
			else
				move(if word then wordStart(text, cursor) else cursor - 1)
			end
		elseif op == "right" then
			if to and not extend and not word then
				move(to)
			else
				move(if word then wordEnd(text, cursor) else cursor + 1)
			end
		elseif op == "home" then
			move(1)
		elseif op == "end" then
			move(#text + 1)
		elseif op == "all" then
			editing.selection = 1
			editing.cursor = #text + 1
		elseif op == "copy" or op == "cut" then
			local copied = if from and to then string.sub(text, from, to - 1) else text
			if type(setclipboard) == "function" then
				try(function()
					setclipboard(copied)
				end)
			end
			if op == "cut" then
				if from and to then
					replace(from, to, "")
				else
					replace(1, #text + 1, "")
				end
			end
		end
		self:_typed(editing)
	end

	function Runtime._typeKey(self: Runtime, key: Enum.KeyCode, again: boolean?): ()
		local editing = self.editing
		if editing == nil then
			return
		end
		local name = key.Name
		if name == "CapsLock" then
			return
		end
		local ctrl = isKeyDown(Enum.KeyCode.LeftControl) or isKeyDown(Enum.KeyCode.RightControl)
		local shift = isKeyDown(Enum.KeyCode.LeftShift) or isKeyDown(Enum.KeyCode.RightShift)
		local chars = KEY_CHARS[name]
		if
			not again
			and chars == nil
			and resolveKey(editing.window.bindings, key, "always") == "toggle"
		then
			local window = editing.window
			self.capturedAt = os.clock()
			self:finishEdit(true)
			window:toggle()
			return
		end
		if key == Enum.KeyCode.Return or key == Enum.KeyCode.KeypadEnter then
			self:finishEdit(true)
		elseif key == Enum.KeyCode.Escape then
			local window = editing.window
			local mode = editing.mode
			self:finishEdit(false)
			if mode == "search" then
				window:_closeSearch()
			elseif mode == "filter" then
				window:_closePopup()
			end
		elseif key == Enum.KeyCode.Backspace then
			self:_edit("back", nil, ctrl)
		elseif key == Enum.KeyCode.Delete then
			self:_edit("delete", nil, ctrl)
		elseif key == Enum.KeyCode.Left then
			self:_edit("left", nil, ctrl, shift)
		elseif key == Enum.KeyCode.Right then
			self:_edit("right", nil, ctrl, shift)
		elseif key == Enum.KeyCode.Home then
			self:_edit("home", nil, false, shift)
		elseif key == Enum.KeyCode.End then
			self:_edit("end", nil, false, shift)
		elseif ctrl and key == Enum.KeyCode.A then
			self:_edit("all")
		elseif ctrl and key == Enum.KeyCode.C then
			self:_edit("copy")
		elseif ctrl and key == Enum.KeyCode.X then
			self:_edit("cut")
		elseif ctrl then
			return
		elseif chars then
			local upper = shift
			if #name == 1 and self.capsOn then
				upper = not upper
			end
			self:_edit("insert", if upper then chars[2] else chars[1])
		end
	end

	local function repeats(key: Enum.KeyCode): boolean
		return KEY_CHARS[key.Name] ~= nil
			or key == Enum.KeyCode.Backspace
			or key == Enum.KeyCode.Delete
			or key == Enum.KeyCode.Left
			or key == Enum.KeyCode.Right
	end

	function Runtime.beginTyping(
		self: Runtime,
		window: Window,
		mode: string,
		text: string,
		control: Control?,
		index: number?,
		_viaBox: boolean?
	): ()
		if self.editing then
			self:finishEdit(true)
		end
		self.editCounter += 1
		local numbers = mode == "number" or mode == "channel" or mode == "hex"
		local input = control and control.input
		self.editing = {
			id = self.editCounter,
			mode = mode,
			index = index,
			window = window,
			control = control,
			text = text,
			original = text,
			cursor = #text + 1,
			selection = if text ~= "" then 1 else -1,
			pad = false,
			padLayer = if numbers then "digits" else "letters",
			padShift = false,
			view = nil,
			box = false,

			limit = if input and (mode == "text" or mode == "code")
				then input.maxLength
				else typingLimit(mode),
		}
		local editing = self.editing
		self.held = nil
		self.repeatKey = nil
		self.repeatPad = nil
		local gui = self.gui
		local box = gui and gui.input
		if window.typingMode ~= "keys" and box and editing then

			editing.box = true
			local id = editing.id
			local spot = Random.new()
			local position =
				UDim2.fromOffset(-spot:NextInteger(6000, 16000), -spot:NextInteger(6000, 16000))
			local size = UDim2.fromOffset(spot:NextInteger(90, 260), spot:NextInteger(16, 34))
			self:defer(function()
				local now = self.editing
				if now == nil or now.id ~= id then
					return
				end
				box.Position = position
				box.Size = size
				box.Text = text
				box.Visible = true
				box:CaptureFocus()
				box.CursorPosition = #text + 1
				box.SelectionStart = if text ~= "" then 1 else -1
				self.focusId = id
				if not box:IsFocused() then
					self:_warnOnce("focus", "could not focus the text box - typing is off")
					self:finishEdit(false)
				end
			end)
			self.dirty = true
			return
		end

		if editing then
			editing.pad = self.touchDevice
		end
		local ok, err = try(function()
			ContextActionService:BindActionAtPriority(
				self.editAction,
				function(
					_: string,
					state: Enum.UserInputState,
					input: InputObject
				): Enum.ContextActionResult?
					local key = input.KeyCode
					if state == Enum.UserInputState.Begin then
						self:_typeKey(key)
						if self.editing and repeats(key) then
							self.repeatKey = key
							self.repeatAt = os.clock() + Config.TYPE_REPEAT_DELAY
						end
					elseif state == Enum.UserInputState.End and self.repeatKey == key then
						self.repeatKey = nil
					end
					return Enum.ContextActionResult.Sink
				end,
				false,
				Config.CAPTURE_PRIORITY,
				Enum.UserInputType.Keyboard
			)
		end)
		if not ok then
			self:_warnOnce("typing", `could not read the keys for typing: {err}`)
			self.editing = nil
		end
		self.dirty = true
	end

	function Runtime._onFocusLost(self: Runtime, enterPressed: boolean, cause: InputObject?): ()
		local editing = self.editing
		local gui = self.gui
		local box = gui and gui.input
		if box and box:IsFocused() then
			return
		end
		if editing == nil or not editing.box or editing.id ~= self.focusId then
			return
		end
		if not enterPressed and cause then
			local kind = cause.UserInputType
			if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
				local point = if kind == Enum.UserInputType.Touch
					then self:_touchPoint(cause)
					else UserInputService:GetMouseLocation()
				local region = self:_hit(point)
				if self:_inField(region) then
					self:_syncBox()
					return
				end
				local control = editing.control

				if
					kind == Enum.UserInputType.MouseButton1
					and region
					and control
					and editing.mode == "number"
					and region.control ~= nil
					and rawequal(region.control, control)
					and (region.kind == "sliderValue" or region.kind == "row")
				then
					return
				end
			end
		end
		local escaped = (cause ~= nil and cause.KeyCode == Enum.KeyCode.Escape)
			or isKeyDown(Enum.KeyCode.Escape)
		local window, mode = editing.window, editing.mode
		self:finishEdit(enterPressed or not escaped)
		if escaped and not enterPressed then
			if mode == "search" then
				window:_closeSearch()
			elseif mode == "filter" then
				window:_closePopup()
			end
		end
	end

	function Runtime.beginEdit(self: Runtime, window: Window, control: Control, index: number?): ()
		local slider = control.slider
		if slider == nil then
			return
		end
		local high = slider.high
		local which = if high then (if index == 2 then 2 else 1) else nil
		local value = if high and which == 2 then high else slider.value
		self:beginTyping(window, "number", sliderNumber(slider, value), control, which)
	end

	function Runtime._repeatTyping(self: Runtime, now: number): ()
		if self.editing == nil or now < self.repeatAt then
			return
		end
		local key = self.repeatKey
		local pad = self.repeatPad
		if key == nil and pad == nil then
			return
		end
		if key and (not isKeyDown(key) or not self.windowFocused) then
			self.repeatKey = nil
			return
		end
		if key then
			self:_typeKey(key, true)
		elseif pad then
			self:_padPress(pad, true)
		end
		self.repeatAt = math.max(self.repeatAt + Config.TYPE_REPEAT_RATE, now)
	end

	function Runtime._placeCursor(self: Runtime, x: number, extend: boolean): ()
		local editing = self.editing
		local view = editing and editing.view
		if editing == nil or view == nil then
			return
		end
		local text = editing.text
		local font = fontFor(view.weight, view.size)
		local best, bestDistance = view.first, math.huge

		for position = view.first, math.min(#text + 1, view.first + Config.SHOWN_BYTES) do
			local gapX = view.x
				+ self.measure:width(string.sub(text, view.first, position - 1), view.size, font)
			local distance = math.abs(gapX - x)
			if distance < bestDistance then
				best, bestDistance = position, distance
			elseif gapX > x then
				break
			end
		end
		if extend then
			if editing.selection < 1 then
				editing.selection = editing.cursor
			end
		else
			editing.selection = -1
		end
		editing.cursor = best
		self.dirty = true
		self:_syncBox()
	end

	function Runtime._selectWord(self: Runtime): ()
		local editing = self.editing
		if editing == nil then
			return
		end
		local text = editing.text
		local cursor = math.clamp(editing.cursor, 1, #text + 1)

		local reach = Config.SHOWN_BYTES
		local from = cursor
		while
			from > 1
			and cursor - from < reach
			and string.match(string.sub(text, from - 1, from - 1), "%w")
		do
			from -= 1
		end
		local to = cursor
		while to <= #text and to - cursor < reach and string.match(string.sub(text, to, to), "%w") do
			to += 1
		end
		editing.selection = from
		editing.cursor = to
		self.dirty = true
		self:_syncBox()
	end

	local function padRows(mode: string, layer: string): { { PadKey } }
		local function keys(letters: string): { PadKey }
			local row: { PadKey } = {}
			for index = 1, #letters do
				local char = string.sub(letters, index, index)
				table.insert(row, { label = char, char = char, action = "", weight = 1 })
			end
			return row
		end
		local function key(label: string, action: string, weight: number): PadKey
			return { label = label, char = nil, action = action, weight = weight }
		end
		if mode == "number" then
			local last = keys(".-")
			table.insert(last, key("Delete", "delete", 2))
			table.insert(last, key("Done", "done", 2))
			return { keys("1234567890"), last }
		elseif mode == "channel" then
			return { keys("1234567890"), { key("Delete", "delete", 1), key("Done", "done", 1) } }
		elseif mode == "hex" then
			local letters = keys("abcdef")
			table.insert(letters, key("Delete", "delete", 2))
			return { keys("1234567890"), letters, { key("Done", "done", 1) } }
		end
		local bottom = {
			key(if layer == "letters" then "123" else "ABC", "layer", 1.5),
			key("Space", "space", 5),
			key("Done", "done", 1.5),
		}
		if layer == "letters" then
			local third = keys("zxcvbnm")
			table.insert(third, 1, key("Shift", "shift", 1.5))
			table.insert(third, key("Delete", "delete", 1.5))
			return { keys("qwertyuiop"), keys("asdfghjkl"), third, bottom }
		end
		local third = keys(".,?!_+=*#")
		table.insert(third, key("Delete", "delete", 1.5))
		return { keys("1234567890"), keys("-/:;()&@\"'"), third, bottom }
	end

	function Runtime._padPress(self: Runtime, index: number, again: boolean?): ()
		local editing = self.editing
		local key = self.padKeys[index]
		if editing == nil or key == nil then
			return
		end
		local owner = self.padOwners[index]
		if owner and not editing.window.settings.reduceMotion then
			self:pulse(owner, "press")
		end
		local action = key.action
		local char = key.char
		if char then
			local upper = editing.padShift
			editing.padShift = false
			self:_edit("insert", if upper then string.upper(char) else char)
		elseif action == "delete" then
			self:_edit("back")
		elseif action == "space" then
			self:_edit("insert", " ")
		elseif action == "shift" then
			editing.padShift = not editing.padShift
		elseif action == "layer" then
			editing.padLayer = if editing.padLayer == "letters" then "symbols" else "letters"
		elseif action == "done" and not again then
			self:finishEdit(true)
		end
		self.dirty = true
	end

	function Runtime._drawKeypad(self: Runtime, painter: Painter): ()
		local editing = self.editing
		table.clear(self.padKeys)
		if editing == nil or not editing.pad then
			return
		end
		local window = editing.window
		if window.destroyed or not window.opened then
			return
		end
		local theme, metrics = window.theme, window.metrics
		painter.theme = theme
		painter.metrics = metrics
		painter.window = window
		local canvas = self.canvas
		Paint.layer(canvas, (#self.windows + 2) * 10000)
		local safe = self.safe
		local rows = padRows(editing.mode, editing.padLayer)
		local keyH = 40
		local gap = 6
		local w = math.min(safe.w, 760)
		local h = #rows * (keyH + gap) + gap
		local x = safe.x + (safe.w - w) / 2
		local y = safe.y + safe.h - h
		local panelKey = self.padOwners[0]
		if panelKey == nil then
			panelKey = {}
			self.padOwners[0] = panelKey
		end
		Paint.group(canvas, panelKey)
		Paint.rect(canvas, x, y, w, h, theme.bar)
		Paint.rect(canvas, x, y, w, 1, theme.line)
		self:addShield(x, y, w, h)
		self:addRegion("pad", x, y, w, h, window, nil, 0)
		local index = 0
		for rowIndex, row in rows do
			local total = 0
			for _, key in row do
				total += key.weight
			end
			local unit = (w - gap * (#row + 1)) / total
			local keyX = x + gap
			local keyY = y + gap + (rowIndex - 1) * (keyH + gap)
			for _, key in row do
				index += 1
				self.padKeys[index] = key
				local owner = self.padOwners[index]
				if owner == nil then
					owner = {}
					self.padOwners[index] = owner
				end
				local keyW = unit * key.weight
				Paint.group(canvas, owner)
				local lit = key.action == "shift" and editing.padShift
				Paint.rect(canvas, keyX, keyY, keyW, keyH, if lit then theme.active else theme.field)
				local flash, flashTween = self:flash(owner, "press", Anim.PRESS)
				local groupTween = canvas.tween
				if flashTween >= 0 then
					canvas.tween = flashTween
				end
				Paint.rect(canvas, keyX, keyY, keyW, keyH, theme.press, flash)
				canvas.tween = groupTween
				Paint.border(canvas, keyX, keyY, keyW, keyH, theme.fieldBorder)
				local label = key.label
				if key.char and editing.padShift then
					label = string.upper(label)
				end
				local small = key.char == nil
				local size = if small then metrics.small else metrics.text
				local labelW = textWidth(painter, label, size, "regular")
				textAt(
					painter,
					keyX + keyW / 2 - labelW / 2,
					keyY + keyH / 2,
					label,
					size,
					"regular",
					theme.text
				)
				self:addRegion("padKey", keyX, keyY, keyW, keyH, window, nil, index)
				keyX += keyW + gap
			end
		end
	end

	function Runtime.endCapture(self: Runtime): ()
		if self.capturing == nil then
			return
		end
		local control = self.capturing
		self.capturing = nil
		self.captureLink = false
		self.captureNote = nil
		self.captureConflict = nil
		self.capturedAt = os.clock()
		pcall(ContextActionService.UnbindAction, ContextActionService, self.captureAction)
		self.dirty = true

		if control and not control.destroyed then
			local window = control.section.page.window
			if window.tip and rawequal(window.tip, control) then
				window:_setTip(nil)
			end
		end
	end

	function Runtime._captureLine(self: Runtime, control: Control, note: string): ()
		self.captureNote = note
		local window = control.section.page.window

		window.reveal = control
		window.revealUntil = self.now + Anim.FOLD + 0.5
		if window.tip and rawequal(window.tip, control) then
			window:_slideRows(control.section.page)
		else
			window:_setTip(control)
		end
	end

	local function chipSetKey(control: Control, key: Enum.KeyCode?): ()
		local before = control.linkKey
		control:setKey(key)
		if control.linkKey ~= before then
			spawnCallback(controlPath(control), control.keyCallback, control.linkKey)
		end
	end

	function Runtime._onCapture(self: Runtime, key: Enum.KeyCode): ()
		local control = self.capturing
		local name = key.Name
		if control == nil or name == "Unknown" or string.sub(name, 1, 10) == "Thumbstick" then
			return
		end
		local link = self.captureLink
		if key == Enum.KeyCode.Escape or control.destroyed then
			self:endCapture()
			return
		end
		local keybind = control.keybind
		if key == Enum.KeyCode.Delete then
			self:endCapture()
			if link then
				chipSetKey(control, nil)
			elseif keybind and keybind.key ~= nil then
				keybind.key = nil
				control:_fire(nil)
				self:_bindLinks()
			end
			return
		end
		for _, window in self.windows do
			if resolveKey(window.bindings, key, "always") == "toggle" then
				if link then
					self:endCapture()
					control:setKey(key)
				else

					self.captureConflict = nil
					self:_captureLine(
						control,
						`{keyLabel(key)} opens the menu. Press another key, or click to cancel.`
					)
					self.capturedAt = os.clock()
				end
				return
			end
		end

		local other: Control? = nil
		for candidate in self.linked do
			if
				not rawequal(candidate, control)
				and not candidate.destroyed
				and boundKey(candidate) == key
			then
				other = candidate
				break
			end
		end
		local conflict = self.captureConflict
		if other and not (conflict and conflict.key == key) then
			local label = keyLabel(key)
			self.captureConflict = { key = key, other = other }
			self:_captureLine(
				control,
				`{label} is used by {other.text}. Press {label} again to move it here, or click to cancel.`
			)
			self.capturedAt = os.clock()
			return
		end
		self:endCapture()
		if other then
			local otherBind = other.keybind
			if otherBind then
				otherBind.key = nil
				other:_fire(nil)
			else
				chipSetKey(other, nil)
			end
			markDirty(other.section.page.window)
		end
		if link then
			chipSetKey(control, key)
		elseif keybind then
			keybind.key = key
			control:_fire(key)
		end
		self:_bindLinks()
	end

	function Runtime.beginCapture(self: Runtime, window: Window, control: Control): ()
		self:endCapture()
		if self.editing then
			self:finishEdit(true)
		end
		self.capturing = control
		self.captureConflict = nil
		self.held = nil

		self:_captureLine(control, "Press a key. Click to cancel.")
		local ok, err = try(function()
			ContextActionService:BindActionAtPriority(
				self.captureAction,
				function(
					_: string,
					state: Enum.UserInputState,
					input: InputObject
				): Enum.ContextActionResult?
					if state == Enum.UserInputState.Begin then
						self:_onCapture(input.KeyCode)
					end
					return Enum.ContextActionResult.Sink
				end,
				false,
				Config.CAPTURE_PRIORITY,
				Enum.UserInputType.Keyboard,
				Enum.UserInputType.Gamepad1
			)
		end)
		if not ok then
			self.capturing = nil
			self:_warnOnce("capture", `could not listen for a key: {err}`)
		end
		markDirty(window)
	end

	function Runtime.startDrag(
		self: Runtime,
		kind: string,
		window: Window,
		point: Vector2,
		control: Control?,
		edge: string
	): ()
		local rect = window.rect
		local index, grabbed = 0, false
		if kind == "slider" and control then
			index, grabbed = window:_pickHandle(control, point.X)
		end
		self.drag = {
			kind = kind,
			window = window,
			control = control,
			edge = edge,
			startPoint = point,
			point = point,
			startRect = { x = rect.x, y = rect.y, w = rect.w, h = rect.h },
			moved = false,
			barX = 0,
			barW = 0,
			index = index,
			grabbed = grabbed,
		}
	end

	function Runtime._dragMove(self: Runtime, point: Vector2): ()
		local drag = self.drag
		if drag == nil then
			return
		end
		local window = drag.window
		if window.destroyed then
			self.drag = nil
			return
		end
		drag.moved = true
		drag.point = point
		if drag.kind == "slider" then
			local control = drag.control
			if control and not control.destroyed then
				window:_settleHandle(drag, point)
				window:_sliderFromPoint(control, point.X)

				markDirty(window)
			end
		elseif drag.kind == "select" then
			self:_placeCursor(point.X, true)
		elseif drag.kind == "area" or drag.kind == "hue" then
			local control = drag.control
			if control and not control.destroyed then
				window:_colorFromPoint(control, drag.kind, point)
			end
		else
			window:_dragTo(drag, point)
		end
	end

	function Runtime._endDrag(self: Runtime): ()
		local drag = self.drag
		if drag == nil then
			return
		end
		self.drag = nil
		if drag.kind == "move" or drag.kind == "resize" then
			drag.window:_rememberRect()
		end

		markDirty(drag.window)
	end

	function Runtime._tipHover(self: Runtime): ()
		local region = self.hoverRegion
		local control = region and region.control
		local window = region and region.window
		if not self:_touchedRecently() then
			for _, other in self.windows do
				local tip = other.tip
				local waiting = self.capturing ~= nil and tip ~= nil and rawequal(self.capturing, tip)
				if tip and not waiting and not (control and rawequal(control, tip)) then
					other:_setTip(nil)
				end
			end
		end
		local kind = region and region.kind
		if
			control
			and window
			and (kind == "row" or kind == "slider" or kind == "sliderValue")
			and not (window.tip and rawequal(window.tip, control))

			and not (window.picking and rawequal(window.picking, control))
			and window:_tipText(control) ~= nil
		then
			self.tipFor = control
			self.tipWindow = window
			self.tipAt = os.clock() + Config.TIP_DELAY
		else
			self.tipFor = nil
			self.tipWindow = nil
		end
	end

	function Runtime._setHover(self: Runtime, point: Vector2?): ()
		local region = if point then self:_hit(point) else nil
		local old = self.hoverRegion
		local same = (region == nil and old == nil)
			or (
				region ~= nil
				and old ~= nil
				and region.kind == old.kind
				and region.index == old.index
				and rawequal(region.window, old.window)
				and rawequal(region.control, old.control)
			)
		if same then
			return
		end
		if region then
			self.hoverRegion = {
				kind = region.kind,
				x = region.x,
				y = region.y,
				w = region.w,
				h = region.h,
				window = region.window,
				control = region.control,
				index = region.index,
				need = region.need,
			}
		else
			self.hoverRegion = nil
		end
		self.dirty = true
		self:_tipHover()
	end

	function Runtime._inField(self: Runtime, region: Region?): boolean
		local editing = self.editing
		if editing == nil or region == nil or not rawequal(region.window, editing.window) then
			return false
		end
		local kind, mode = region.kind, editing.mode
		local same = region.control ~= nil
			and editing.control ~= nil
			and rawequal(region.control, editing.control)
		return (kind == "searchField" and mode == "search")
			or (kind == "popupSearch" and mode == "filter")
			or (kind == "row" and (mode == "text" or mode == "code") and same)
			or (kind == "colorField" and same and region.index == editing.index)
			or (kind == "sliderValue" and mode == "number" and same and region.index == (editing.index or 0))
	end

	function Runtime._pointerDown(self: Runtime, point: Vector2, secondary: boolean): ()
		if self.capturing then
			self:endCapture()
			return
		end
		local region = self:_hit(point)

		if region and (region.kind == "padKey" or region.kind == "pad") then
			if region.kind == "padKey" then
				self:_padPress(region.index)
			end
			return
		end
		local editing = self.editing
		if editing then
			local mine = region ~= nil and rawequal(region.window, editing.window)
			local onSearch = mine
				and region ~= nil
				and region.kind == "searchField"
				and editing.mode == "search"
			local onFilter = mine
				and region ~= nil
				and region.kind == "popupSearch"
				and editing.mode == "filter"
			local onInput = region
				and region.kind == "row"
				and (editing.mode == "text" or editing.mode == "code")
				and region.control ~= nil
				and rawequal(region.control, editing.control)
			local onColor = region
				and region.kind == "colorField"
				and region.control ~= nil
				and rawequal(region.control, editing.control)
				and region.index == editing.index
			local onNumber = region
				and region.kind == "sliderValue"
				and editing.mode == "number"
				and region.control ~= nil
				and rawequal(region.control, editing.control)
				and region.index == (editing.index or 0)
			if onSearch or onFilter or onInput or onColor or onNumber then

				local now = os.clock()
				if now - self.clickAt < 0.35 and math.abs(point.X - self.clickX) < 6 then
					self:_placeCursor(point.X, false)
					self:_selectWord()
					self.clickAt = 0
				else
					local shift = isKeyDown(Enum.KeyCode.LeftShift)
						or isKeyDown(Enum.KeyCode.RightShift)
					self:_placeCursor(point.X, shift)
					self:startDrag("select", editing.window, point, editing.control, "")
					self.clickAt = now
					self.clickX = point.X
				end
				return
			end
			local onField = region
				and region.kind == "row"
				and editing.mode == "number"
				and region.control ~= nil
				and rawequal(region.control, editing.control)
			self:finishEdit(true)
			if onField then
				return
			end
		end
		if region == nil then
			for _, window in self.windows do
				window:_closePopup()
			end
			return
		end
		if region.kind == "toast" then
			local toast = self.toasts[region.index]
			if toast then
				toast.closing = true
				self.dirty = true
			end
			return
		end
		if region.kind == "taskStop" then

			local card = self.taskSlots[region.index]
			if
				card
				and not secondary
				and not card.stopped
				and not card.finished
				and not card.destroyed
			then
				card.stopped = true
				if not card.window.settings.reduceMotion then
					self:pulse(card, "press")
				end
				spawnCallback(`{pagePath(card.page)} > {card.title} (Stop)`, card.onStop)
				self.dirty = true
			end
			return
		end
		if region.kind == "promptKey" then
			local slot = self.promptSlots[region.index]
			if slot and not secondary then
				local entry = slot.prompt
				local key = entry.keys[slot.key]
				if not entry.window.settings.reduceMotion then
					self:pulse(entry, `key{slot.key}`)
				end
				if key and key.callback then
					spawnCallback(`{pagePath(entry.page)} > prompt {key.key}`, key.callback)
				end
				self.dirty = true
			end
			return
		end
		local window = region.window
		if window then
			for _, other in self.windows do
				if not rawequal(other, window) then
					other:_closePopup()
				end
			end
			window:_press(region, point, secondary)
		end
	end

	function Runtime._wheel(self: Runtime, amount: number): ()
		local editing = self.editing
		if self.capturing or amount == 0 or (editing and editing.mode == "number") then
			return
		end
		local point = UserInputService:GetMouseLocation()
		local region = self:_hit(point)
		local window = region and region.window
		if window and window.opened and region and region.kind ~= "watermark" then
			window:_wheel(amount, point)
			self:_setHover(point)
		end
	end

	function Runtime._touchedRecently(self: Runtime): boolean
		return self.press ~= nil or os.clock() - self.lastTouchAt < Config.TOUCH_MOUSE_GRACE
	end

	function Runtime._touchPoint(self: Runtime, input: InputObject): Vector2
		local position = input.Position
		return Vector2.new(position.X, position.Y) + self.touchOffset
	end

	local function regionTarget(runtime: Runtime, region: Region): unknown
		local grid = region.control and region.control.grid
		if grid and region.kind == "card" then

			local card = grid.cards[region.index]
			return if card then cardOwner(grid, card.key) else `card:{region.index}`
		end
		if region.control then
			return region.control
		end
		if region.kind == "taskStop" then
			local card = runtime.taskSlots[region.index]
			if card then
				return card
			end
		elseif region.kind == "popupItem" then
			local window = region.window
			local popup = window and window.popup
			local dropdown = popup and popup.control and popup.control.dropdown
			local choice = dropdown and dropdown.choices[region.index]
			if choice then
				return if choice.value ~= nil then choice.value else `popupItem:{choice.text}`
			end
		end
		return `{region.kind}:{region.index}`
	end

	function Runtime._touchEnded(self: Runtime, input: InputObject, cancelled: boolean): ()
		self.repeatPad = nil
		local press = self.press
		if press == nil or not rawequal(press.input, input) then
			return
		end
		self.press = nil
		self.lastTouchAt = os.clock()
		local mode = press.mode
		if mode == "pending" and not cancelled and not press.caught and not press.held then
			local region = self:_hit(press.start)
			if
				region
				and region.kind == press.hitKind
				and rawequal(regionTarget(self, region), press.hitTarget)
			then
				self:_pointerDown(press.start, false)
				self.drag = nil
			end
		elseif mode == "slider" or mode == "move" then
			self:_endDrag()
		elseif mode == "scroll" then
			local velocity = press.velocity
			if
				cancelled
				or os.clock() - press.movedAt > Config.FLING_IDLE
				or math.abs(velocity) < Config.FLING_MIN
			then
				velocity = 0
			end
			self.flingVelocity = velocity
			self.flingWindow = press.window
		end

		local foldTip = press.foldTip
		local window = press.window
		if foldTip and window and rawequal(window.tip, foldTip) then
			window:_setTip(nil)
		end
		self.dirty = true
	end

	function Runtime._touchBegan(self: Runtime, input: InputObject): ()
		local current = self.press
		if current then
			local state = current.input.UserInputState
			local live = state == Enum.UserInputState.Begin or state == Enum.UserInputState.Change
			if live and not rawequal(current.input, input) then
				return
			end
			self:_touchEnded(current.input, state ~= Enum.UserInputState.End)
		end
		if self.capturing then
			self:endCapture()
			self.lastTouchAt = os.clock()
			return
		end
		local point = self:_touchPoint(input)
		local region = self:_hit(point)

		if region and (region.kind == "padKey" or region.kind == "pad") then
			self.lastTouchAt = os.clock()
			if region.kind == "padKey" then
				self:_padPress(region.index)
				local key = self.padKeys[region.index]
				if key and key.action == "delete" then
					self.repeatPad = region.index
					self.repeatAt = os.clock() + Config.TYPE_REPEAT_DELAY
				end
			end
			return
		end

		local touched = region and region.control
		local foldLater: Control? = nil
		for _, window in self.windows do
			local tip = window.tip
			if tip and not (touched and rawequal(touched, tip)) then
				if
					region
					and rawequal(region.window, window)
					and (SCROLL_KINDS[region.kind] or ROW_PART_KINDS[region.kind])
				then
					foldLater = tip
				else
					window:_setTip(nil)
				end
			end
		end
		if region == nil then
			for _, window in self.windows do
				window:_closePopup()
			end
			return
		end
		local now = os.clock()
		self.lastTouchAt = now
		local caught = self.flingVelocity ~= 0
		self.flingVelocity = 0
		if caught then
			self.dirty = true
		end
		self.press = {
			input = input,
			start = point,
			last = point,
			mode = "pending",
			window = region.window,
			control = if region.kind == "slider"
					or region.kind == "colorArea"
					or region.kind == "colorHue"
				then region.control
				else nil,
			hitKind = region.kind,
			hitTarget = regionTarget(self, region),
			caught = caught,
			movedAt = now,
			sampleAt = now,
			sampleY = point.Y,
			velocity = 0,
			began = now,
			held = false,
			tipControl = if region.kind == "row"
					or region.kind == "slider"
					or region.kind == "sliderValue"
				then region.control
				else nil,
			foldTip = foldLater,
		}
		self.scrollPending = 0
	end

	function Runtime._touchGesture(self: Runtime, press: Press, moved: Vector2): string
		local window = press.window
		if window == nil or not window.opened then
			return "none"
		end
		local sideways = math.abs(moved.X) >= math.abs(moved.Y)
		local kind = press.hitKind
		local control = press.control
		if kind == "colorArea" or kind == "colorHue" then
			local target = press.control
			if target then
				self:startDrag(
					if kind == "colorArea" then "area" else "hue",
					window,
					press.start,
					target,
					""
				)
				return "slider"
			end
		end
		if control and kind == "slider" and sideways and control.enabled then
			self:startDrag("slider", window, press.start, control, "")
			return "slider"
		end
		if kind == "title" and not window.docked then
			self:startDrag("move", window, press.start, nil, "")
			return "move"
		end
		if kind == "grip" or kind == "resizeRight" or kind == "resizeBottom" then
			self:startDrag("resize", window, press.start, nil, kind)
			return "move"
		end
		if (kind == "popup" or kind == "popupItem") and not sideways then
			return "popup"
		end
		if SCROLL_KINDS[kind] and not sideways then
			press.sampleAt = os.clock()
			press.sampleY = press.start.Y + moved.Y
			return "scroll"
		end
		return "none"
	end

	function Runtime._scrollBy(self: Runtime, window: Window, dy: number): boolean
		local page = window:_currentPage()
		if page == nil then
			return false
		end
		page.keptScroll = nil
		local maxScroll = window:_maxScroll(page)
		if window:_wholeRows() then
			self.scrollPending += dy
			local row = window.metrics.row
			local moved = false
			while math.abs(self.scrollPending) >= row / 2 do
				local step = if self.scrollPending > 0 then row else -row
				local before = page.scrollTarget
				window:_scrollTo(page, before + step, true)
				self.scrollPending -= step
				if page.scrollTarget == before then
					self.scrollPending = 0
					window:_edgeFlash(page, step < 0)
					return false
				end
				moved = true
			end
			return moved or (page.scrollTarget > 0 and page.scrollTarget < maxScroll)
		end
		local target = math.clamp(page.scroll + dy, 0, maxScroll)
		local hitEnd = target ~= page.scroll + dy
		if hitEnd and maxScroll >= 0 then
			window:_edgeFlash(page, dy < 0)
		end
		page.scroll = target
		page.scrollTarget = target

		window.runtime.scrollMoved = true
		return not hitEnd
	end

	function Runtime._touchMoved(self: Runtime, input: InputObject): ()
		local press = self.press
		if press == nil or not rawequal(press.input, input) then
			return
		end
		self.lastTouchAt = os.clock()
		local point = self:_touchPoint(input)
		if press.mode == "pending" then
			local moved = point - press.start
			if moved.Magnitude > Config.TOUCH_SLOP then
				local gesture = self:_touchGesture(press, moved)
				press.mode = gesture
				local window = press.window
				if gesture == "scroll" and window then
					window.reveal = nil

					if window.tip then
						window.snapRows = true
					end
					window:_setTip(nil, false)
					window:_closePopup()
					press.foldTip = nil
				end

			end
		end
		local mode = press.mode
		local window = press.window
		if mode == "slider" or mode == "move" then
			self:_dragMove(point)
		elseif mode == "scroll" and window then
			local now = os.clock()
			self:_scrollBy(window, press.last.Y - point.Y)
			press.movedAt = now
			local elapsed = now - press.sampleAt
			if elapsed >= Config.FLING_SAMPLE then
				local speed =
					math.clamp((press.sampleY - point.Y) / elapsed, -Config.FLING_MAX, Config.FLING_MAX)
				local blend = math.clamp(elapsed / Config.FLING_SMOOTH, 0.2, 1)
				press.velocity += (speed - press.velocity) * blend
				press.sampleAt = now
				press.sampleY = point.Y
			end
		elseif mode == "popup" and window then
			local popup = window.popup
			if popup then
				self.scrollPending += press.last.Y - point.Y
				local row = window.metrics.popupRow
				local rows = popup.rows
				while math.abs(self.scrollPending) >= row / 2 do
					local step = if self.scrollPending > 0 then 1 else -1
					popup.scroll = math.clamp(popup.scroll + step, 0, math.max(0, #popup.shown - rows))
					self.scrollPending -= step * row
				end
				self.dirty = true
			end
		end
		press.last = point
	end

	function Runtime._fling(self: Runtime, dt: number): ()
		local velocity = self.flingVelocity
		local window = self.flingWindow
		if velocity == 0 then
			return
		end
		if window == nil or window.destroyed or not window.opened then
			self.flingVelocity = 0
			return
		end
		local going = self:_scrollBy(window, velocity * dt)
		velocity *= math.exp(-Config.FLING_DECAY * dt)
		self.flingVelocity = if not going or math.abs(velocity) < Config.FLING_STOP then 0 else velocity
		self.scrollMoved = true
		if self.flingVelocity == 0 then
			self.dirty = true
		end
	end

	local function robloxMenuOpen(): boolean
		local open = false
		pcall(function()
			open = GuiService.MenuIsOpen
		end)
		return open
	end

	function Runtime._onInputBegan(self: Runtime, input: InputObject, gameProcessed: boolean): ()
		if self.destroyed then
			return
		end
		local inputType = input.UserInputType
		if inputType == Enum.UserInputType.Keyboard or inputType == Enum.UserInputType.Gamepad1 then
			local key = input.KeyCode
			if key == Enum.KeyCode.CapsLock then
				self.capsOn = not self.capsOn
			end
			local editing = self.editing
			if editing then
				if editing.box then

					local types = true
					pcall(function()
						types = UserInputService:GetStringForKeyCode(key) ~= ""
					end)
					if not types and resolveKey(editing.window.bindings, key, "always") == "toggle" then
						local window = editing.window
						self.capturedAt = os.clock()
						self:finishEdit(true)
						window:toggle()
					end
				end
				return
			end

			if gameProcessed and self:_hit(UserInputService:GetMouseLocation()) ~= nil then
				local focused = false
				pcall(function()
					focused = (UserInputService:GetFocusedTextBox() :: any) ~= nil
				end)
				gameProcessed = focused
			end
			if
				gameProcessed
				or self.capturing
				or os.clock() - self.capturedAt < Config.CAPTURE_GRACE
				or (self.navKey == key and self.navFrame == self.frame)
			then
				return
			end
			for _, window in table.clone(self.windows) do
				if resolveKey(window.bindings, key, "always") == "toggle" then
					window:toggle()
				end
			end
		elseif inputType == Enum.UserInputType.Touch then
			self:_touchBegan(input)
		elseif self:_touchedRecently() then
			return
		elseif inputType == Enum.UserInputType.MouseButton1 then
			self:_primaryDown(self:_eventPoint(input))
		elseif inputType == Enum.UserInputType.MouseButton2 then
			self:_secondaryDown(self:_eventPoint(input))
		end
	end

	function Runtime._onInputChanged(self: Runtime, input: InputObject): ()
		if self.destroyed then
			return
		end
		local inputType = input.UserInputType
		if inputType == Enum.UserInputType.Touch then
			self:_touchMoved(input)
			return
		end
		if inputType == Enum.UserInputType.MouseWheel then
			if not robloxMenuOpen() or self:_menuWheelStep() then
				self:_wheel(input.Position.Z)
			end
			return
		end
		if inputType ~= Enum.UserInputType.MouseMovement or self:_touchedRecently() then
			return
		end
		if not robloxMenuOpen() then

			local live = UserInputService:GetMouseLocation()
			self.mouseOffset = live - Vector2.new(input.Position.X, input.Position.Y)
		end
		self:_mouseMoved(self:_eventPoint(input))
	end

	function Runtime._onInputEnded(self: Runtime, input: InputObject): ()
		if self.destroyed then
			return
		end
		if input.UserInputType == Enum.UserInputType.Touch then
			self:_touchEnded(input, input.UserInputState == Enum.UserInputState.Cancel)
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseButton1 and not self:_touchedRecently() then
			self:_letGo()
		end
	end

	function Runtime._eventPoint(self: Runtime, input: InputObject): Vector2
		local live = UserInputService:GetMouseLocation()
		local own = Vector2.new(input.Position.X, input.Position.Y)
			+ (self.mouseOffset or self.touchOffset)
		local lastLive, lastOwn = self.liveSeen, self.ownSeen
		self.liveSeen, self.ownSeen = live, own
		if lastLive == nil or lastOwn == nil then
			return live
		end
		if live ~= lastLive then
			self.mouseFrozen = false
			self.frozenCount = 0
		elseif (own - lastOwn).Magnitude > 1 and self.frame ~= self.frozenFrame then

			self.frozenFrame = self.frame
			self.frozenCount += 1
			if self.frozenCount >= 3 then
				self.mouseFrozen = true
			end
		end
		return if self.mouseFrozen then own else live
	end

	function Runtime._letGo(self: Runtime): ()
		self.mouseDown = false
		self:_endDrag()
	end

	function Runtime._menuWheelStep(self: Runtime): boolean
		local now = os.clock()
		if now - self.menuWheelAt < 0.02 then
			return false
		end
		self.menuWheelAt = now
		return true
	end

	function Runtime._mouseHeld(self: Runtime): boolean
		if robloxMenuOpen() then
			return self.mouseDown
		end
		return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
	end

	function Runtime._mouseMoved(self: Runtime, point: Vector2): ()
		self.mousePoint = point
		if self.drag then
			if self:_mouseHeld() then
				self:_dragMove(point)
			else
				self:_endDrag()
			end
			return
		end
		self:_setHover(point)
	end

	function Runtime._primaryDown(self: Runtime, point: Vector2): ()
		local now = os.clock()
		self.mouseDown = true
		if now - self.pressAt < 0.05 then
			return
		end
		self.pressAt = now
		self:_pointerDown(point, false)
	end

	function Runtime._secondaryDown(self: Runtime, point: Vector2): ()
		local now = os.clock()
		if now - self.mouse2At < 0.05 then
			return
		end
		self.mouse2At = now
		self:_pointerDown(point, true)
	end

	function Runtime._listenGui(self: Runtime, button: GuiButton): ()

		local function ignored(): boolean
			return self.destroyed or self:_touchedRecently() or not robloxMenuOpen()
		end
		button.InputBegan:Connect(function(input: InputObject)
			if ignored() then
				return
			end
			local kind = input.UserInputType
			if kind == Enum.UserInputType.MouseButton1 then
				self:_primaryDown(self:_eventPoint(input))
			elseif kind == Enum.UserInputType.MouseButton2 then
				self:_secondaryDown(self:_eventPoint(input))
			end
		end)
		button.InputChanged:Connect(function(input: InputObject)
			if ignored() then
				return
			end
			local kind = input.UserInputType
			if kind == Enum.UserInputType.MouseMovement then
				self:_mouseMoved(self:_eventPoint(input))
			elseif kind == Enum.UserInputType.MouseWheel then
				if self:_menuWheelStep() then
					self:_wheel(input.Position.Z)
				end
			end
		end)
		button.InputEnded:Connect(function(input: InputObject)
			if ignored() then
				return
			end
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				self:_letGo()
			end
		end)
	end

	function Runtime._pollMouse(self: Runtime): ()
		if self:_touchedRecently() or not UserInputService.MouseEnabled then
			return
		end
		local menu = robloxMenuOpen()
		local raw = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
		local point = UserInputService:GetMouseLocation()
		local seen = self.liveSeen
		if self.mouseFrozen and seen and point ~= seen then

			self.mouseFrozen = false
			self.frozenCount = 0
		end
		if menu then

			if raw and not self.mouseDown then
				self:_primaryDown(point)
			end
		elseif not raw then
			self.mouseDown = false
			if self.drag then
				self:_endDrag()
			end
		end
		local last = self.mousePoint
		if (last == nil or last ~= point) and not self.mouseFrozen then
			self:_mouseMoved(point)
		end

		local catcher = menu and self.drag ~= nil
		if catcher ~= self.catcherShown then
			self.dirty = true
		end
	end

	function Runtime._watchCamera(self: Runtime): ()
		local old = self.cameraConnection
		if old then
			old:Disconnect()
		end
		self.cameraConnection = nil
		local camera = workspace.CurrentCamera
		if camera then
			self.cameraConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
				self.viewportDirty = true
			end)
		end
		self.viewportDirty = true
	end

	function Runtime._readViewport(self: Runtime): ()
		local camera = workspace.CurrentCamera
		local size = if camera then camera.ViewportSize else Config.VIEWPORT_FALLBACK
		local ok, topLeft = pcall(function(): Vector2
			return (GuiService:GetGuiInset())
		end)
		local inset = if ok then topLeft else Vector2.new(0, Config.INSET_FALLBACK)
		local safe: Rect = { x = 0, y = 0, w = size.X, h = size.Y }
		local gui = self.gui
		local origin = gui and gui.origin
		local topLeftProbe = gui and gui.safeTopLeft
		local bottomRightProbe = gui and gui.safeBottomRight

		local touchOffset = inset
		local zero: Vector2? = nil
		if origin then
			setIdentity()
			local frame: Frame = origin
			local read, at = pcall(function(): Vector2
				return frame.AbsolutePosition
			end)
			if read and at.X <= 1 and at.X >= -100 and at.Y <= 1 and at.Y >= -200 then
				zero = at
				if at ~= Vector2.zero or inset == Vector2.zero then
					touchOffset = -at
				end
			end
		end
		if zero and topLeftProbe and bottomRightProbe then
			local base: Vector2, first: Frame, last: Frame = zero, topLeftProbe, bottomRightProbe
			local read, from, to = pcall(function(): (Vector2, Vector2)
				return first.AbsolutePosition - base, last.AbsolutePosition - base
			end)
			if
				read
				and from.X >= -1
				and from.Y >= -1
				and to.X <= size.X + 1
				and to.Y <= size.Y + 1
				and to.X - from.X >= size.X / 2
				and to.Y - from.Y >= size.Y / 2
			then
				local left, top = math.max(0, from.X), math.max(0, from.Y)
				safe = {
					x = left,
					y = top,
					w = math.min(size.X, to.X) - left,
					h = math.min(size.Y, to.Y) - top,
				}
			end
		end
		local touchDevice = isTouchDevice()
		local signature =
			`{size.X},{size.Y}|{inset.Y}|{touchOffset.X},{touchOffset.Y}|{safe.x},{safe.y},{safe.w},{safe.h}|{touchDevice}`
		if signature == self.viewportSignature then
			return
		end
		self.viewportSignature = signature
		self.viewport = size
		self.inset = inset.Y
		self.touchOffset = touchOffset
		self.safe = safe
		self.touchDevice = touchDevice
		for _, window in self.windows do
			window:_applySettings()
		end
		self.dirty = true
	end

	function Runtime._syncGui(self: Runtime): ()
		local gui = self.gui
		if gui == nil then
			return
		end
		setIdentity()
		local ok, err = try(function()

			local wantCatcher = self.drag ~= nil and robloxMenuOpen() and not self:_touchedRecently()
			local catcher = gui.catcher
			if wantCatcher and not catcher then
				local made = Instance.new("TextButton")
				quiet(made)
				made.Text = ""
				made.TextTransparency = 1
				made.AutoButtonColor = false
				made.Modal = false
				made.Active = true
				made.ZIndex = 50
				made.Position = UDim2.fromOffset(0, 0)
				made.Size = UDim2.fromScale(1, 1)
				made.Visible = false
				made.Parent = gui.screen
				gui.catcher = made
				self:_listenGui(made)
				catcher = made
			end
			if catcher and catcher.Visible ~= wantCatcher then
				catcher.Visible = wantCatcher
			end
			self.catcherShown = wantCatcher
			for index = 1, self.shieldCount do
				local rect = self.shields[index]
				local button = gui.shields[index]
				if not button then
					local made = newShield(gui)
					self:_listenGui(made)
					button = made
				end
				local key = `{rect.x},{rect.y},{rect.w},{rect.h}`
				if gui.shieldKeys[index] ~= key then
					button.Position = UDim2.fromOffset(rect.x, rect.y)
					button.Size = UDim2.fromOffset(rect.w, rect.h)
					gui.shieldKeys[index] = key
				end
				if not button.Visible then
					button.Visible = true
				end
			end
			for index = self.shieldCount + 1, #gui.shields do
				local button = gui.shields[index]
				if button.Visible then
					button.Visible = false
				end
			end
		end)
		if not ok then
			self:_warnOnce("gui", `GUI sync failed: {err}`)
		end
	end

	function Runtime.notify(self: Runtime, window: Window, text: string, opts: NotifyOptions?): ()
		local toast: Toast = {
			window = window,
			title = (opts and opts.title) or "",
			text = text,
			kind = (opts and opts.kind) or "info",
			born = os.clock(),
			duration = math.max(1, (opts and opts.duration) or 4),
			closing = false,
			closedAt = nil,
			shownAt = nil,
			lastY = nil,
			lines = nil,
		}
		table.insert(self.toasts, toast)
		local open = 0
		for index = #self.toasts, 1, -1 do
			local other = self.toasts[index]
			if not other.closing then
				open += 1
				if open > 5 then
					other.closing = true
				end
			end
		end
		self.dirty = true
	end

	function Runtime._stepToasts(self: Runtime, now: number): ()
		local toasts = self.toasts
		for index = #toasts, 1, -1 do
			local toast = toasts[index]
			if toast.window.destroyed then
				table.remove(toasts, index)
				self.dirty = true
			elseif not toast.closing and now >= toast.born + toast.duration then
				toast.closing = true
				self.dirty = true
			end
			if toast.closing and toasts[index] == toast then

				local closedAt: number = toast.closedAt or now
				if toast.closedAt == nil then
					toast.closedAt = now
					self.dirty = true
				end
				local gone = closedAt + (if toast.window.settings.reduceMotion then 0 else Anim.TOAST)
				if now >= gone then
					table.remove(toasts, index)
					self.dirty = true
				else
					self:wake(gone)
				end
			end
		end

		local tasks = self.tasks
		for index = #tasks, 1, -1 do
			local card = tasks[index]
			if card.window.destroyed then
				table.remove(tasks, index)
				self.dirty = true
				continue
			end
			local ended = card.endedAt
			if not card.closing and ended then
				if now >= ended + Config.TASK_LINGER then
					card.closing = true
					self.dirty = true
				else
					self:wake(ended + Config.TASK_LINGER)
				end
			end
			if card.closing then
				local closedAt: number = card.closedAt or now
				if card.closedAt == nil then
					card.closedAt = now
					self.dirty = true
				end
				local gone = closedAt + (if card.window.settings.reduceMotion then 0 else Anim.TOAST)
				if now >= gone then
					table.remove(tasks, index)
					self.dirty = true
				else
					self:wake(gone)
				end
			end
		end
	end

	local function clockText(seconds: number): string
		local whole = math.max(0, math.floor(seconds))
		local hours = whole // 3600
		local minutes = (whole // 60) % 60
		local rest = whole % 60
		if hours > 0 then
			return string.format("%d:%02d:%02d", hours, minutes, rest)
		end
		return string.format("%d:%02d", minutes, rest)
	end

	function Runtime._drawTask(
		self: Runtime,
		painter: Painter,
		card: Task,
		x: number,
		y: number,
		w: number,
		measureOnly: boolean
	): number
		local window = card.window
		local theme, metrics = window.theme, window.metrics
		local canvas = self.canvas
		local pad = 12
		local touch = metrics.touch
		local measure = self.measure
		local titleFont = fontFor("semibold", metrics.text)
		local smallFont = fontFor("regular", metrics.small)
		local titleLineH = math.ceil(measure:height(metrics.text, titleFont))
		local smallH = math.ceil(measure:height(metrics.small, smallFont))
		local monoH = math.ceil(measure:height(metrics.small, fontFor("mono", metrics.small)))
		local running = not card.finished
		local canStop = running and not card.stopped and card.onStop ~= nil
		local stopH = if touch then 44 else 22
		local stopW =
			math.max(if touch then 64 else 0, textWidth(painter, "Stop", metrics.small, "regular") + 20)
		local headH = math.max(titleLineH, if canStop then stopH else 0)
		local detail = if running then card.detail else ""
		local h = pad
			- 3
			+ headH
			+ 2
			+ smallH
			+ 9
			+ 3
			+ 6
			+ monoH
			+ (if detail ~= "" then 3 + smallH else 0)
			+ pad
			- 2
		if measureOnly then
			return h
		end
		local now = os.clock()
		local edge = if card.finished then (if card.ok then theme.good else theme.bad) else theme.accent
		Paint.surface(canvas, x, y, w, h, theme.popup, theme.bar)
		Paint.border(canvas, x, y, w, h, theme.popupLine:Lerp(theme.line, 0.5))
		Paint.rect(canvas, x, y, 2, h, edge)
		local top = y + pad - 3
		local headMiddle = top + headH / 2

		local rightRoom = 0
		local hover = self.hoverRegion

		local onStop = canStop
			and hover ~= nil
			and self.press == nil
			and hover.kind == "taskStop"
			and hover.index == #self.taskSlots + 1
		local glow = window:_anim(card, "stopGlow", if onStop then 1 else 0, Anim.HOVER)
		local stopX = x + w - pad - stopW
		local stopY = math.round(headMiddle - stopH / 2)
		local shown = if canStop then 1 else 0
		local press, pressTween =
			self:flash(card, "press", if window.settings.reduceMotion then 0 else Anim.PRESS)
		Paint.rect(canvas, stopX, stopY, stopW, stopH, theme.barTop:Lerp(theme.text, glow * 0.05), shown)
		local groupTween = canvas.tween
		if pressTween >= 0 then
			canvas.tween = pressTween
		end
		Paint.rect(canvas, stopX, stopY, stopW, stopH, theme.press, press * shown)
		canvas.tween = groupTween
		Paint.border(
			canvas,
			stopX,
			stopY,
			stopW,
			stopH,
			theme.fieldBorder:Lerp(theme.outline, glow),
			shown
		)
		textAt(
			painter,
			stopX + (stopW - textWidth(painter, "Stop", metrics.small, "regular")) / 2,
			headMiddle,
			"Stop",
			metrics.small,
			"regular",
			theme.text,
			shown
		)
		if canStop then
			rightRoom = stopW + 8
			local slot = #self.taskSlots + 1
			self.taskSlots[slot] = card
			local reach = if touch then 0 else 2
			self:addShield(stopX - reach, stopY - reach, stopW + reach * 2, stopH + reach * 2)
			self:addRegion(
				"taskStop",
				stopX - reach,
				stopY - reach,
				stopW + reach * 2,
				stopH + reach * 2,
				window,
				nil,
				slot
			)
		end
		local word = if card.finished then (if card.ok then "Done" else "Failed") else ""
		local wordW = textRight(
			painter,
			x + w - pad,
			headMiddle,
			word,
			metrics.small,
			"regular",
			if card.ok then theme.good else theme.bad
		)
		if word ~= "" then
			rightRoom = wordW + 8
		end
		textAt(
			painter,
			x + pad + 2,
			headMiddle,
			fitText(painter, card.title, w - pad * 2 - 2 - rightRoom, metrics.text, "semibold"),
			metrics.text,
			"semibold",
			theme.text
		)
		top += headH + 2

		local phase = if running and card.stopped
			then "Stopping after the current step..."
			else card.phase
		textTop(
			painter,
			x + pad + 2,
			top,
			fitText(painter, phase, w - pad * 2 - 2, metrics.small, "regular"),
			metrics.small,
			"regular",
			theme.subtext
		)
		top += smallH + 9

		local trackX, trackW = x + pad + 2, w - pad * 2 - 2
		Paint.rect(canvas, trackX, top, trackW, 3, theme.track)
		local fillColor = if card.finished
			then (if card.ok then theme.good else theme.bad)
			elseif card.stopped then theme.outline
			else theme.accent
		local total = card.total
		local still = window.settings.reduceMotion
		if total > 0 or card.finished then
			local ratio = if total > 0 then math.clamp(card.done / total, 0, 1) else 1

			local cardTween, cardMove, cardEasing = canvas.tween, canvas.tweenMove, canvas.easing
			local shownRatio, moving = window:_anim(card, "ratio", ratio, Anim.TASK_FILL, true)
			if moving then
				if cardTween > 0 and cardMove then
					canvas.tween, canvas.easing = cardTween, cardEasing
				else
					canvas.easing = "fold"
				end
			end
			Paint.rect(canvas, trackX, top, trackW * shownRatio, 3, fillColor, nil, "taskFill")
			canvas.tween, canvas.tweenMove, canvas.easing = cardTween, cardMove, cardEasing
		else

			local segment = math.floor(trackW * 0.3)
			local sliding = not still and not card.stopped
			if sliding then
				canvas.loop = 1.2
				canvas.loopMove = trackW - segment
			end
			Paint.rect(
				canvas,
				if sliding then trackX else trackX + (trackW - segment) / 2,
				top,
				segment,
				3,
				fillColor
			)
			canvas.loop = 0
			canvas.loopMove = 0
		end
		top += 3 + 6

		local elapsed = (card.endedAt or now) - card.born
		local timeText = clockText(elapsed)
		local left, right = "", ""
		if total > 0 then
			left = `{formatNumber(card.done)} / {formatNumber(total)}`
			right = timeText
			if running and not card.stopped and card.done > 0 and card.done < total then
				right ..= `  ~{clockText(elapsed / card.done * (total - card.done))} left`
			end
		else
			left = if card.done > 0 then `{formatNumber(card.done)}  {timeText}` else timeText
		end
		local metaMiddle = top + monoH / 2
		textAt(painter, x + pad + 2, metaMiddle, left, metrics.small, "mono", theme.subtext)
		textRight(painter, x + w - pad, metaMiddle, right, metrics.small, "mono", theme.subtext)
		top += monoH

		textTop(
			painter,
			x + pad + 2,
			top + 3,
			fitText(painter, detail, w - pad * 2 - 2, metrics.small, "regular"),
			metrics.small,
			"regular",
			theme.subtext
		)
		if running then

			self:wake(card.born + math.floor(elapsed) + 1)
		end
		return h
	end

	function Runtime._drawToasts(self: Runtime, painter: Painter): ()
		local toasts = self.toasts
		local tasks = self.tasks
		self.cardsTop = nil
		if #toasts == 0 and #tasks == 0 then
			return
		end
		local canvas = self.canvas
		Paint.layer(canvas, (#self.windows + 1) * 10000)
		local now = os.clock()
		local safe = self.safe
		local right = safe.x + safe.w - Config.WINDOW_MARGIN
		for _, window in self.windows do
			if window.docked and window.opened then
				right = math.min(right, window.rect.x - Config.WINDOW_MARGIN)
			end
		end
		local y = safe.y + safe.h - Config.WINDOW_MARGIN

		self.cardsRight = right
		self.cardsLeft = right
		for index = #tasks, 1, -1 do
			local card = tasks[index]
			local window = card.window
			local w = if window.metrics.touch then 300 else 280
			self.cardsLeft = math.min(self.cardsLeft, right - w)
			local still = window.settings.reduceMotion
			painter.theme = window.theme
			painter.metrics = window.metrics
			painter.window = window
			local h = self:_drawTask(painter, card, 0, 0, w, true)
			y -= h
			if card.closing then

				if not still then
					canvas.exits[card] = { duration = Anim.TOAST, dx = 18, dy = 0, delay = 0 }
					local lastY = card.lastY
					if lastY then
						y = math.min(y, lastY)
					end
				end
				y -= 8
				continue
			end
			if y < safe.y then
				y += h
				break
			end
			if card.shownAt == nil then
				card.shownAt = now
				if not still then
					canvas.enters[card] = { duration = Anim.TOAST, dx = 18, dy = 0, delay = 0 }
				end
			end
			canvas.scope = card
			Paint.group(canvas, card)
			local slotY = window:_anim(card, "y", y, Anim.TOAST, true)
			card.lastY = slotY
			self:_drawTask(painter, card, right - w, slotY, w, false)
			y -= 8
		end
		if #tasks > 0 then
			self.cardsTop = y + 8
		end
		canvas.scope = nil
		local ghosts: { ToastSlot } = {}
		local live: { ToastSlot } = {}
		local solid: { ToastSlot } = {}
		for index = #toasts, 1, -1 do
			local toast = toasts[index]
			local window = toast.window
			local theme, metrics = window.theme, window.metrics
			painter.theme = theme
			painter.metrics = metrics
			painter.window = window
			local w = if metrics.touch then 300 else 280
			local pad = 12
			local lines: { string } = toast.lines or {}
			if toast.lines == nil then
				local font = fontFor("regular", metrics.small)
				lines = self.measure:wrap(toast.text, w - pad * 2 - 3, metrics.small, font)
				while #lines > 3 do
					table.remove(lines)
				end
				toast.lines = lines
			end
			local titleH = if toast.title ~= ""
				then math.ceil(self.measure:height(metrics.text, fontFor("semibold", metrics.text))) + 4
				else 0
			local lineH = math.ceil(
				self.measure:height(metrics.small, fontFor("regular", metrics.small))
			) + 2
			local h = pad + titleH + #lines * lineH + pad - 3
			y -= h

			local still = window.settings.reduceMotion
			if toast.closing then
				if not still then
					canvas.exits[toast] = { duration = Anim.TOAST, dx = 18, dy = 0, delay = 0 }

					local lastY = toast.lastY
					if lastY then

						table.insert(
							ghosts,
							{ x = right - w, y = lastY, w = w, h = h, index = index, window = window }
						)

						y = math.min(y, lastY)
					end
				end
				y -= 8
				continue
			end
			local shownAt: number = toast.shownAt or now
			if toast.shownAt == nil then
				toast.shownAt = now
				if not still then
					canvas.enters[toast] = { duration = Anim.TOAST, dx = 18, dy = 0, delay = 0 }
				end
			end
			canvas.scope = toast
			Paint.group(canvas, toast)

			local slotY = window:_anim(toast, "y", y, Anim.TOAST, true)
			toast.lastY = slotY
			local x = right - w
			local edge = if toast.kind == "warning"
				then theme.warn
				elseif toast.kind == "error" then theme.bad
				elseif toast.kind == "done" then theme.good
				else theme.accent
			local hover = window:_anim(
				toast,
				"hover",
				if window:_isHovered("toast", nil, index) then 1 else 0,
				Anim.HOVER
			)
			Paint.surface(
				canvas,
				x,
				slotY,
				w,
				h,
				theme.popup:Lerp(theme.text, hover * 0.04),
				theme.bar:Lerp(theme.text, hover * 0.03)
			)
			Paint.border(canvas, x, slotY, w, h, theme.popupLine:Lerp(theme.line, 0.5):Lerp(theme.outline, hover))
			Paint.rect(canvas, x, slotY, 2, h, edge)
			local top = slotY + pad - 1
			if toast.title ~= "" then
				textTop(
					painter,
					x + pad + 2,
					top,
					fitText(painter, toast.title, w - pad * 2 - 3, metrics.text, "semibold"),
					metrics.text,
					"semibold",
					theme.text
				)
				top += titleH
			end
			for _, line in lines do
				textTop(painter, x + pad + 2, top, line, metrics.small, "regular", theme.subtext)
				top += lineH
			end

			local left = math.clamp(1 - (now - toast.born) / toast.duration, 0, 1)
			canvas.runOut = toast.born + toast.duration
			Paint.rect(canvas, x + 2, slotY + h - 2, (w - 3) * left, 1, edge, 0.75)
			canvas.runOut = 0

			local solidAt = if still then shownAt else shownAt + Anim.TOAST / 2
			local slot = { x = x, y = slotY, w = w, h = h, index = index, window = window }
			table.insert(live, slot)
			if now >= solidAt then
				table.insert(solid, slot)
			else
				self:wake(solidAt)
			end
			self:wake(toast.born + toast.duration)
			y -= 8
		end
		canvas.scope = nil

		for _, ghost in ghosts do
			local covered = false
			for _, slot in live do
				if
					ghost.x < slot.x + slot.w
					and slot.x < ghost.x + ghost.w
					and ghost.y < slot.y + slot.h
					and slot.y < ghost.y + ghost.h
				then
					covered = true
					break
				end
			end
			if not covered then
				self:addShield(ghost.x, ghost.y, ghost.w, ghost.h)
				self:addRegion(
					"toast",
					ghost.x,
					ghost.y,
					ghost.w,
					ghost.h,
					ghost.window,
					nil,
					ghost.index
				)
			end
		end
		for _, slot in solid do
			self:addShield(slot.x, slot.y, slot.w, slot.h)
			self:addRegion("toast", slot.x, slot.y, slot.w, slot.h, slot.window, nil, slot.index)
		end
	end

	function Runtime._drawPrompts(self: Runtime, painter: Painter): ()
		local canvas = self.canvas
		local gone = self.promptsGone
		if #gone > 0 then
			for _, entry in gone do
				if entry.shownAt and not entry.window.settings.reduceMotion then
					canvas.exits[entry] = { duration = Anim.TOAST, dx = 0, dy = 8, delay = 0 }
				end
			end
			table.clear(gone)
		end
		local prompts = self.prompts
		if #prompts == 0 then
			return
		end
		Paint.layer(canvas, (#self.windows + 1) * 10000 + 5000)
		local margin = Config.WINDOW_MARGIN
		local safe = self.safe
		local left, right = safe.x + margin, safe.x + safe.w - margin
		for _, window in self.windows do
			if window.docked and window.opened then
				right = math.min(right, window.rect.x - margin)
			end
		end
		local measure = self.measure
		local now = os.clock()
		local hover = self.hoverRegion
		local y = safe.y + safe.h - Config.PROMPT_BOTTOM
		for _, entry in prompts do
			local window = entry.window
			if window.destroyed then
				continue
			end
			local theme, metrics = window.theme, window.metrics
			painter.theme = theme
			painter.metrics = metrics
			painter.window = window
			local touch = metrics.touch
			local pad = 12
			local small = metrics.small
			local smallFont = fontFor("regular", small)
			local lineH = math.ceil(measure:height(small, smallFont)) + 2
			local titleH = math.ceil(measure:height(metrics.text, fontFor("semibold", metrics.text)))
			local chipH = if touch then 44 else 20
			local innerMax = math.max(80, math.min(420, right - left) - pad * 2)

			type KeyItem = { chipW: number, w: number, x: number, row: number }
			local items: { KeyItem } = {}
			local keysW = 0
			for index, key in entry.keys do
				local chipW = math.max(
					if touch then 44 else 26,
					textWidth(painter, key.key, metrics.mono, "mono") + 16
				)
				local itemW = chipW
					+ (if key.text ~= "" then 7 + textWidth(painter, key.text, small, "regular") else 0)
				items[index] = { chipW = chipW, w = itemW, x = 0, row = 1 }
				keysW += itemW + (if index > 1 then 14 else 0)
			end
			local innerW = math.min(keysW, innerMax)
			if entry.title ~= "" then
				innerW = math.max(innerW, textWidth(painter, entry.title, metrics.text, "semibold"))
			end
			for _, line in entry.lines do
				innerW =
					math.max(innerW, textWidth(painter, string.sub(line, 1, 400), small, "regular"))
			end
			innerW = math.clamp(innerW, 60, innerMax)
			local lines: { string } = {}
			for _, line in entry.lines do
				for _, part in measure:wrap(line, innerW, small, smallFont) do
					table.insert(lines, part)
				end
			end
			local rowX, row = 0, 1
			for _, item in items do
				if rowX > 0 and rowX + item.w > innerW then
					rowX = 0
					row += 1
				end
				item.x = rowX
				item.row = row
				rowX += item.w + 14
			end
			local keyRows = if #items > 0 then row else 0
			local above = (if entry.title ~= "" then titleH + 2 else 0) + #lines * lineH
			local h = pad
				- 3
				+ above
				+ (if keyRows > 0
					then (if above > 0 then 9 else 0) + keyRows * chipH + (keyRows - 1) * 6
					else 0)
				+ pad
				- 2
			local w = innerW + pad * 2
			local x = math.round((left + right) / 2 - w / 2)

			local cardsTop = self.cardsTop
			if cardsTop and x < self.cardsRight and x + w > self.cardsLeft then
				y = math.min(y, cardsTop - 8)
			end
			y -= h
			if y < safe.y then
				break
			end
			local still = window.settings.reduceMotion
			if entry.shownAt == nil then
				entry.shownAt = now
				if not still then
					canvas.enters[entry] = { duration = Anim.TOAST, dx = 0, dy = 8, delay = 0 }
				end
			end
			canvas.scope = entry
			Paint.group(canvas, entry)

			local top = window:_anim(entry, "y", y, Anim.TOAST, true)
			Paint.surface(canvas, x, top, w, h, theme.popup, theme.bar)
			Paint.border(canvas, x, top, w, h, theme.popupLine:Lerp(theme.line, 0.5))
			local cursor = top + pad - 3
			if entry.title ~= "" then
				textTop(
					painter,
					x + pad,
					cursor,
					fitText(painter, entry.title, innerW, metrics.text, "semibold"),
					metrics.text,
					"semibold",
					theme.text
				)
				cursor += titleH + 2
			end
			for _, line in lines do
				textTop(painter, x + pad, cursor, line, small, "regular", theme.subtext)
				cursor += lineH
			end
			if keyRows > 0 and above > 0 then
				cursor += 9
			end
			for index, item in items do
				local key = entry.keys[index]
				local itemX = x + pad + item.x
				local itemY = cursor + (item.row - 1) * (chipH + 6)
				local clickable = key.callback ~= nil or touch
				local slot = #self.promptSlots + 1
				local hovered = clickable
					and hover ~= nil
					and self.press == nil
					and hover.kind == "promptKey"
					and hover.index == slot
				local glow = window:_anim(entry, `glow{index}`, if hovered then 1 else 0, Anim.HOVER)
				local press, pressTween =
					self:flash(entry, `key{index}`, if still then 0 else Anim.PRESS)
				Paint.rect(
					canvas,
					itemX,
					itemY,
					item.chipW,
					chipH,
					if clickable then theme.barTop:Lerp(theme.text, 0.03 + glow * 0.04) else theme.field
				)
				local groupTween = canvas.tween
				if pressTween >= 0 then
					canvas.tween = pressTween
				end
				Paint.rect(canvas, itemX, itemY, item.chipW, chipH, theme.press, press)
				canvas.tween = groupTween
				Paint.border(
					canvas,
					itemX,
					itemY,
					item.chipW,
					chipH,
					if clickable then theme.outline:Lerp(theme.accent, glow * 0.6) else theme.fieldBorder
				)
				local middle = itemY + chipH / 2
				local keyW = textWidth(painter, key.key, metrics.mono, "mono")
				textAt(
					painter,
					itemX + (item.chipW - keyW) / 2,
					middle,
					key.key,
					metrics.mono,
					"mono",
					theme.text
				)
				textAt(painter, itemX + item.chipW + 7, middle, key.text, small, "regular", theme.text)
				if clickable then
					self.promptSlots[slot] = { prompt = entry, key = index }
					self:addShield(itemX, itemY, item.w, chipH)
					self:addRegion("promptKey", itemX, itemY, item.w, chipH, window, nil, slot)
				end
			end
			y -= 8
		end
		canvas.scope = nil
	end

	function Runtime._build(self: Runtime): ()
		self.regionCount = 0
		self.shieldCount = 0
		self.builds += 1
		table.clear(self.taskSlots)
		table.clear(self.promptSlots)
		local canvas = self.canvas
		Paint.begin(canvas)
		local painter = self.painter
		local slot = 0
		for index, window in self.windows do
			if window.destroyed then
				continue
			end
			painter.theme = window.theme
			painter.metrics = window.metrics
			painter.window = window
			painter.base = index * 10000
			local ok, err = try(window._build, window, painter)

			Paint.endLane(canvas)
			self.laneWindow = nil
			if not ok then
				self:_warnOnce(`build {window.id}`, `drawing {window.title} failed: {err}`)
			end
			if not window.opened then
				slot += 1
				Paint.layer(canvas, painter.base + 6000)
				local drawn, problem = try(window._drawWatermark, window, painter, slot)
				if not drawn then
					self:_warnOnce(
						`mark {window.id}`,
						`drawing {window.title}'s panel failed: {problem}`
					)
				end
			end
		end
		local drawn, problem = try(self._drawToasts, self, painter)
		if not drawn then
			self:_warnOnce("cards", `drawing the cards failed: {problem}`)
		end
		canvas.scope = nil
		drawn, problem = try(self._drawPrompts, self, painter)
		if not drawn then
			self:_warnOnce("prompts", `drawing the key prompts failed: {problem}`)
		end
		canvas.scope = nil
		self:_drawKeypad(painter)
	end

	function Runtime._scrollFast(self: Runtime, now: number): boolean
		for _, window in self.windows do
			if window.destroyed or not window.opened then
				continue
			end
			local page = window:_currentPage()
			if page and math.round(page.scroll) ~= page.drawnScroll then
				if not window:_scrollFast(now) then
					return false
				end
			end
		end
		return true
	end

	function Runtime._step(self: Runtime, dt: number): ()
		local started = os.clock()
		local now = started
		self.now = now
		self.frame += 1

		if #self.deferred > 0 then
			setIdentity()
			local deferred = self.deferred
			self.deferred = {}
			for _, fn in deferred do
				local ok, err = try(fn)
				if not ok then
					report(`deferred call failed: {err}`)
				end
			end
		end
		if self.destroyed then
			return
		end
		if self.viewportDirty then
			self.viewportDirty = false
			self:_readViewport()
		end

		local press = self.press
		if press then
			local state = press.input.UserInputState
			if state ~= Enum.UserInputState.Begin and state ~= Enum.UserInputState.Change then
				self:_touchEnded(press.input, state ~= Enum.UserInputState.End)
			end
		end
		self:_pollMouse()
		self:_repeatTyping(now)

		local tipFor = self.tipFor
		if tipFor and now >= self.tipAt then
			local window = self.tipWindow
			local page = window and window:_currentPage()
			if
				self.drag ~= nil
				or self.press ~= nil
				or self.flingVelocity ~= 0
				or (page ~= nil and page.scroll ~= page.scrollTarget)
			then
				self.tipAt = now + Config.TIP_DELAY
			else
				self.tipFor = nil
				self.tipWindow = nil
				if window and window.opened and not window.destroyed and not tipFor.destroyed then
					window:_setTip(tipFor)
				end
			end
		end

		local holding = self.press
		if
			holding
			and holding.mode == "pending"
			and not holding.held
			and holding.tipControl ~= nil
			and now - holding.began >= Config.TIP_HOLD
		then
			local window = holding.window
			local control = holding.tipControl
			if window and control and window:_tipText(control) ~= nil then
				holding.held = true
				window:_setTip(control)
			end
		end
		local step = math.min(dt, Config.MAX_FRAME_TIME)
		self.frameDt = step
		self:_fling(step)

		local animating = false
		for _, window in self.windows do
			if window:_animate(step) then
				animating = true
			end
		end
		self.animating = animating
		if now >= self.wakeAt then
			self.dirty = true
		end

		for _, window in self.windows do
			if now >= window.barFadeAt then
				window.barFadeAt = math.huge
				self.dirty = true
			end
		end
		self:_stepToasts(now)

		local moved = self.scrollMoved
		self.scrollMoved = false
		if moved and not self.dirty and not animating then
			moved = not self:_scrollFast(now)
		end
		if self.dirty or animating or moved then
			self.dirty = false
			self.wakeAt = math.huge
			self:_build()
			setIdentity()
			self.renderer.present(self.canvas)
			if self.renderer.stale() then
				self:wake(now + 1)
			end

			self:wake(self.renderer.due())
			self:_syncGui()

			if not self:_touchedRecently() and self.drag == nil and UserInputService.MouseEnabled then
				self:_setHover(UserInputService:GetMouseLocation())
			end
		end
		local spent = os.clock() - started
		self.statFrames += 1
		self.statTotal += spent
		if spent > self.statWorst then
			self.statWorst = spent
		end
		if now - self.statSince >= 1 then
			local tweens = self.renderer.tweens()
			self.lastStats = {
				frames = self.statFrames,
				average = self.statTotal / math.max(1, self.statFrames) * 1000,
				worst = self.statWorst * 1000,
				commands = self.canvas.count,
				objects = self.renderer.objects(),
				tweens = tweens - self.statTweens,
				renderer = self.renderer.name,
				font = fontLabel(),
			}
			for _, listener in self.statsListeners do
				spawnCallback("stats", listener, table.clone(self.lastStats))
			end
			self.statFrames = 0
			self.statTotal = 0
			self.statWorst = 0
			self.statTweens = tweens
			self.statSince = now
		end
	end

	function Runtime._removeWindow(self: Runtime, window: Window): ()
		local index = table.find(self.windows, window)
		if index then
			table.remove(self.windows, index)
		end

		self.renderer.dropLane(window:_key("lane1"))
		self.renderer.dropLane(window:_key("lane2"))
		if self.focused and rawequal(self.focused, window) then
			self.focused = self.windows[#self.windows]
		end
		local editing = self.editing
		if editing and rawequal(editing.window, window) then
			self:finishEdit(false)
		end
		local capturing = self.capturing
		if capturing and rawequal(capturing.section.page.window, window) then
			self:endCapture()
		end
		local drag = self.drag
		if drag and rawequal(drag.window, window) then
			self.drag = nil
		end
		local press = self.press
		if press and press.window and rawequal(press.window, window) then
			self.press = nil
		end
		if self.flingWindow and rawequal(self.flingWindow, window) then
			self.flingVelocity = 0
			self.flingWindow = nil
		end
		local hover = self.hoverRegion
		if hover and hover.window and rawequal(hover.window, window) then
			self.hoverRegion = nil
		end
		self:bindNavigation()
		self.dirty = true
		if #self.windows == 0 then
			self:Destroy()
		end
	end

	function Runtime.Destroy(self: Runtime): ()
		if self.destroyed then
			return
		end

		self.destroyed = true
		for index = #self.windows, 1, -1 do
			local window = self.windows[index]
			if not window.destroyed then
				window:Destroy()
			end
		end
		self.held = nil
		self.editing = nil
		self.capturing = nil
		pcall(ContextActionService.UnbindAction, ContextActionService, self.navAction)
		pcall(ContextActionService.UnbindAction, ContextActionService, self.captureAction)
		pcall(ContextActionService.UnbindAction, ContextActionService, self.linkAction)
		self:_holdMouse(false)
		self.renderer.destroy()
		local genv = getgenv()
		local shared = genv[Config.GENV_KEY]
		if type(shared) == "table" and rawequal(shared.runtime, self) then
			genv[Config.GENV_KEY] = nil
		end
		local janitor = self.janitor
		self:defer(function()
			janitor:destroy()
		end)
	end

	local function newRuntime(folder: string): Runtime

		setIdentity()
		local self = setmetatable({} :: RuntimeFields, Runtime)
		self.windows = {}
		self.focused = nil
		self.janitor = newJanitor()
		self.canvas = newCanvas()
		self.measure = newTextMeasure()
		self.painter = {
			canvas = self.canvas,
			theme = Themes[1],
			metrics = metricsFor("Balanced", false),
			measure = self.measure,
			runtime = self,
			window = nil :: any,
			base = 0,
		}
		self.regions = {}
		self.regionCount = 0
		self.shields = {}
		self.shieldCount = 0
		self.deferred = {}
		self.dirty = true
		self.animating = false
		self.wakeAt = math.huge
		self.now = os.clock()
		self.frame = 0
		self.frameDt = 0
		self.viewport = Config.VIEWPORT_FALLBACK
		self.viewportDirty = true
		self.viewportSignature = ""
		self.inset = Config.INSET_FALLBACK
		self.safe = { x = 0, y = 0, w = Config.VIEWPORT_FALLBACK.X, h = Config.VIEWPORT_FALLBACK.Y }
		self.touchOffset = Vector2.new(0, Config.INSET_FALLBACK)
		self.touchDevice = isTouchDevice()
		self.windowFocused = true
		local focusKnown, active = pcall(function(): boolean
			return iswindowactive()
		end)
		if focusKnown and type(active) == "boolean" then
			self.windowFocused = active
		end
		self.bound = false
		self.boundSignature = ""
		self.mouseDown = false
		self.mousePoint = nil
		self.mouseHeld = false
		self.mouseFreed = nil
		self.catcherShown = false
		self.pressAt = 0
		self.mouse2At = 0
		self.menuWheelAt = 0
		self.mouseOffset = nil
		self.liveSeen = nil
		self.ownSeen = nil
		self.mouseFrozen = false
		self.frozenCount = 0
		self.frozenFrame = -1
		self.iconBefore = nil

		self.navAction = randomName()
		self.captureAction = randomName()
		self.mouseAction = randomName()
		self.builds = 0
		self.navFrame = -1
		self.lastTouchAt = -math.huge
		self.flingVelocity = 0
		self.scrollMoved = false
		self.laneWindow = nil
		self.laneNeed = 0
		self.scrollPending = 0
		self.editCounter = 0
		self.editAction = randomName()
		self.repeatKey = nil
		self.repeatPad = nil
		self.repeatAt = 0
		self.capsOn = false
		self.padKeys = {}
		self.padOwners = {}
		self.clickAt = 0
		self.clickX = 0
		self.focusId = 0
		self.capturedAt = 0
		self.pressX = nil
		self.tipFor = nil
		self.tipWindow = nil
		self.tipAt = 0
		self.linked = setmetatable({}, { __mode = "k" }) :: any
		self.linkAction = randomName()
		self.linkSignature = ""
		self.captureLink = false
		self.captureNote = nil
		self.captureConflict = nil
		self.wheelAt = 0
		self.wheelCarry = 0
		self.fontEpoch = 0
		self.toasts = {}
		self.tasks = {}
		self.prompts = {}
		self.promptsGone = {}
		self.taskSlots = {}
		self.cardsTop = nil
		self.cardsLeft = 0
		self.cardsRight = 0
		self.promptSlots = {}
		self.icons = {}
		self.pictures = {}
		self.statsListeners = {}
		self.anims = setmetatable({}, { __mode = "k" }) :: any
		self.statTweens = 0
		self.statFrames = 0
		self.statTotal = 0
		self.statWorst = 0
		self.statSince = os.clock()
		self.lastStats = {
			frames = 0,
			average = 0,
			worst = 0,
			commands = 0,
			objects = 0,
			tweens = 0,
			renderer = "gui",
			font = fontLabel(),
		}
		self.warned = {}
		self.destroyed = false
		self.gui = newGuiBridge(self.janitor)
		local gui = self.gui
		if gui then
			for _, frame in { gui.origin, gui.safeTopLeft, gui.safeBottomRight } do
				if frame then
					self.janitor:give(
						frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
							self.viewportDirty = true
						end)
					)
				end
			end
		end
		if gui and gui.input then
			local box: TextBox = gui.input
			self.janitor:give(box:GetPropertyChangedSignal("Text"):Connect(function()
				self:_onEditText(box.Text)
			end))
			local function cursorMoved()
				self:_onEditCursor(box.CursorPosition, box.SelectionStart)
			end
			self.janitor:give(box:GetPropertyChangedSignal("CursorPosition"):Connect(cursorMoved))
			self.janitor:give(box:GetPropertyChangedSignal("SelectionStart"):Connect(cursorMoved))
			self.janitor:give(box.FocusLost:Connect(function(enterPressed: boolean, cause: InputObject?)
				self:_onFocusLost(enterPressed, cause)
			end))
		end
		self.renderer = newGuiRenderer(gui)

		if type(getcustomasset) == "function" then
			local icons = `{folder}/icons`
			pcall(function()
				if not isfolder(icons) then
					makefolder(icons)
				end
			end)
			for name, bytes in ICON_BYTES do
				local path = `{icons}/{name}.png`
				local read, old = pcall(readfile, path)
				local ok, url = pcall(function(): string
					if not read or old ~= bytes then
						writefile(path, bytes)
					end
					return getcustomasset(path)
				end)
				if ok and type(url) == "string" and url ~= "" then
					self.icons[name] = url
				else
					report(`the {name} icon could not be loaded: its glyph is drawn instead`)
				end
			end

			local pictures: { [string]: { width: number, height: number, make: () -> string } } = {
				pickWhite = {
					width = 64,
					height = 1,
					make = function(): string
						return fadePng(true)
					end,
				},
				pickBlack = {
					width = 1,
					height = 64,
					make = function(): string
						return fadePng(false)
					end,
				},
				pickHue = {
					width = 256,
					height = 1,
					make = function(): string
						return huePng(256)
					end,
				},

				profileMask = {
					width = 64,
					height = 64,
					make = function(): string
						return roundMaskPng(64)
					end,
				},
			}
			for name, picture in pictures do
				local path = `{icons}/{name}_{PICTURES_VERSION}.png`
				local ok, url = pcall(function(): string
					local read, old = pcall(readfile, path)
					if
						not read
						or type(old) ~= "string"
						or #old ~= pngSize(picture.width, picture.height)
					then
						writefile(path, picture.make())
					end
					return getcustomasset(path)
				end)
				if ok and type(url) == "string" and url ~= "" then
					self.icons[name] = url
				else
					report(`the {name} picture could not be made: it is drawn without it`)
				end
			end
		end

		if gui then
			local host = gui.host
			self.janitor:give(task.spawn(function()
				setIdentity()
				local labels: { Instance } = {}
				for _, font in FONTS do
					local label = Instance.new("TextLabel")
					quietShape(label)
					label.Font = font
					label.Text = "Ag09"
					label.Visible = false
					label.Parent = host
					table.insert(labels, label)
				end

				for name, url in self.icons do
					local image = Instance.new("ImageLabel")
					quietShape(image)
					image.Image = url
					image.Visible = false
					image.Parent = host
					table.insert(labels, image)
				end
				local broken: { [string]: boolean } = {}
				pcall(function()
					ContentProvider:PreloadAsync(
						labels,
						function(content: string, status: Enum.AssetFetchStatus)
							if status ~= Enum.AssetFetchStatus.Success then
								for name, url in self.icons do
									if url == content then
										broken[name] = true
									end
								end
							end
						end
					)
				end)
				for name in broken do
					self.icons[name] = nil
					report(`the {name} icon did not load: its glyph is drawn instead`)
				end
				setIdentity()
				for _, label in labels do
					pcall(function()
						label:Destroy()
					end)
				end
				if not self.destroyed then
					self.measure:clear()
					self.fontEpoch += 1
					self.dirty = true
				end
			end))
		end

		self.janitor:give(RunService.RenderStepped:Connect(function(dt: number)
			local ok, err = try(self._step, self, dt)
			if not ok then
				self:_warnOnce("frame", `frame failed: {err}`)
			end
		end))
		self:_watchCamera()
		self.janitor:give(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
			self:_watchCamera()
		end))
		self.janitor:give(function()
			local connection = self.cameraConnection
			if connection then
				connection:Disconnect()
			end
		end)
		self.janitor:give(
			UserInputService.InputBegan:Connect(function(input: InputObject, gameProcessed: boolean)
				self:_onInputBegan(input, gameProcessed)
			end)
		)
		self.janitor:give(UserInputService.InputChanged:Connect(function(input: InputObject)
			self:_onInputChanged(input)
		end))
		self.janitor:give(UserInputService.InputEnded:Connect(function(input: InputObject)
			self:_onInputEnded(input)
		end))
		self.janitor:give(UserInputService.WindowFocused:Connect(function()
			self.windowFocused = true
		end))
		self.janitor:give(UserInputService.WindowFocusReleased:Connect(function()
			self.windowFocused = false
			self.repeatKey = nil
		end))
		self:_readViewport()
		return self
	end

	local function getRuntime(folder: string): Runtime
		local genv = getgenv()
		local shared = genv[Config.GENV_KEY]
		if type(shared) == "table" then
			local existing = shared.runtime
			if existing and not existing.destroyed and type(shared.version) == "number" then
				if shared.version == VERSION then
					return existing
				elseif shared.version > VERSION then

					report("A newer Veyra is running: this script uses its own older copy")
					return newRuntime(folder)
				end
			end
			if existing and not existing.destroyed then
				report("Replacing an older Veyra - re-run other scripts that use it")
				local ok, err = try(function()
					existing:Destroy()
				end)
				if not ok then
					report(`could not unload the older Veyra (two may draw): {err}`)
				end
			end
		end
		local runtime = newRuntime(folder)
		genv[Config.GENV_KEY] = { version = VERSION, runtime = runtime }
		return runtime
	end

	function Window._buildSettings(self: Window): ()
		local tab = newTab(self, Config.SETTINGS_TAB, true)
		table.insert(self.tabs, tab)
		self.settingsTab = tab
		local page = tab:_page()
		local settings = self.settings
		local function changed(): ()
			self:_applySettings()
			self:_queueSave()
		end
		local look = page:section("Look")

		local function showColors(): ()
			for key, row in self.themeRows do
				row:set((self.theme :: any)[key])
			end
		end
		local themeRow = look:dropdown("Theme", themeChoices(), settings.theme, function(value: any)
			settings.theme = value
			self.themeShift = true
			changed()
			showColors()
		end)
		look:dropdown("Accent", accentNames(), settings.accent, function(value: any)
			settings.accent = value
			self.themeShift = true
			changed()
			showColors()
		end, {
			description = "Colors switches, sliders and the open tab.",
		})

		local function useColors(colors: { [string]: string }): ()
			settings.custom = colors
			settings.theme = "Custom"
			themeRow:set("Custom")
			self.themeShift = true
			changed()
			showColors()
		end
		local colors = look:submenu("Theme colors", {
			description = "Changing a color switches to the Custom theme.",
		})
		local colorRows = colors:section("Colors")
		for _, field in THEME_FIELDS do
			local key = field.key
			self.themeRows[key] = colorRows:colorpicker(
				field.label,
				(self.theme :: any)[key],
				function(color: Color3)
					if settings.theme ~= "Custom" then

						local start: { [string]: string } = {}
						for _, other in THEME_FIELDS do
							start[other.key] = ((self.theme :: any)[other.key] :: Color3):ToHex()
						end
						settings.custom = start
						settings.theme = "Custom"
						themeRow:set("Custom")
					end
					settings.custom[key] = color:ToHex()
					self:_applyColors()
					self:_queueSave()
				end
			)
		end
		local share = colors:section("Share")
		local loadCode: Control? = nil
		local copyRow: Control? = nil
		copyRow = share:button("Copy theme code", function()
			local code = themeCode(self.theme)
			if type(setclipboard) == "function" and try(function()
				setclipboard(code)
			end) then
				if copyRow then
					copyRow:flash("Copied")
				end
			else
				self:notify(
					"Copying is not possible here.",
					{ title = "Could not copy", kind = "error" }
				)
			end
		end)

		loadCode = share:input("Load a theme code", "", function(text: string)
			if text == "" then
				return
			end
			local loaded = readThemeCode(text)
			if loaded == nil then
				self:notify("That is not a theme code.", { title = "Could not load", kind = "error" })
				return
			end
			if loadCode then
				loadCode:set("")
			end
			useColors(loaded)
			self:notify("The custom theme now uses it.", { title = "Theme loaded", kind = "done" })
		end, {
			placeholder = if self.typingMode == "keys" then "Type a code" else "Paste a code",
			paste = true,
		})

		local fileRow: Control? = nil
		fileRow = share:button("Load from file", function()
			local text = Store.readImport(self.folder)
			local code = text and string.match(text, "[Vv][Yy]1%-%x+")
			local loaded = code and readThemeCode(code)
			if loaded == nil then
				self:notify(
					"Put the code in a file named import.txt in Veyra's themes folder, then press again.",
					{ title = "No theme code found", kind = "warning" }
				)
				return
			end
			useColors(loaded)
			if fileRow then
				fileRow:flash("Loaded")
			end
		end, { description = "For codes too long to paste." })
		local saved = colors:section("Saved themes")
		local NONE = "Choose a theme"
		local function savedChoices(): { string }
			local names = Store.listThemes(self.folder)
			table.insert(names, 1, NONE)
			return names
		end
		local savedRow: Control? = nil
		local saveAs: Control? = nil
		saveAs = saved:input("Save as", "", function(text: string)
			local name = cleanThemeName(text)
			if name == "" then
				self:notify(
					"Give the theme a name with letters or digits.",
					{ title = "Not saved", kind = "warning" }
				)
				return
			end
			local replaced = false
			for _, existing in Store.listThemes(self.folder) do
				if string.lower(existing) == string.lower(name) then
					replaced = true
				end
			end
			if Store.saveTheme(self.folder, name, themeCode(self.theme)) then
				if savedRow then
					savedRow:setChoices(savedChoices())
					savedRow:set(NONE)
				end
				if saveAs then
					saveAs:set("")
				end
				self:notify(
					if replaced then `{name} now holds the colors in use.` else `Saved as {name}.`,
					{ title = if replaced then "Theme replaced" else "Theme saved", kind = "done" }
				)
			else
				self:notify("The theme could not be saved.", { title = "Not saved", kind = "error" })
			end
		end, {
			placeholder = "A name for the colors in use",
			description = "A name already saved is replaced.",
		})
		savedRow = saved:dropdown("Load a saved theme", savedChoices(), NONE, function(value: any)
			if value == NONE then
				return
			end
			local code = Store.readTheme(self.folder, value)
			local loaded = code and readThemeCode(code)
			if loaded == nil then
				self:notify(
					"That saved theme could not be read.",
					{ title = "Could not load", kind = "error" }
				)
				return
			end
			if savedRow then
				savedRow:set(NONE)
			end
			useColors(loaded)
			self:notify(`{value} is in use.`, { title = "Theme loaded", kind = "done" })
		end, { search = true })
		look:dropdown("Density", Choices.density, settings.density, function(value: any)
			settings.density = value
			changed()
		end, { description = "Touch layout overrides this on touch screens." })
		look:dropdown("Window", Choices.opacity, settings.opacity, function(value: any)
			settings.opacity = value
			changed()
		end, {
			description = "See-through scrolls a row at a time.",
		})
		local behavior = page:section("Behavior")
		behavior:toggle("Reduce motion", settings.reduceMotion, function(on: boolean)
			settings.reduceMotion = on
			changed()
		end)
		behavior:dropdown("Scrolling", Choices.scroll, settings.scroll, function(value: any)
			settings.scroll = value
			changed()
		end, { description = "Row by row moves one row at a time." })
		behavior:dropdown(
			"Scroll speed",
			Choices.scrollSpeed,
			settings.scrollSpeed,
			function(value: any)
				settings.scrollSpeed = value
				changed()
			end,
			{
				description = "Try Slow on a laptop.",
			}
		)
		behavior:dropdown(
			"Touch layout",
			Choices.touchLayout,
			settings.touchLayout,
			function(value: any)
				settings.touchLayout = value
				changed()
			end,
			{ description = "Auto uses big rows on phones and tablets." }
		)
		local keys = page:section("Keys")
		local toggleBinding = self.bindings.toggle and self.bindings.toggle[1]
		keys:keybind(
			"Open and close",
			if toggleBinding then toggleBinding.key else nil,
			function(key: Enum.KeyCode?)
				settings.keys.toggle = if key then { key.Name } else {}
				self.bindings = bindingsFor(settings, nil)
				self.runtime:bindNavigation()
				self:_queueSave()
				markDirty(self)
			end,
			{
				description = "Del clears it. The corner panel still opens the window.",
			}
		)
		local windowSection = page:section("Window")
		windowSection:button("Reset position and size", function()
			settings.winX = nil
			settings.winY = nil
			settings.winW = nil
			settings.winH = nil
			settings.minimized = false
			self.minimized = false
			self:_place()
			self:_queueSave()
			markDirty(self)
		end)
		windowSection:button("Unload", function()
			self:Destroy()
		end, {
			confirm = true,
			description = "Closes the menu until you run the script again.",
		})
		page:section("About"):label(`Veyra {VERSION}, build {BUILD}`)
	end

	local function newWindow(runtime: Runtime, options: WindowOptions?): Window
		local self = setmetatable({} :: WindowFields, Window)
		local id = (options and options.id) or "Veyra"
		self.runtime = runtime
		self.id = id
		self.title = (options and options.title) or "Veyra"
		self.typingMode = if options and options.typing == "keys" then "keys" else "box"
		self.subtitle = (options and options.subtitle) or ""
		self.folder = (options and options.folder) or `{Config.FOLDER}/{id}`
		local settings, hadSave = Store.load(self.folder, options and options.theme)
		self.settings = settings
		self.hadSave = hadSave
		self.bindings = bindingsFor(settings, (options and options.key) or Config.DEFAULT_KEY)
		self.tabs = {}
		self.tabIndex = 1
		self.lastTab = 1
		self.stripUnmarked = false
		self.tabOffset = 1
		self.pageOffset = 1
		self.stack = {}
		self.opened = false
		self.minimized = false
		self.keys = {}
		self.drawnOpen = false
		self.drawnFolded = false
		self.drawnSearch = false
		self.drawnPopup = nil
		self.pageEnter = false
		self.popupGhosts = {}
		self.chipTexts = setmetatable({}, { __mode = "k" }) :: any
		self.picking = nil
		self.reveal = nil
		self.revealUntil = 0
		self.appearing = setmetatable({}, { __mode = "k" }) :: any
		self.rowSpots = setmetatable({}, { __mode = "k" }) :: any
		self.laneSlot = 1
		self.lanePage = nil
		local function rowLane(): RowLane
			return {
				info = {
					x = 0,
					y = 0,
					w = 0,
					h = 0,
					ox = 0,
					oy = 0,
					z = 0,
					motion = nil,
					moves = false,
					enters = false,
				},
				used = false,
				liftX = 0,
				liftY = 0,
			}
		end
		self.rowLanes = { rowLane(), rowLane() }
		self.laneShift = 0
		self.laneTop = 0
		self.laneBottom = 0
		self.laneClear = 0
		self.laneMotionUntil = 0
		self.barFadeAt = math.huge
		self.fastScroll = {
			ok = false,
			build = -1,
			page = nil,
			layout = nil,
			scroll = 0,
			over = 0,
			top = 0,
			bottom = 0,
			zone = 0,
			strength = 0,
			fade = {},
			fadeFixed = false,
			strip = {},
			maxScroll = 0,
			contentH = 0,
			lane = nil,
			ox = 0,
			oy = 0,
			barKey = nil,
			barPart = 0,
			barX = 0,
			barH = 0,
		}
		self.tip = nil
		self.slideRows = false
		self.snapRows = false
		self.themeShift = false
		self.drawnPicking = nil
		self.drawnTip = nil
		self.crossTexts = setmetatable({}, { __mode = "k" }) :: any
		self.edgeAt = 0
		self.sliderRooms = setmetatable({}, { __mode = "k" }) :: any
		self.sliderGlides = setmetatable({}, { __mode = "k" }) :: any
		self.sliderFollowing = setmetatable({}, { __mode = "k" }) :: any
		self.sliderColumn = 0
		self.rowsAt = 0
		self.rect = { x = 0, y = 0, w = Config.WINDOW_W, h = Config.WINDOW_H }
		self.docked = false
		self.touchLayout = false
		self.fillsMoving = false
		self.armed = nil
		self.popup = nil
		self.settingsTab = nil
		self.saveQueued = false
		self.contentRect = { x = 0, y = 0, w = 0, h = 0 }
		self.sliderBars = {}
		self.headerSlots = {}
		self.sectionCounter = 0
		self.foldingRows = false
		self.searchWidth = 0
		self.themeRows = {}
		self.statuses = {}
		self.profile = nil
		self.highlightOwner = nil
		self.highlightValue = nil
		self.janitor = newJanitor()
		self.themeListeners = {}
		self.destroyed = false
		self:_applySettings()
		if not (options and options.settings == false) then
			self:_buildSettings()
		end
		return self
	end

	function Window.tab(self: Window, name: string): Tab
		if type(name) ~= "string" or name == "" then
			fail(self.title, "a tab needs a name")
		end
		local tab = newTab(self, name, false)
		if self.destroyed then
			tab.destroyed = true
			return tab
		end
		for index, existing in self.tabs do
			if existing.name == name and not existing.builtin then
				local current = index == self.tabIndex
				existing:Destroy()
				table.insert(self.tabs, index, tab)
				if current then
					self.tabIndex = index
				elseif index <= self.tabIndex then
					self.tabIndex += 1
				end
				markDirty(self)
				return tab
			end
		end
		local settingsIndex = if self.settingsTab then table.find(self.tabs, self.settingsTab) else nil
		if settingsIndex then
			table.insert(self.tabs, settingsIndex, tab)
			if settingsIndex <= self.tabIndex and #self.tabs > 1 then

				self.tabIndex = if self.tabIndex == settingsIndex and settingsIndex == 1
					then 1
					else self.tabIndex + 1
			end
		else
			table.insert(self.tabs, tab)
		end
		markDirty(self)
		return tab
	end

	function Window.getTab(self: Window, name: string): Tab?
		for _, tab in self.tabs do
			if tab.name == name then
				return tab
			end
		end
		return nil
	end

	function Window.getKey(self: Window): Enum.KeyCode?
		if self.destroyed then
			return nil
		end
		local list = self.bindings.toggle
		local first = list and list[1]
		return if first then first.key else nil
	end

	function Page.isShowing(self: Page): boolean
		local window = self.window
		if self.destroyed or window.destroyed or not window.opened then
			return false
		end
		if window.minimized and not window.docked then
			return false
		end
		local current = window:_currentPage()
		return current ~= nil and rawequal(current, self)
	end

	function Page.open(self: Page): ()
		local window = self.window
		if self.destroyed or window.destroyed then
			return
		end
		local current = window:_currentPage()
		if not (current and rawequal(current, self)) then
			window:_goTo(self)
		end
		if window.minimized and not window.docked then
			window.minimized = false
			window.settings.minimized = false
			window:_queueSave()
		end
		window:open()
		markDirty(window)
	end

	function Window.setTitle(self: Window, title: string, subtitle: string?): ()
		self.title = title
		if subtitle ~= nil then
			self.subtitle = subtitle
		end
		markDirty(self)
	end

	function Window._fetchPicture(self: Window, link: string): ()
		local cache = self.runtime.pictures
		local known = cache[link]
		if known == false or known == "loading" then
			return
		end
		if type(known) == "string" then
			local profile = self.profile
			if profile and profile.picture == link then
				profile.shown = known
			end
			return
		end
		cache[link] = "loading"
		local folder = `{self.folder}/icons`

		local png = string.gsub(string.gsub(link, "%.webp", ".png", 1), "%.gif", ".png", 1)
		local name = string.sub(string.gsub(string.match(png, "^[^?]*") or png, "[^%w]", ""), -48)
		task.spawn(function(): ()
			setIdentity()
			local ok, result = pcall(function(): string
				local path = `{folder}/avatar_{name}.png`
				local saved = false
				pcall(function()
					saved = isfile(path)
				end)
				if not saved then
					local reply = request({ Url = png, Method = "GET" })
					local body = if type(reply) == "table" then reply.Body else nil
					if
						type(reply) ~= "table"
						or reply.StatusCode ~= 200
						or type(body) ~= "string"
						or string.sub(body, 1, 8) ~= "\x89PNG\x0d\x0a\x1a\x0a"
					then
						error(
							`the picture did not download ({if type(reply) == "table"
								then reply.StatusCode
								else "no reply"})`
						)
					end
					if not isfolder(folder) then
						makefolder(folder)
					end
					writefile(path, body)
				end
				return getcustomasset(path)
			end)
			if ok and type(result) == "string" and result ~= "" then
				cache[link] = result
				local profile = self.profile
				if profile and profile.picture == link and not self.destroyed then
					profile.shown = result
					markDirty(self)
				end
			else
				cache[link] = false
				report(`the profile picture could not be shown: {result}`)
			end
		end)
	end

	function Window.setProfile(self: Window, profile: Profile?): ()
		if self.destroyed then
			return
		end
		if profile == nil then
			self.profile = nil
			markDirty(self)
			return
		end
		if type(profile) ~= "table" then
			fail(self.title, "setProfile needs a table or nil")
		end
		if type(profile.name) ~= "string" then
			fail(self.title, "setProfile needs a name")
		end
		if profile.picture ~= nil and type(profile.picture) ~= "string" then
			fail(self.title, "setProfile: picture must be an image id")
		end
		if profile.endsAt ~= nil and type(profile.endsAt) ~= "number" then
			fail(self.title, "setProfile: endsAt must be a number (Unix seconds)")
		end
		local picture = profile.picture
		if picture == "" then
			picture = nil
		end
		local web = picture ~= nil and string.match(picture, "^https?://") ~= nil
		self.profile = {
			name = profile.name,
			picture = picture,
			endsAt = profile.endsAt,
			shown = if web then nil else picture,
		}
		if web and picture then
			self:_fetchPicture(picture)
		end
		markDirty(self)
	end

	function Window.getProfile(self: Window): Profile?
		local profile = self.profile
		if profile == nil or self.destroyed then
			return nil
		end
		return { name = profile.name, picture = profile.picture, endsAt = profile.endsAt }
	end

	function Window.notify(self: Window, text: string, opts: NotifyOptions?): ()
		if self.destroyed then
			return
		end
		if type(text) ~= "string" then
			fail(self.title, "notify needs text")
		end
		self.runtime:notify(self, text, opts)
	end

	function Window.getThemeColors(self: Window): { [string]: Color3 }
		return themeColors(self.theme)
	end

	function Window.onThemeChanged(self: Window, fn: (colors: { [string]: Color3 }) -> ()): () -> ()
		if type(fn) ~= "function" then
			fail(self.title, "onThemeChanged needs a function")
		end
		if self.destroyed then
			return function() end
		end
		local listeners = self.themeListeners
		table.insert(listeners, fn)
		return function()
			local index = table.find(listeners, fn)
			if index then
				table.remove(listeners, index)
			end
		end
	end

	function Window.onDestroy(self: Window, fn: () -> ()): ()
		if self.destroyed then
			local ok, err = try(fn)
			if not ok then
				report(`{self.title} cleanup failed: {err}`)
			end
			return
		end
		self.janitor:give(fn)
	end

	function Window.track(self: Window, item: unknown): ()
		if self.destroyed then
			local janitor = newJanitor()
			if janitor:give(item) then
				janitor:destroy()
			end
			return
		end
		if not self.janitor:give(item) then
			report(`{self.title}: track() got something it cannot clean up ({typeof(item)})`)
		end
	end

	function Window.Destroy(self: Window): ()
		if self.destroyed then
			return
		end
		local editing = self.runtime.editing
		if editing and rawequal(editing.window, self) then
			self.runtime:finishEdit(false)
		end
		self:close()
		self.destroyed = true
		for index = #self.tabs, 1, -1 do
			self.tabs[index]:Destroy()
		end
		if self.saveQueued then
			self.saveQueued = false
			Store.save(self.folder, self.settings)
		end
		table.clear(self.themeListeners)
		self.janitor:destroy()
		self.runtime:_removeWindow(self)
	end

	local Veyra = {}
	Veyra.VERSION = VERSION
	Veyra.BUILD = BUILD
	Veyra.themes = table.freeze(themeNames())
	Veyra.newJanitor = newJanitor

	function Veyra.new(options: WindowOptions?): Window
		if options ~= nil and type(options) ~= "table" then
			error("new() takes a table of options", 2)
		end
		local id = (options and options.id) or "Veyra"
		local folder = (options and options.folder) or `{Config.FOLDER}/{id}`
		local runtime = getRuntime(folder)
		for _, existing in table.clone(runtime.windows) do
			if existing.id == id and not existing.destroyed then
				existing:Destroy()
			end
		end
		if runtime.destroyed then
			runtime = getRuntime(folder)
		end
		local window = newWindow(runtime, options)
		table.insert(runtime.windows, window)
		runtime.focused = window
		if not (options and options.open == false) then
			window:open()
		end
		local key = actionLabel(window.bindings, "toggle")
		local how = if key then `{key} opens it` else "the panel in the corner opens it"
		report(`{window.title} loaded (version {VERSION} build {BUILD}) - {how}`)
		return window
	end

	function Veyra.stats(): Stats
		local shared = getgenv()[Config.GENV_KEY]
		local runtime = if type(shared) == "table" then shared.runtime else nil
		if runtime == nil or runtime.destroyed then
			return {
				frames = 0,
				average = 0,
				worst = 0,
				commands = 0,
				objects = 0,
				tweens = 0,
				renderer = "none",
				font = fontLabel(),
			}
		end
		return table.clone(runtime.lastStats)
	end

	function Veyra.onStats(fn: (stats: Stats) -> ()): () -> ()
		local shared = getgenv()[Config.GENV_KEY]
		local runtime = if type(shared) == "table" then shared.runtime else nil
		if runtime == nil or runtime.destroyed then
			report("onStats: make a window first (Veyra.new)")
			return function() end
		end
		table.insert(runtime.statsListeners, fn)
		return function()
			local index = table.find(runtime.statsListeners, fn)
			if index then
				table.remove(runtime.statsListeners, index)
			end
		end
	end

	table.freeze(Veyra)

	return Veyra
end)()

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

local CoreConfig = table.freeze({
	LOG_PREFIX = "[Corny]",
	PATH_TIMEOUT = 10,
})

type StopToken = { stopped: boolean }

local function try(fn: (...any) -> ...any, ...: any): (boolean, any)
	return pcall(fn, ...)
end

local function tryTraced(fn: (...any) -> ...any, ...: any): (boolean, any)
	return xpcall(fn, debug.traceback, ...)
end

type Logger = { info: (message: string) -> (), warn: (message: string) -> () }

local function newLogger(prefix: string): Logger
	return {
		info = function(message: string): ()
			print(`{prefix} {message}`)
		end,
		warn = function(message: string): ()
			warn(`{prefix} {message}`)
		end,
	}
end

local function log(message: string): ()
	print(`{CoreConfig.LOG_PREFIX} {message}`)
end

local function logWarn(message: string): ()
	warn(`{CoreConfig.LOG_PREFIX} {message}`)
end

local warnedKeys: { [string]: boolean } = {}

local function warnOnce(key: string, message: string): ()
	if warnedKeys[key] then
		return
	end
	warnedKeys[key] = true
	logWarn(message)
end

local function format1(value: number): string
	return string.format("%.1f", value)
end

local function format2(value: number): string
	return string.format("%.2f", value)
end

local function plural(count: number, word: string): string
	if count == 1 then
		return `{count} {word}`
	end
	return `{count} {word}s`
end

local function waitUntil(timeout: number, predicate: () -> boolean, stop: StopToken?): boolean
	local deadline = os.clock() + timeout
	while os.clock() < deadline do
		if stop and stop.stopped then
			return false
		end
		if predicate() then
			return true
		end
		RunService.Heartbeat:Wait()
	end
	return false
end

local function pause(seconds: number, stop: StopToken?): ()
	waitUntil(seconds, function(): boolean
		return false
	end, stop)
end

local function awaitEvent(
	connect: (done: () -> ()) -> () -> (),
	timeout: number,
	stop: StopToken?
): boolean
	local thread = coroutine.running()
	local finished = false
	local came = false
	local waiting = false
	local unhook: (() -> ())? = nil
	local beat: RBXScriptConnection? = nil
	local deadline = os.clock() + timeout
	local function finish(value: boolean): ()
		if finished then
			return
		end
		finished = true
		came = value
		if unhook then
			unhook()
		end
		if beat then
			beat:Disconnect()
		end
		if waiting and coroutine.status(thread) == "suspended" then
			task.spawn(thread)
		end
	end
	local release = connect(function()
		finish(true)
	end)
	unhook = release
	if finished then
		release()
		return came
	end
	beat = RunService.Heartbeat:Connect(function()
		if os.clock() >= deadline or (stop ~= nil and stop.stopped) then
			finish(false)
		end
	end)
	waiting = true
	coroutine.yield()
	return came
end

local function awaitSignal(
	signal: RBXScriptSignal,
	timeout: number,
	stop: StopToken?,
	accept: (() -> boolean)?
): boolean
	return awaitEvent(function(done: () -> ()): () -> ()
		local connection = signal:Connect(function()
			if accept == nil or accept() then
				done()
			end
		end)
		return function()
			connection:Disconnect()
		end
	end, timeout, stop)
end

local function awaitGone(
	model: Instance,
	container: Instance,
	timeout: number,
	stop: StopToken?
): boolean
	if model.Parent ~= container then
		return true
	end
	return awaitSignal(model.AncestryChanged, timeout, stop, function(): boolean
		return model.Parent ~= container
	end)
end

local function rootPart(): BasePart?
	local character = LocalPlayer.Character
	if character == nil then
		return nil
	end
	local root = character:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		return root
	end
	return nil
end

local function fire(remote: RemoteEvent, ...: any): ()
	local ok, err = try(remote.FireServer, remote, ...)
	if not ok then
		warnOnce(remote.Name, `{remote.Name} failed: {err}`)
	end
end

local function findChild(parent: Instance, name: string): Instance
	local child = parent:FindFirstChild(name) or parent:WaitForChild(name, CoreConfig.PATH_TIMEOUT)
	if child == nil then
		error(`{parent:GetFullName()}.{name} not found - run locate.lua and send locations.txt`, 0)
	end
	return child
end

local function findRemoteEvent(parent: Instance, name: string): RemoteEvent
	local child = findChild(parent, name)
	if child:IsA("RemoteEvent") then
		return child
	end
	error(`{child:GetFullName()} is a {child.ClassName}, not a RemoteEvent`, 0)
end

local VaultConfig = table.freeze({
	FOLDER = "Corny v2",
	V1_ROOT = "Corny",
	UI_FOLDER = "veyra",
	FORMAT = 1,
	COMPRESSED = 1,
	JOINED = 2,
	ROOT_SALT = "corny-v2/vault/1",
	BASE = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789",
	MAX_FILE = 16 * 1024 * 1024,
	MAX_NAME = 150,
	COMPRESS_MIN = 64,
	SAVE_DELAY = 2,
	JOIN_OVER = 32,
	TOMBSTONE = 4294967295,
	TOMB_DAYS = 30,
	MISSING = "no such file",
	SEALED = "Corny v2 (sealed)",
	DEV = ":selftest/",

	PLAIN = {
		LT2 = { game = "Lumber Tycoon 2", folders = { money = "Exports", wireart = "Imports" } },

		Growblox = { game = "Growblox", folders = { worlds = "Exports", shared = "Imports" } },
	} :: { [string]: { game: string, folders: { [string]: string } } },
})

type VaultCopy = {
	slot: string,
	state: string,
	generation: number,
	time: number,
	name: string,
	data: string,
	why: string,
	compressed: boolean,
	joined: { [string]: boolean }?,
}

type VaultEntry = { name: string, size: number, time: number }

type VaultStep = { name: string, ok: boolean, detail: string }

type VaultListed = { name: string, size: number, slots: string, generation: number }

type VaultFields = {
	game: string,
	folder: string,
	oldFiles: boolean,
	imports: { string },
}

local Vault = {}
Vault.__index = Vault

type Vault = typeof(setmetatable({} :: VaultFields, Vault))

local function newVault(key: string, oldFiles: boolean?, imports: { string }?): Vault
	if string.match(key, "^%u%w*$") == nil then
		error(`Vault: "{key}" is not a game key (letters and digits, a capital first: LT2)`, 2)
	end
	local self = setmetatable({} :: VaultFields, Vault)
	self.game = key
	self.folder = `{VaultConfig.V1_ROOT}/{key}`
	self.oldFiles = oldFiles == true
	self.imports = imports or {}
	return self
end

do

	local band, bxor, bnot = bit32.band, bit32.bxor, bit32.bnot
	local rshift, rrotate, byteswap = bit32.rshift, bit32.rrotate, bit32.byteswap
	local WORD = 4294967296
	local SHA_K: { number } = {
		0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
		0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
		0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
		0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
		0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
		0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
		0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
		0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
	}

	local function sha256(message: string): string
		local length = #message
		local total = length + 9
		local padded = total + (64 - total % 64) % 64
		local data = buffer.create(padded)
		buffer.writestring(data, 0, message)
		buffer.writeu8(data, length, 0x80)
		local bits = length * 8
		buffer.writeu32(data, padded - 8, byteswap(bits // WORD))
		buffer.writeu32(data, padded - 4, byteswap(bits % WORD))
		local h0, h1, h2, h3 = 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a
		local h4, h5, h6, h7 = 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19
		local w = table.create(64, 0)
		for chunk = 0, padded - 64, 64 do
			for i = 1, 16 do
				w[i] = byteswap(buffer.readu32(data, chunk + (i - 1) * 4))
			end
			for i = 17, 64 do
				local x = w[i - 15]
				local y = w[i - 2]
				local s0 = bxor(rrotate(x, 7), rrotate(x, 18), rshift(x, 3))
				local s1 = bxor(rrotate(y, 17), rrotate(y, 19), rshift(y, 10))
				w[i] = (w[i - 16] + s0 + w[i - 7] + s1) % WORD
			end
			local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7
			for i = 1, 64 do
				local s1 = bxor(rrotate(e, 6), rrotate(e, 11), rrotate(e, 25))
				local ch = bxor(band(e, f), band(bnot(e), g))
				local t1 = (h + s1 + ch + SHA_K[i] + w[i]) % WORD
				local s0 = bxor(rrotate(a, 2), rrotate(a, 13), rrotate(a, 22))
				local maj = bxor(band(a, b), band(a, c), band(b, c))
				local t2 = (s0 + maj) % WORD
				h, g, f, e = g, f, e, (d + t1) % WORD
				d, c, b, a = c, b, a, (t1 + t2) % WORD
			end
			h0, h1, h2, h3 = (h0 + a) % WORD, (h1 + b) % WORD, (h2 + c) % WORD, (h3 + d) % WORD
			h4, h5, h6, h7 = (h4 + e) % WORD, (h5 + f) % WORD, (h6 + g) % WORD, (h7 + h) % WORD
		end
		local out = buffer.create(32)
		for index, value in { h0, h1, h2, h3, h4, h5, h6, h7 } do
			buffer.writeu32(out, (index - 1) * 4, byteswap(value))
		end
		return buffer.tostring(out)
	end

	local function hmac(key: string, message: string): string
		if #key > 64 then
			key = sha256(key)
		end
		local inner = buffer.create(64)
		local outer = buffer.create(64)
		for index = 1, 64 do
			local byte = string.byte(key, index) or 0
			buffer.writeu8(inner, index - 1, bxor(byte, 0x36))
			buffer.writeu8(outer, index - 1, bxor(byte, 0x5c))
		end
		return sha256(buffer.tostring(outer) .. sha256(buffer.tostring(inner) .. message))
	end

	local function hkdf(ikm: string, salt: string, info: string, length: number): string
		local prk = hmac(if salt == "" then string.rep("\0", 32) else salt, ikm)
		local out: { string } = {}
		local block = ""
		local have = 0
		local counter = 1
		while have < length do
			block = hmac(prk, block .. info .. string.char(counter))
			table.insert(out, block)
			have += #block
			counter += 1
		end
		return string.sub(table.concat(out), 1, length)
	end

	local function xorBytes(a: string, b: string): string
		local size = math.min(#a, #b)
		local out = buffer.create(size)
		for index = 1, size do
			buffer.writeu8(out, index - 1, bxor(string.byte(a, index), string.byte(b, index)))
		end
		return buffer.tostring(out)
	end

	local function hex(bytes: string): string
		return (string.gsub(bytes, ".", function(char: string): string
			return string.format("%02x", string.byte(char))
		end))
	end

	local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local B64_VALUES: { [number]: number } = {}
	for index = 1, 64 do
		B64_VALUES[string.byte(B64, index)] = index - 1
	end

	local function b64encode(bytes: string): string
		local out: { string } = {}
		for index = 1, #bytes, 3 do
			local a, b, c = string.byte(bytes, index, index + 2)
			local n = a * 65536 + (b or 0) * 256 + (c or 0)
			local d1 = n // 262144
			local d2 = (n // 4096) % 64
			local d3 = (n // 64) % 64
			local d4 = n % 64
			table.insert(
				out,
				string.sub(B64, d1 + 1, d1 + 1)
					.. string.sub(B64, d2 + 1, d2 + 1)
					.. (if b ~= nil then string.sub(B64, d3 + 1, d3 + 1) else "=")
					.. (if c ~= nil then string.sub(B64, d4 + 1, d4 + 1) else "=")
			)
		end
		return table.concat(out)
	end

	local function b64decode(text: string): string?
		local clean = string.gsub(text, "[%s=]", "")
		if #clean % 4 == 1 then
			return nil
		end
		local out = buffer.create(#clean * 3 // 4)
		local written = 0
		local group = 0
		local count = 0
		for index = 1, #clean do
			local value = B64_VALUES[string.byte(clean, index)]
			if value == nil then
				return nil
			end
			group = group * 64 + value
			count += 1
			if count == 4 then
				buffer.writeu8(out, written, group // 65536)
				buffer.writeu8(out, written + 1, (group // 256) % 256)
				buffer.writeu8(out, written + 2, group % 256)
				written += 3
				group = 0
				count = 0
			end
		end
		if count == 3 then
			buffer.writeu8(out, written, group // 1024)
			buffer.writeu8(out, written + 1, (group // 4) % 256)
			written += 2
		elseif count == 2 then
			buffer.writeu8(out, written, group // 16)
			written += 1
		end
		return buffer.readstring(out, 0, written)
	end

	local function bigEncode(bytes: string): string
		local native: any = base64encode
		if type(native) == "function" then
			local ok, result = pcall(native, bytes)
			if ok and type(result) == "string" then
				return result
			end
		end
		return b64encode(bytes)
	end

	local function bigDecode(text: string): string?
		local native: any = base64decode
		if type(native) == "function" then
			local ok, result = pcall(native, text)
			if ok and type(result) == "string" then
				return result
			end
		end
		return b64decode(text)
	end

	local function shareOne(): { { number } }
		return {
			{ 213, 142, 24, 91, 26, 16, 39, 92, 246, 24, 118, 113, 25, 196, 53, 162, 163, 57, 169, 21, 200, 78, 149, 136, 130, 193, 197, 176, 174, 46, 181, 22 },
		}
	end

	type VaultSecret = { root: string, alphabet: string }

	type VaultKeys = { names: string, data: string, masks: string, alphabet: string, root: string }

	type VaultState = {
		keys: VaultKeys?,
		older: { VaultKeys },
		stored: { [string]: { A: string, B: string } },
		index: { [string]: VaultEntry },
		indexState: string,
		dirty: boolean,
		rebuild: boolean,
		skipped: { [string]: boolean },
		timer: thread?,
		healthy: boolean,
		failedNames: { [string]: boolean },
		memory: { [string]: { name: string, text: string } },
		pending: { [string]: { name: string, parts: { string } } },
		runMs: number,
		runId: string?,
		seq: number,
		said: boolean,
		imported: { string },
		importMs: number,
		teleport: RBXScriptConnection?,
	}

	local function shareTwo(): { { number } }
		return {
			{ 106, 63, 139, 32, 34, 63, 4, 174, 245, 220, 80, 240, 18, 52, 31, 28, 89, 86, 137, 142, 61, 253, 31, 141, 28, 53, 118, 102, 41, 231, 2, 140 },
		}
	end

	local private = setmetatable({} :: { [any]: VaultState }, { __mode = "k" })
	local session = {
		secrets = nil :: { VaultSecret }?,
		tested = false,
		passed = false,
		steps = {} :: { VaultStep },
	}

	local function shareThree(): { { number } }
		return {
			{ 186, 237, 83, 178, 111, 41, 148, 176, 95, 23, 85, 126, 137, 179, 13, 139, 199, 200, 144, 239, 193, 178, 177, 58, 240, 41, 109, 133, 253, 154, 88, 118 },
		}
	end

	local function alphabetOf(root: string): string
		local stream = hkdf(root, "", "alphabet", 255)
		local letters = string.split(VaultConfig.BASE, "")
		local pos = 1
		for i = 32, 2, -1 do
			local limit = 256 - (256 % i)
			local value = string.byte(stream, pos) :: number
			pos += 1
			while value >= limit do
				value = string.byte(stream, pos) :: number
				pos += 1
			end
			local j = value % i + 1
			letters[i], letters[j] = letters[j], letters[i]
		end
		return table.concat(letters)
	end

	local function secretOf(bytes: string): VaultSecret
		local root = hkdf(bytes, VaultConfig.ROOT_SALT, "root", 32)
		return { root = root, alphabet = alphabetOf(root) }
	end

	local function secretList(): { VaultSecret }
		local known = session.secrets
		if known ~= nil then
			return known
		end
		local list: { VaultSecret } = {}
		local one, two, three = shareOne(), shareTwo(), shareThree()
		for index = 1, #one do
			local bytes = buffer.create(32)
			for position = 1, 32 do
				buffer.writeu8(bytes, position - 1, bxor(one[index][position], two[index][position], three[index][position]))
			end
			table.insert(list, secretOf(buffer.tostring(bytes)))
		end
		session.secrets = list
		return list
	end

	local function gameKeys(secret: VaultSecret, game: string): VaultKeys
		return {
			names = hkdf(secret.root, game, "names", 32),
			data = hkdf(secret.root, game, "data", 32),
			masks = hkdf(secret.root, game, "masks", 32),
			alphabet = secret.alphabet,
			root = secret.root,
		}
	end

	local function letters(data: string, count: number, alphabet: string): string
		local out = table.create(count, "")
		local acc = 0
		local bits = 0
		local made = 0
		for index = 1, #data do
			acc = acc * 256 + string.byte(data, index)
			bits += 8
			while bits >= 5 and made < count do
				bits -= 5
				local value = (acc // (2 ^ bits)) % 32
				made += 1
				out[made] = string.sub(alphabet, value + 1, value + 1)
				acc = acc % (2 ^ bits)
			end
			if made >= count then
				break
			end
		end
		return table.concat(out)
	end

	local function normalize(name: string): string
		local parts = string.split(name, "/")
		for index, part in parts do
			parts[index] = (string.gsub(part, "[%. ]+$", ""))
		end
		return (string.gsub(table.concat(parts, "/"), "[A-Z]", function(char: string): string
			return string.char(string.byte(char) + 32)
		end))
	end

	local function tagOf(keys: VaultKeys, first: string): string
		return letters(string.sub(hmac(keys.names, "tag\0" .. first), 1, 2), 2, keys.alphabet)
	end

	local function storedName(keys: VaultKeys, normalized: string, slot: string): string
		local first = letters(string.sub(hmac(keys.names, "name\0" .. normalized .. "\0" .. slot), 1, 14), 22, keys.alphabet)
		return first .. tagOf(keys, first)
	end

	local function isOurs(keys: VaultKeys, fileName: string): boolean
		return #fileName == 24
			and string.match(fileName, "^[" .. VaultConfig.BASE .. "]+$") ~= nil
			and tagOf(keys, string.sub(fileName, 1, 22)) == string.sub(fileName, 23, 24)
	end

	local function partKey(name: string): (number?, string, number, string)
		local runMs, runId, seq, rest = string.match(name, "^:a/(%d+)/(%x+)/(%d+)/(.+)$")
		if rest == nil then
			return nil, "", 0, ""
		end
		return tonumber(runMs), runId :: string, tonumber(seq) :: number, rest :: string
	end

	local function cryptLib(): any
		local lib: any = crypt
		return if type(lib) == "table" then lib else nil
	end

	local function randomBytes(count: number): string
		local lib = cryptLib()
		local out: { string } = {}
		local left = count
		while left > 0 do
			local take = math.min(left, 512)
			local piece = lib.random(take)
			if type(piece) ~= "string" or #piece ~= take then
				error("crypt.random gave no bytes", 0)
			end
			table.insert(out, piece)
			left -= take
		end
		return table.concat(out)
	end

	local function nowMs(): number
		return DateTime.now().UnixTimestampMillis
	end

	local function pathOf(fileName: string): string
		return `{VaultConfig.FOLDER}/{fileName}`
	end

	local function readRaw(path: string): (string?, string?)
		local ok, result = try(function(): any
			if not isfile(path) then
				return nil
			end
			return readfile(path)
		end)
		if not ok then
			return nil, tostring(result)
		end
		return if type(result) == "string" then result else nil, nil
	end

	local function writeRaw(fileName: string, bytes: string): (boolean, string?)
		local ok, err = try(function(): ()
			if not isfolder(VaultConfig.FOLDER) then
				makefolder(VaultConfig.FOLDER)
			end
			writefile(pathOf(fileName), bytes)
		end)
		if not ok then
			return false, tostring(err)
		end
		return true, nil
	end

	local function removeRaw(fileName: string): boolean
		local ok, err = try(function(): ()
			if isfile(pathOf(fileName)) then
				delfile(pathOf(fileName))
			end
		end)
		if not ok then
			warnOnce(`vault.remove.{fileName}`, `the vault could not remove one of its own files: {err}`)
		end
		return ok
	end

	local function present(fileName: string): boolean
		local ok, found = try(isfile, pathOf(fileName))
		return ok and found == true
	end

	local function namesIn(folder: string, onlyFiles: boolean): { string }
		local names: { string } = {}
		local ok, list = try(function(): any
			if not isfolder(folder) then
				return {}
			end
			return listfiles(folder)
		end)
		if ok and type(list) == "table" then
			for _, entry in list do
				if type(entry) == "string" then
					local name = string.match(entry, "[^/\\]+$")
					if name and (not onlyFiles or (select(2, try(isfile, `{folder}/{name}`))) == true) then
						table.insert(names, name)
					end
				end
			end
		end
		return names
	end

	local function makeFolders(folder: string): ()
		local path = ""
		for part in string.gmatch(folder, "[^/]+") do
			path = if path == "" then part else `{path}/{part}`
			if not isfolder(path) then
				makefolder(path)
			end
		end
	end

	local function sortedNames(folder: string): { string }
		local names = namesIn(folder, false)
		table.sort(names, function(a: string, b: string): boolean
			return string.lower(a) < string.lower(b)
		end)
		return names
	end

	local function saltMask(keys: VaultKeys, stored: string): string
		return string.sub(hmac(keys.masks, "smask\0" .. stored), 1, 16)
	end

	local function nonceMask(keys: VaultKeys, fileSalt: string): string
		return string.sub(hmac(keys.masks, "nmask\0" .. fileSalt), 1, 12)
	end

	local function joinedHeader(joined: { string }): string
		local parts: { string } = { string.pack("<I4", #joined) }
		for _, name in joined do
			table.insert(parts, string.pack("<s2", name))
		end
		return table.concat(parts)
	end

	local function seal(
		keys: VaultKeys,
		stored: string,
		name: string,
		generation: number,
		data: string,
		joined: { string }?
	): string
		local lib = cryptLib()
		local flags = 0
		local body = data
		if joined ~= nil then
			flags += VaultConfig.JOINED
			body = joinedHeader(joined) .. data
		end
		local record = string.pack("<BI4I8s2", VaultConfig.FORMAT, generation, nowMs(), name) .. body
		if #record > VaultConfig.MAX_FILE then
			error(`{name} is too big to save ({#record} bytes)`, 0)
		end
		local payload = record
		if #record >= VaultConfig.COMPRESS_MIN then
			local packed: any = lz4compress(record)
			if type(packed) == "string" and #packed < #record then
				flags += VaultConfig.COMPRESSED
				payload = packed
			end
		end
		local padLength = 256 - ((9 + #payload) % 256)
		local frame = string.pack("<BI4I4", flags, #payload, #record) .. payload .. randomBytes(padLength)
		local fileSalt = randomBytes(16)
		local nonce = randomBytes(12)
		local fileKey = hkdf(keys.data, fileSalt, "file", 32)
		local ciphertext, iv = lib.encrypt(frame, b64encode(fileKey), b64encode(nonce), "GCM")
		if type(ciphertext) ~= "string" or type(iv) ~= "string" or b64decode(iv) ~= nonce then
			error("the executor's AES-GCM did not use the nonce given", 0)
		end
		local sealed = bigDecode(ciphertext)
		if sealed == nil or #sealed ~= #frame + 16 then
			error("the executor's AES-GCM gave the wrong length", 0)
		end
		local out = xorBytes(fileSalt, saltMask(keys, stored)) .. xorBytes(nonce, nonceMask(keys, fileSalt)) .. sealed
		if #out > VaultConfig.MAX_FILE then
			error(`{name} is too big to save ({#out} bytes)`, 0)
		end
		return out
	end

	local function copyOf(slot: string, state: string, why: string): VaultCopy
		return { slot = slot, state = state, generation = 0, time = 0, name = "", data = "", why = why, compressed = false }
	end

	local function splitJoined(data: string): ({ [string]: boolean }?, string)
		local ok, joined, rest = pcall(function(): ({ [string]: boolean }, string)
			local count, at = string.unpack("<I4", data)
			local names: { [string]: boolean } = {}
			for _ = 1, count do
				local name, nextAt = string.unpack("<s2", data, at)
				names[normalize(name)] = true
				at = nextAt
			end
			return names, string.sub(data, at)
		end)
		if not ok then
			return nil, ""
		end
		return joined, rest
	end

	local function openCopy(keys: VaultKeys, stored: string, raw: string, slot: string): VaultCopy
		local size = #raw
		if size < 44 + 256 or (size - 44) % 256 ~= 0 or size > VaultConfig.MAX_FILE then
			return copyOf(slot, "unreadable", "the size is not a vault file's")
		end
		if not isOurs(keys, stored) then
			return copyOf(slot, "unreadable", "another game's file")
		end
		local fileSalt = xorBytes(string.sub(raw, 1, 16), saltMask(keys, stored))
		local nonce = xorBytes(string.sub(raw, 17, 28), nonceMask(keys, fileSalt))
		local fileKey = hkdf(keys.data, fileSalt, "file", 32)
		local lib = cryptLib()
		local decrypted, frame = pcall(function(): any
			return lib.decrypt(bigEncode(string.sub(raw, 29)), b64encode(fileKey), b64encode(nonce), "GCM")
		end)
		if not decrypted or type(frame) ~= "string" or #frame ~= size - 44 then
			return copyOf(slot, "unreadable", "it does not decrypt (changed, cut or swapped)")
		end
		local parsed, flags, payloadLength, recordLength = pcall(string.unpack, "<BI4I4", frame)
		if
			not parsed
			or 9 + payloadLength > #frame
			or recordLength > VaultConfig.MAX_FILE
			or flags < 0
			or flags > VaultConfig.COMPRESSED + VaultConfig.JOINED
		then
			return copyOf(slot, "unreadable", "its frame is not valid")
		end
		local compressed = flags % 2 == 1
		local payload = string.sub(frame, 10, 9 + payloadLength)
		local record: string
		if compressed then
			local unpacked, result = pcall(lz4decompress, payload, recordLength)
			if not unpacked or type(result) ~= "string" or #result ~= recordLength then
				return copyOf(slot, "unreadable", "it does not decompress")
			end
			record = result
		else
			if payloadLength ~= recordLength then
				return copyOf(slot, "unreadable", "its lengths disagree")
			end
			record = payload
		end
		local version = string.byte(record, 1)
		if version == nil then
			return copyOf(slot, "unreadable", "its record is empty")
		end
		if version > VaultConfig.FORMAT then
			return copyOf(slot, "newer", `format {version} (a newer build's)`)
		end
		local read, _, generation, time, name, nextAt = pcall(string.unpack, "<BI4I8s2", record)
		if not read or version ~= VaultConfig.FORMAT then
			return copyOf(slot, "unreadable", "its record is not valid")
		end
		if storedName(keys, normalize(name), slot) ~= stored then
			return copyOf(slot, "unreadable", "its name does not match where it is (renamed or swapped)")
		end
		local data = string.sub(record, nextAt)
		local joined: { [string]: boolean }? = nil
		if flags >= VaultConfig.JOINED then
			local names, rest = splitJoined(data)
			if names == nil then
				return copyOf(slot, "unreadable", "its list of joined parts is not valid")
			end
			joined = names
			data = rest
		end
		return {
			slot = slot,
			state = "ok",
			generation = generation,
			time = time,
			name = name,
			data = data,
			why = "",
			compressed = compressed,
			joined = joined,
		}
	end

	local function pick(copies: { VaultCopy }): VaultCopy?
		local best: VaultCopy? = nil
		for _, copy in copies do
			if copy.state == "ok" then
				local current = best
				if
					current == nil
					or copy.generation > current.generation
					or (copy.generation == current.generation and copy.time > current.time)
				then
					best = copy
				end
			end
		end
		return best
	end

	local function namesOf(state: VaultState, keys: VaultKeys, normalized: string): { A: string, B: string }
		local known = state.stored[normalized]
		if known == nil then
			known = { A = storedName(keys, normalized, "A"), B = storedName(keys, normalized, "B") }
			state.stored[normalized] = known
		end
		assert(known ~= nil)
		return known
	end

	local function copiesOf(state: VaultState, keys: VaultKeys, normalized: string): { VaultCopy }
		local names = namesOf(state, keys, normalized)
		local out: { VaultCopy } = {}
		for _, slot in { "A", "B" } do
			local stored = if slot == "A" then names.A else names.B
			local raw, err = readRaw(pathOf(stored))
			if raw ~= nil then
				table.insert(out, openCopy(keys, stored, raw, slot))
			elseif err ~= nil then
				table.insert(out, copyOf(slot, "unreadable", `it could not be read: {err}`))
			else
				table.insert(out, copyOf(slot, "missing", ""))
			end
		end
		return out
	end

	local function sayOnce(state: VaultState, why: string): ()
		if state.said then
			return
		end
		state.said = true
		logWarn(`settings will not be saved this session (they still work until you leave): {why}`)
	end

	local function saving(state: VaultState): boolean
		return session.passed and state.healthy and state.keys ~= nil
	end

	local function failed(state: VaultState, normalized: string): ()
		state.failedNames[normalized] = true
		local count = 0
		for _ in state.failedNames do
			count += 1
		end
		if state.indexState == "unreadable" and count >= 2 and state.healthy then
			state.healthy = false
			sayOnce(state, "several of its files could not be read")
		end
	end

	local function writeCopy(
		state: VaultState,
		keys: VaultKeys,
		name: string,
		data: string,
		joined: { string }?,
		known: { VaultCopy }?
	): (boolean, string?)
		local normalized = normalize(name)
		local copies = known or copiesOf(state, keys, normalized)
		local newest = pick(copies)
		local generation = 0
		local usable: { string } = {}
		for _, copy in copies do
			if copy.state == "ok" and copy.generation > generation then
				generation = copy.generation
			end
			if copy.state ~= "newer" then
				table.insert(usable, copy.slot)
			end
		end
		if #usable == 0 then
			return false, "a newer build of Corny saved this file (it is left alone)"
		end
		local slot = if newest ~= nil and newest.slot == "A" then "B" else "A"
		if not table.find(usable, slot) then
			slot = usable[1]
		end
		local names = namesOf(state, keys, normalized)
		local stored = if slot == "A" then names.A else names.B
		local sealedOk, bytes = pcall(seal, keys, stored, name, generation + 1, data, joined)
		if not sealedOk then
			return false, tostring(bytes)
		end
		return writeRaw(stored, bytes)
	end

	local function decodeIndex(data: string): { [string]: VaultEntry }?
		local ok, result = pcall(function(): { [string]: VaultEntry }
			local version, count, at = string.unpack("<BI4", data)
			assert(version == 1, "index version")
			local entries: { [string]: VaultEntry } = {}
			for _ = 1, count do
				local name, size, time, nextAt = string.unpack("<s2I4I8", data, at)
				at = nextAt
				entries[normalize(name)] = { name = name, size = size, time = time }
			end
			return entries
		end)
		return if ok then result else nil
	end

	local function encodeIndex(entries: { [string]: VaultEntry }): string
		local keys: { string } = {}
		for key in entries do
			table.insert(keys, key)
		end
		table.sort(keys)
		local parts: { string } = { string.pack("<BI4", 1, #keys) }
		for _, key in keys do
			local entry = entries[key]
			table.insert(parts, string.pack("<s2I4I8", entry.name, entry.size, entry.time))
		end
		return table.concat(parts)
	end

	local function merge(into: { [string]: VaultEntry }, from: { [string]: VaultEntry }): ()
		for key, entry in from do
			local mine = into[key]
			if mine == nil or entry.time > mine.time then
				into[key] = entry
			end
		end
	end

	local function note(state: VaultState, name: string, size: number): ()
		state.index[normalize(name)] = { name = name, size = size, time = nowMs() }
		state.dirty = true
	end

	local function schedule(state: VaultState, flush: (state: VaultState, yields: boolean) -> ()): ()
		if state.timer ~= nil then
			return
		end
		state.timer = task.delay(VaultConfig.SAVE_DELAY, function(): ()
			state.timer = nil
			local ok, err = tryTraced(flush, state, true)
			if not ok then
				logWarn(`the vault could not save its list: {err}`)
			end
		end)
	end

	local function remove(state: VaultState, keys: VaultKeys, name: string): ()
		local names = namesOf(state, keys, normalize(name))
		removeRaw(names.A)
		removeRaw(names.B)
		note(state, name, VaultConfig.TOMBSTONE)
	end

	local function scan(state: VaultState, keys: VaultKeys, yields: boolean): ()
		local known: { [string]: boolean } = {}
		for key, entry in state.index do
			if entry.size ~= VaultConfig.TOMBSTONE then
				local names = namesOf(state, keys, key)
				known[names.A] = true
				known[names.B] = true
			end
		end
		for _, fileName in namesIn(VaultConfig.FOLDER, false) do
			if not known[fileName] and not state.skipped[fileName] then
				state.skipped[fileName] = true
				if isOurs(keys, fileName) then
					local raw = readRaw(pathOf(fileName))
					local copy: VaultCopy? = nil
					if raw ~= nil then
						for _, slot in { "A", "B" } do
							local attempt = openCopy(keys, fileName, raw, slot)
							if attempt.state == "ok" then
								copy = attempt
								break
							end
						end
					end
					if
						copy ~= nil
						and string.sub(copy.name, 1, #VaultConfig.DEV) ~= VaultConfig.DEV
						and copy.name ~= ":index"
					then
						local key = normalize(copy.name)
						local mine = state.index[key]
						if mine == nil or (mine.size ~= VaultConfig.TOMBSTONE and copy.time > mine.time) then
							state.index[key] = { name = copy.name, size = #copy.data, time = copy.time }
							state.dirty = true
						end
					end
					if yields then
						task.wait()
						local set: any = setthreadidentity
						if type(set) == "function" then
							pcall(set, 8)
						end
					end
				end
			end
		end
	end

	local function partsOf(state: VaultState, normalized: string): { string }
		local found: { { runMs: number, runId: string, seq: number, name: string } } = {}
		for key, entry in state.index do
			if entry.size ~= VaultConfig.TOMBSTONE and string.sub(key, 1, 3) == ":a/" then
				local runMs, runId, seq, rest = partKey(entry.name)
				if runMs ~= nil and normalize(rest) == normalized then
					table.insert(found, { runMs = runMs, runId = runId, seq = seq, name = entry.name })
				end
			end
		end
		table.sort(found, function(a, b): boolean
			if a.runMs ~= b.runMs then
				return a.runMs < b.runMs
			elseif a.runId ~= b.runId then
				return a.runId < b.runId
			end
			return a.seq < b.seq
		end)
		local names: { string } = {}
		for _, part in found do
			table.insert(names, part.name)
		end
		return names
	end

	local function readFile(state: VaultState, name: string): (string?, string?)
		local normalized = normalize(name)
		local kept = state.memory[normalized]
		local pending = state.pending[normalized]
		local waiting = if pending ~= nil then table.concat(pending.parts) else ""
		if kept ~= nil then
			return kept.text .. waiting, nil
		end
		local keys = state.keys
		if keys == nil then
			return if pending ~= nil then waiting else nil, if pending ~= nil then nil else VaultConfig.MISSING
		end
		local copies = copiesOf(state, keys, normalized)
		local best = pick(copies)
		local pieces: { string } = {}
		local held: { [string]: boolean } = {}
		if best ~= nil then
			table.insert(pieces, best.data)
			held = best.joined or {}
		end
		for _, part in partsOf(state, normalized) do
			if not held[normalize(part)] then
				local copy = pick(copiesOf(state, keys, normalize(part)))
				if copy ~= nil then
					table.insert(pieces, copy.data)
				end
			end
		end
		if pending ~= nil then
			table.insert(pieces, waiting)
		end
		if #pieces > 0 then
			return table.concat(pieces), nil
		end
		local why: string? = nil
		for _, copy in copies do
			if copy.state == "unreadable" then
				why = copy.why
			elseif copy.state == "newer" then
				return nil, "a newer build of Corny saved this file"
			end
		end
		if why ~= nil then
			failed(state, normalized)
			return nil, `unreadable: {why}`
		end
		return nil, VaultConfig.MISSING
	end

	local function writeJoined(state: VaultState, keys: VaultKeys, name: string, text: string, parts: { string }): (boolean, string?)
		local normalized = normalize(name)
		local list: { string } = table.clone(parts)
		local listed: { [string]: boolean } = {}
		for _, part in parts do
			listed[normalize(part)] = true
		end
		local copies = copiesOf(state, keys, normalized)
		local old = pick(copies)
		if old ~= nil and old.joined ~= nil then
			for part in old.joined do
				local names = namesOf(state, keys, part)
				if not listed[part] and (present(names.A) or present(names.B)) then
					table.insert(list, part)
				end
			end
		end
		local wrote, err = writeCopy(state, keys, name, text, if #list > 0 then list else nil, copies)
		if not wrote then
			return false, err
		end
		if #parts > 0 then
			local back = pick(copiesOf(state, keys, normalized))
			if back ~= nil and back.data == text then
				for _, part in parts do
					remove(state, keys, part)
				end
			end
		end
		return true, nil
	end

	local function flushAppends(state: VaultState, keys: VaultKeys): boolean
		local waiting: { [string]: { name: string, parts: { string } } } = {}
		for normalized, pending in state.pending do
			waiting[normalized] = pending
		end
		table.clear(state.pending)
		for normalized, pending in waiting do
			if state.runId == nil then
				local ok, bytes = pcall(randomBytes, 4)
				state.runId = if ok then hex(bytes) else string.format("%08x", math.floor(os.clock() * 1000) % 4294967296)
			end
			state.seq += 1
			local text = table.concat(pending.parts)
			local part = `:a/{state.runMs}/{state.runId}/{state.seq}/{pending.name}`
			local wrote, err = writeCopy(state, keys, part, text)
			if wrote then
				note(state, part, #text)
				local parts = partsOf(state, normalized)
				if #parts > VaultConfig.JOIN_OVER then
					local whole = readFile(state, pending.name)
					if whole ~= nil and writeJoined(state, keys, pending.name, whole, parts) then
						note(state, pending.name, #whole)
					end
				end
			else
				warnOnce(
					`vault.append.{normalized}`,
					`could not save what was added to {pending.name} (it waits for the next save): {err}`
				)
				local later = state.pending[normalized]
				if later ~= nil then
					table.move(later.parts, 1, #later.parts, #pending.parts + 1, pending.parts)
				end
				state.pending[normalized] = pending
			end
		end
		return next(state.pending) ~= nil
	end

	local function flushIndex(state: VaultState, keys: VaultKeys): ()
		if not state.dirty then
			return
		end
		local copies = copiesOf(state, keys, ":index")
		local onDisk = pick(copies)
		if onDisk ~= nil then
			local theirs = decodeIndex(onDisk.data)
			if theirs ~= nil then
				merge(state.index, theirs)
			end
		end
		local oldest = nowMs() - VaultConfig.TOMB_DAYS * 86400000
		for key, entry in state.index do
			if entry.size == VaultConfig.TOMBSTONE and entry.time < oldest then
				local names = namesOf(state, keys, key)
				local gone = (not present(names.A) or removeRaw(names.A)) and (not present(names.B) or removeRaw(names.B))
				if gone and not present(names.A) and not present(names.B) then
					state.index[key] = nil
				end
			end
		end
		local wrote, err = writeCopy(state, keys, ":index", encodeIndex(state.index), nil, copies)
		if wrote then
			state.dirty = false
			state.indexState = "ok"
		else
			logWarn(`the vault could not save its list: {err}`)
		end
	end

	local function flushState(state: VaultState, yields: boolean): ()
		local keys = state.keys
		if keys == nil or not saving(state) then
			return
		end
		if state.rebuild and yields then
			state.rebuild = false
			scan(state, keys, true)
		end
		if flushAppends(state, keys) then
			schedule(state, flushState)
		end
		flushIndex(state, keys)
	end

	local KNOWN = table.freeze({
		SHA_ABC = "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",
		SHA_EMPTY = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
		HMAC_1 = "081d7c6e641d5346f85ffa20de85c9584989dbe1889a762eb07584c98076a827",
		HMAC_2 = "e98e2083eecc1148b5dee6018a05b9a2f7f89d03ed6a3fa37919df94900de8a1",
		HKDF_1 = "3cb25f25faacd57a90434f64d0362f2a2d2d0a90cf1a5a4c5db02d56ecc4c5bf34007208d5b887185865",

		NAME_DEV = "N994QTLUJBCT65BPE54J95DN",
		GCM_SEALED = "PVPWWr3X9svURNm6ptz0JRX6R4C0Paypgx9FdkP3PWuLVVjaYu7sWejnPkSd8qsAKr02Hc0=",

		GCM_ZERO = "gXdtep04yUkrU/ItJc/Y5xH6ajNHCHKOOX7RTytkV38/WWM5vNan5LH4QhhFvppwTuusmTk=",
		LZ4_BLOB = "30Nvcm55IHYyIAABAiANAHz/9AABAgMEBQYHCAkKCwwNDg8QERITFBUWFxgZGhscHR4fICEiIyQlJicoKSorLC0uLzAxMjM0NTY3ODk6Ozw9Pj9AQUJDREVGR0hJSktMTU5PUFFSU1RVVldYWVpbXF1eX2BhYmNkZWZnaGlqa2xtbm9wcXJzdHV2d3h5ent8fX5/gIGCg4SFhoeIiYqLjI2Oj5CRkpOUlZaXmJmam5ydnp+goaKjpKWmp6ipqqusra6vsLGys7S1tre4ubq7vL2+v8DBwsPExcbHyMnKy8zNzs/Q0dLT1NXW19jZ2tvc3d7f4OHi4+Tl5ufo6err7O3u7/Dx8vP09fb3+Pn6+/z9/v9hYmMDADZQYmNhYmM=",
	})

	local function range(first: number, last: number): string
		local out = buffer.create(last - first + 1)
		for value = first, last do
			buffer.writeu8(out, value - first, value)
		end
		return buffer.tostring(out)
	end

	local function checkHashes(): (boolean, string)
		local k1 = string.rep("\0\128\255\1", 8)
		local d1 = range(0x80, 0xff) .. "\0\0vault"
		local sha = hex(sha256("abc")) == KNOWN.SHA_ABC and hex(sha256("")) == KNOWN.SHA_EMPTY
		local mac = hex(hmac(k1, d1)) == KNOWN.HMAC_1 and hex(hmac(range(0, 99), d1)) == KNOWN.HMAC_2
		local derive = hex(hkdf(string.rep("\11", 22), range(0, 12), range(0xf0, 0xf9), 42)) == KNOWN.HKDF_1
		if not (sha and mac and derive) then
			return false, "a SHA-256, HMAC or HKDF answer is wrong"
		end
		return true, "SHA-256, HMAC and HKDF match the known answers"
	end

	local function checkNames(): (boolean, string)
		local dev = secretOf(sha256("Corny v2 dev secret (not for players)"))
		local keys = gameKeys(dev, "EightBall")
		if storedName(keys, normalize("shotpaths.json"), "A") ~= KNOWN.NAME_DEV then
			return false, "a stored name is not the known answer"
		end
		return true, "the name letters match the known answer"
	end

	local function checkAes(): (boolean, string)
		local lib = cryptLib()
		if lib == nil or type(lib.encrypt) ~= "function" or type(lib.decrypt) ~= "function" then
			return false, "this executor has no crypt.encrypt / crypt.decrypt"
		end
		local plain = "Corny\0vault\0" .. range(0x80, 0x94) .. "\0end"
		for _, case in { { range(0x20, 0x3f), range(0xa0, 0xab), KNOWN.GCM_SEALED }, { range(0, 31), "\0\0" .. range(0xa0, 0xa9), KNOWN.GCM_ZERO } } do
			local key = b64encode(case[1])
			local nonce = case[2]
			local ciphertext, iv = lib.encrypt(plain, key, b64encode(nonce), "GCM")
			if type(ciphertext) ~= "string" or type(iv) ~= "string" then
				return false, "crypt.encrypt gave no text"
			end
			if b64decode(iv) ~= nonce then
				return false, "it did not use the nonce given"
			end
			local sealed = bigDecode(ciphertext)
			if sealed == nil or sealed ~= b64decode(case[3]) then
				return false, "a ciphertext is not the known answer"
			end
			if lib.decrypt(bigEncode(sealed), key, b64encode(nonce), "GCM") ~= plain then
				return false, "decrypting did not give the text back"
			end
			local function refuses(bytes: string): boolean
				local ok, result = pcall(function(): any
					return lib.decrypt(bigEncode(bytes), key, b64encode(nonce), "GCM")
				end)
				return not ok or result ~= plain
			end
			local body = string.sub(sealed, 1, 2) .. string.char(bxor(string.byte(sealed, 3), 1)) .. string.sub(sealed, 4)
			local tagAt = #sealed - 3
			local tag = string.sub(sealed, 1, tagAt - 1) .. string.char(bxor(string.byte(sealed, tagAt), 1)) .. string.sub(sealed, tagAt + 1)
			if not (refuses(body) and refuses(tag) and refuses(string.sub(sealed, 1, #sealed - 5))) then
				return false, "it took a changed or cut ciphertext"
			end
		end
		return true, "two known answers (one with zero bytes in key and nonce) match; changed copies refused"
	end

	local function checkLz4(): (boolean, string)
		if type(lz4compress) ~= "function" or type(lz4decompress) ~= "function" then
			return false, "this executor has no lz4compress / lz4decompress"
		end
		local plain = string.rep("Corny v2 \0\1\2 ", 12) .. range(0, 255) .. string.rep("abcabcabc", 9)
		local blob = b64decode(KNOWN.LZ4_BLOB) :: string
		if lz4decompress(blob, #plain) ~= plain then
			return false, "the known block did not decompress to its text"
		end
		local sample = string.rep("vault\0", 30) .. range(0, 119)
		if lz4decompress(lz4compress(sample), #sample) ~= sample then
			return false, "its own compressed text did not come back"
		end
		return true, "reads a raw LZ4 block and its own"
	end

	local function checkRandom(): (boolean, string)
		local a, b = randomBytes(32), randomBytes(32)
		return a ~= b, if a ~= b then "two draws differ" else "two draws were the same"
	end

	local function checkFiles(): (boolean, string)
		local nameBytes = randomBytes(24)
		local chars = table.create(24, "")
		for index = 1, 24 do
			local value = string.byte(nameBytes, index) % 32
			chars[index] = string.sub(VaultConfig.BASE, value + 1, value + 1)
		end
		local name = table.concat(chars)
		local order: { number } = {}
		for value = 0, 255 do
			order[value + 1] = value
		end
		local stream = hkdf(randomBytes(32), "", "shuffle\0" .. name, 255)
		for i = 256, 2, -1 do
			local j = string.byte(stream, (i - 2) % 255 + 1) % i + 1
			order[i], order[j] = order[j], order[i]
		end
		local bytes = buffer.create(256)
		for index, value in order do
			buffer.writeu8(bytes, index - 1, value)
		end
		local text = buffer.tostring(bytes)
		local wrote, err = writeRaw(name, text)
		if not wrote then
			return false, `could not write a file: {err}`
		end
		local back = readRaw(pathOf(name))
		removeRaw(name)
		if back ~= text then
			return false, "a file with every byte value did not read back the same"
		end
		if present(name) then
			return false, "the test file could not be removed"
		end
		return true, "a file with every byte value reads back the same"
	end

	local function selfTest(): boolean
		if session.tested then
			return session.passed
		end
		session.tested = true
		table.clear(session.steps)
		local all = true
		for _, entry in
			{
				{ "Hashes", checkHashes },
				{ "Names", checkNames },
				{ "AES-256-GCM", checkAes },
				{ "LZ4", checkLz4 },
				{ "Random bytes", checkRandom },
				{ "Files", checkFiles },
			} :: { { any } }
		do
			local ran, ok, detail = pcall(entry[2])
			local passed = ran and ok == true
			table.insert(session.steps, {
				name = entry[1],
				ok = passed,
				detail = if ran then tostring(detail) else `it raised an error: {ok}`,
			})
			all = all and passed
		end
		session.passed = all
		return all
	end

	local function loadIndex(state: VaultState, keys: VaultKeys): ()
		local ok, copies = pcall(copiesOf, state, keys, ":index")
		if not ok then
			state.indexState = "unreadable"
			return
		end
		local best = pick(copies)
		if best ~= nil then
			local entries = decodeIndex(best.data)
			if entries ~= nil then
				state.index = entries
				state.indexState = "ok"
				return
			end
			state.indexState = "unreadable"
			return
		end
		for _, copy in copies do
			if copy.state == "unreadable" then
				state.indexState = "unreadable"
			elseif copy.state == "newer" and state.indexState ~= "unreadable" then
				state.indexState = "newer"
			end
		end
	end

	local function import(self: Vault, state: VaultState, keys: VaultKeys): ()
		for _, copy in copiesOf(state, keys, ":imported") do
			if copy.state == "ok" or copy.state == "newer" then
				return
			end
		end
		local started = os.clock()
		local names: { string } = {}
		for _, entry in self.imports do
			if string.sub(entry, -1) == "/" then
				local folder = string.sub(entry, 1, -2)
				for _, name in namesIn(`{self.folder}/{folder}`, true) do
					table.insert(names, `{folder}/{name}`)
				end
			else
				table.insert(names, entry)
			end
		end
		for _, name in names do
			local here = false
			for _, copy in copiesOf(state, keys, normalize(name)) do
				if copy.state == "ok" or copy.state == "newer" then
					here = true
				end
			end
			if not here then
				local text = readRaw(`{self.folder}/{name}`)
				if text == nil and self.oldFiles then
					text = readRaw(`{VaultConfig.V1_ROOT}/{name}`)
				end
				if text ~= nil and writeCopy(state, keys, name, text) then
					note(state, name, #text)
					table.insert(state.imported, name)
				end
			end
		end
		local parts = { string.pack("<BI8I4", 1, nowMs(), #state.imported) }
		for _, name in state.imported do
			table.insert(parts, string.pack("<s2", name))
		end
		if writeCopy(state, keys, ":imported", table.concat(parts)) then
			note(state, ":imported", 0)
		end
		flushIndex(state, keys)
		state.importMs = math.floor((os.clock() - started) * 1000 + 0.5)
		if #state.imported > 0 then
			log(`brought in {#state.imported} saved file(s) from the previous Corny ({state.importMs} ms)`)
		end
	end

	local function oldCopies(old: VaultKeys, normalized: string): (VaultCopy?, boolean, boolean)
		local best: VaultCopy? = nil
		local gone = true
		local failedRead = false
		for _, slot in { "A", "B" } do
			local stored = storedName(old, normalized, slot)
			local raw, err = readRaw(pathOf(stored))
			if raw ~= nil or err ~= nil then
				gone = false
			end
			if err ~= nil then
				failedRead = true
			end
			if raw ~= nil then
				local copy = openCopy(old, stored, raw, slot)
				if copy.state == "ok" and (best == nil or copy.generation > (best :: VaultCopy).generation) then
					best = copy
				end
			end
		end
		return best, gone, failedRead
	end

	local function rotate(state: VaultState, keys: VaultKeys): ()
		for _, old in state.older do
			local found = oldCopies(old, ":index")
			if found ~= nil then
				local entries: { [string]: VaultEntry } = decodeIndex(found.data) or {}
				local all = true
				for key, entry in entries do
					local moving, gone, failedRead = nil, true, false
					if entry.size ~= VaultConfig.TOMBSTONE then
						moving, gone, failedRead = oldCopies(old, key)
					end
					if not gone then
						local mine = pick(copiesOf(state, keys, key))
						local moved = mine ~= nil
						local held: { string }? = nil
						if moving ~= nil and moving.joined ~= nil then
							held = {}
							for part in moving.joined do
								table.insert(held :: { string }, part)
							end
						end
						if not moved and moving ~= nil and writeCopy(state, keys, moving.name, moving.data, held) then
							local back = pick(copiesOf(state, keys, key))
							moved = back ~= nil and back.data == moving.data
							if moved then
								note(state, moving.name, #moving.data)
							end
						end

						if moved or (moving == nil and not failedRead) then
							local removedA = removeRaw(storedName(old, key, "A"))
							local removedB = removeRaw(storedName(old, key, "B"))
							if not (removedA and removedB) then
								all = false
							end
						else
							all = false
						end
					end
				end
				if all then
					removeRaw(storedName(old, ":index", "A"))
					removeRaw(storedName(old, ":index", "B"))
				end
			end
		end
	end

	local function ready(self: Vault): VaultState
		local known = private[self]
		if known ~= nil then
			return known
		end
		local state: VaultState = {
			keys = nil,
			older = {},
			stored = {},
			index = {},
			indexState = "missing",
			dirty = false,
			rebuild = false,
			skipped = {},
			timer = nil,
			healthy = true,
			failedNames = {},
			memory = {},
			pending = {},
			runMs = nowMs(),
			runId = nil,
			seq = 0,
			said = false,
			imported = {},
			importMs = 0,
			teleport = nil,
		}
		private[self] = state
		local passed = selfTest()
		local gotSecrets, secrets = pcall(secretList)
		if not gotSecrets or #secrets == 0 then
			sayOnce(state, "this build has no storage key")
			return state
		end
		local keys = gameKeys(secrets[1], self.game)
		state.keys = keys
		for index = 2, #secrets do
			table.insert(state.older, gameKeys(secrets[index], self.game))
		end
		loadIndex(state, keys)
		if not passed then
			sayOnce(state, "this executor failed the storage check")
			return state
		end
		if #state.older > 0 then
			rotate(state, keys)
		end
		if state.indexState ~= "ok" then
			state.rebuild = true
		end
		import(self, state, keys)

		state.teleport = LocalPlayer.OnTeleport:Connect(function(teleportState: Enum.TeleportState): ()
			if teleportState == Enum.TeleportState.Started then
				local set: any = setthreadidentity
				if type(set) == "function" then
					pcall(set, 8)
				end
				tryTraced(flushState, state, false)
			end
		end)
		return state
	end

	function Vault.problem(name: string): string?
		if name == "" or #name > VaultConfig.MAX_NAME then
			return `"{name}" is empty or longer than {VaultConfig.MAX_NAME} characters`
		end
		if string.find(name, '[%c<>:"\\|%?%*]') then
			return `"{name}" holds a character a file name cannot have`
		end
		if string.sub(name, 1, 1) == "/" or string.sub(name, -1) == "/" or string.find(name, "//", 1, true) then
			return `"{name}" starts or ends with / or has an empty folder name`
		end
		for part in string.gmatch(name, "[^/]+") do
			if part == "." or part == ".." then
				return `"{name}" would leave the game's folder`
			end
		end
		return nil
	end

	function Vault.plainPath(self: Vault, name: string): string?
		local plain = VaultConfig.PLAIN[self.game]
		local top = string.match(name, "^[^/]+")
		if plain == nil or top == nil then
			return nil
		end
		local kind = plain.folders[top]
		if kind == nil then
			return nil
		end
		return `{VaultConfig.FOLDER}/{kind}/{plain.game}/{name}`
	end

	function Vault.path(self: Vault, name: string): string
		local ui = VaultConfig.UI_FOLDER
		if name == ui or string.sub(name, 1, #ui + 1) == `{ui}/` then
			return `{self.folder}/{name}`
		end
		local plain = self:plainPath(name)
		if plain ~= nil then
			return plain
		end
		return `{VaultConfig.SEALED} {self.game}/{name}`
	end

	function Vault.oldPath(_self: Vault, name: string): string
		return `{VaultConfig.V1_ROOT}/{name}`
	end

	function Vault.read(self: Vault, name: string): (string?, string?)
		local problem = Vault.problem(name)
		if problem then
			return nil, problem
		end
		local plain = self:plainPath(name)
		if plain ~= nil then
			local text, err = readRaw(plain)
			if text == nil then
				return nil, if err ~= nil then `{plain}: {err}` else VaultConfig.MISSING
			end
			return text, nil
		end
		local ok, text, why = pcall(function(): (string?, string?)
			return readFile(ready(self), name)
		end)
		if not ok then
			return nil, `{self:path(name)}: {text}`
		end
		return text, why
	end

	function Vault.exists(self: Vault, name: string): boolean
		if Vault.problem(name) then
			return false
		end
		local plain = self:plainPath(name)
		if plain ~= nil then
			local ok, found = try(isfile, plain)
			return ok and found == true
		end
		local ok, found = pcall(function(): boolean
			local state = ready(self)
			local normalized = normalize(name)
			if state.memory[normalized] ~= nil or state.pending[normalized] ~= nil then
				return true
			end
			local keys = state.keys
			if keys == nil then
				return false
			end
			for _, copy in copiesOf(state, keys, normalized) do
				if copy.state == "ok" or copy.state == "newer" then
					return true
				end
			end
			return #partsOf(state, normalized) > 0
		end)
		return ok and found == true
	end

	function Vault.write(self: Vault, name: string, text: string): (boolean, string?)
		local problem = Vault.problem(name)
		if problem then
			return false, problem
		end
		local plain = self:plainPath(name)
		if plain ~= nil then
			local done, err = try(function(): ()
				makeFolders(string.match(plain, "^(.*)/[^/]*$") or VaultConfig.FOLDER)
				writefile(plain, text)
			end)
			if not done then
				return false, `{plain}: {err}`
			end
			return true, nil
		end
		local ok, wrote, why = pcall(function(): (boolean, string?)
			local state = ready(self)
			local normalized = normalize(name)
			state.pending[normalized] = nil
			local keys = state.keys
			if keys == nil or not saving(state) then
				state.memory[normalized] = { name = name, text = text }
				return true, nil
			end
			state.memory[normalized] = nil
			local done, err = writeJoined(state, keys, name, text, partsOf(state, normalized))
			if done then
				note(state, name, #text)
				schedule(state, flushState)
				return true, nil
			end
			return false, err
		end)
		if not ok then
			return false, `{self:path(name)}: {wrote}`
		end
		if not wrote then
			return false, `{self:path(name)}: {why}`
		end
		return true, nil
	end

	function Vault.append(self: Vault, name: string, text: string): (boolean, string?)
		local problem = Vault.problem(name)
		if problem then
			return false, problem
		end
		local plain = self:plainPath(name)
		if plain ~= nil then
			local done, err = try(function(): ()
				makeFolders(string.match(plain, "^(.*)/[^/]*$") or VaultConfig.FOLDER)
				appendfile(plain, text)
			end)
			if not done then
				return false, `{plain}: {err}`
			end
			return true, nil
		end
		local ok, err = try(function(): ()
			local state = ready(self)
			local normalized = normalize(name)
			local kept = state.memory[normalized]
			if kept ~= nil or not saving(state) then
				local whole = if kept ~= nil then kept.text else (readFile(state, name) or "")
				state.pending[normalized] = nil
				state.memory[normalized] = { name = if kept ~= nil then kept.name else name, text = whole .. text }
				return
			end
			local pending = state.pending[normalized]
			if pending == nil then
				state.pending[normalized] = { name = name, parts = { text } }
			else
				table.insert(pending.parts, text)
			end
			schedule(state, flushState)
		end)
		if not ok then
			return false, `{self:path(name)}: {err}`
		end
		return true, nil
	end

	function Vault.list(self: Vault, folder: string?): { string }
		local wanted: { string } = {}
		if folder ~= nil and folder ~= "" then
			if Vault.problem(folder) then
				return {}
			end
			local plain = self:plainPath(folder)
			if plain ~= nil then
				return sortedNames(plain)
			end
			wanted = string.split(normalize(folder), "/")
		end
		local ok, names = pcall(function(): { string }
			local state = ready(self)
			local keys = state.keys
			if keys ~= nil and saving(state) then
				scan(state, keys, false)
			end
			local seen: { [string]: boolean } = {}
			local out: { string } = {}
			local function add(name: string, check: boolean): ()
				if string.sub(name, 1, 1) == ":" then
					return
				end
				local parts = string.split(name, "/")
				if #parts <= #wanted then
					return
				end
				for index, part in wanted do
					if normalize(parts[index]) ~= part then
						return
					end
				end
				if check and keys ~= nil then
					local stored = namesOf(state, keys, normalize(name))
					if not (present(stored.A) or present(stored.B)) and #partsOf(state, normalize(name)) == 0 then
						return
					end
				end
				local child = parts[#wanted + 1]
				local key = normalize(child)
				if child ~= "" and not seen[key] then
					seen[key] = true
					table.insert(out, child)
				end
			end
			for _, entry in state.index do
				if entry.size ~= VaultConfig.TOMBSTONE then
					local runMs, _, _, rest = partKey(entry.name)
					if runMs ~= nil then

						local stored = if keys ~= nil then namesOf(state, keys, normalize(entry.name)) else nil
						if stored ~= nil and (present(stored.A) or present(stored.B)) then
							add(rest, false)
						end
					else
						add(entry.name, true)
					end
				end
			end
			for _, kept in state.memory do
				add(kept.name, false)
			end
			for _, pending in state.pending do
				add(pending.name, false)
			end
			local plain = VaultConfig.PLAIN[self.game]
			if #wanted == 0 and plain ~= nil then

				for top in plain.folders do
					local path = self:plainPath(top)
					local there = path ~= nil and select(2, try(isfolder, path)) == true
					if there and not seen[normalize(top)] then
						seen[normalize(top)] = true
						table.insert(out, top)
					end
				end
			end
			table.sort(out, function(a: string, b: string): boolean
				return string.lower(a) < string.lower(b)
			end)
			return out
		end)
		return if ok then names else {}
	end

	function Vault.readJson(self: Vault, name: string): (any, string?)
		local text, why = self:read(name)
		if text == nil then
			return nil, why
		end
		local ok, decoded = try(function(): any
			return HttpService:JSONDecode(text)
		end)
		if not ok then
			return nil, `{self:path(name)} is not JSON: {decoded}`
		end
		return decoded, nil
	end

	function Vault.writeJson(self: Vault, name: string, value: any): (boolean, string?)
		local ok, text = try(function(): any
			return HttpService:JSONEncode(value)
		end)
		if not ok or type(text) ~= "string" then
			return false, `{self:path(name)}: could not make JSON: {text}`
		end
		return self:write(name, text)
	end

	function Vault.readOld(self: Vault, name: string): (string?, string?)
		if not self.oldFiles then
			return nil, `{self.game} has no files from before game folders`
		end
		local problem = Vault.problem(name)
		if problem then
			return nil, problem
		end
		local text, err = readRaw(self:oldPath(name))
		if text == nil then
			return nil, if err ~= nil then `{self:oldPath(name)}: {err}` else VaultConfig.MISSING
		end
		return text, nil
	end

	function Vault.readOldJson(self: Vault, name: string): (any, string?)
		local text, why = self:readOld(name)
		if text == nil then
			return nil, why
		end
		local ok, decoded = try(function(): any
			return HttpService:JSONDecode(text)
		end)
		if not ok then
			return nil, `{self:oldPath(name)} is not JSON: {decoded}`
		end
		return decoded, nil
	end

	function Vault.readV1(self: Vault, name: string): (string?, string?)
		local problem = Vault.problem(name)
		if problem then
			return nil, problem
		end
		local text, err = readRaw(`{self.folder}/{name}`)
		if text == nil then
			return nil, if err ~= nil then `{self.folder}/{name}: {err}` else VaultConfig.MISSING
		end
		return text, nil
	end

	function Vault.adopt(self: Vault, name: string): boolean
		if not self.oldFiles or self:exists(name) then
			return false
		end
		local text = self:readOld(name)
		if text == nil then
			return false
		end
		local ok = self:write(name, text)
		return ok
	end

	function Vault.adoptFolder(self: Vault, folder: string): number
		local plain = if Vault.problem(folder) then nil else self:plainPath(folder)
		if plain ~= nil then
			local found, there = try(isfolder, plain)
			if not found or there == true then
				return 0
			end
			local copied = 0
			local sources = { `{self.folder}/{folder}` }
			if self.oldFiles then
				table.insert(sources, self:oldPath(folder))
			end
			for _, source in sources do
				for _, name in namesIn(source, true) do
					local text = readRaw(`{source}/{name}`)
					if text ~= nil and self:write(`{folder}/{name}`, text) then
						copied += 1
					end
				end
				if copied > 0 then
					break
				end
			end
			return copied
		end
		if not self.oldFiles or Vault.problem(folder) or #self:list(folder) > 0 then
			return 0
		end
		local copied = 0
		local old = self:oldPath(folder)
		for _, name in namesIn(old, true) do
			local text = readRaw(`{old}/{name}`)
			if text ~= nil and self:write(`{folder}/{name}`, text) then
				copied += 1
			end
		end
		return copied
	end

	function Vault.flush(self: Vault): ()
		local state = private[self]
		if state == nil then
			return
		end
		local timer = state.timer
		if timer ~= nil then
			state.timer = nil
			try(task.cancel, timer)
		end
		local ok, err = tryTraced(flushState, state, false)
		if not ok then
			logWarn(`the vault could not save its list: {err}`)
		end
		local teleport = state.teleport
		if teleport ~= nil then
			state.teleport = nil
			teleport:Disconnect()
		end
	end

	function Vault.selfTest(self: Vault): ({ VaultStep }, boolean)
		local ok, state = pcall(ready, self)
		local saves = ok and saving(state :: VaultState)
		return table.clone(session.steps), saves
	end

	function Vault.files(self: Vault): { VaultListed }
		local ok, listed = pcall(function(): { VaultListed }
			local state = ready(self)
			local keys = state.keys
			if keys == nil then
				return {}
			end
			scan(state, keys, false)
			local out: { VaultListed } = {}
			for key, entry in state.index do
				if entry.size ~= VaultConfig.TOMBSTONE then
					local copies = copiesOf(state, keys, key)
					local best = pick(copies)
					table.insert(out, {
						name = entry.name,
						size = entry.size,
						slots = `A {copies[1].state}, B {copies[2].state}`,
						generation = if best ~= nil then best.generation else 0,
					})
				end
			end
			table.sort(out, function(a, b): boolean
				return string.lower(a.name) < string.lower(b.name)
			end)
			return out
		end)
		return if ok then listed else {}
	end

	function Vault.imported(self: Vault): ({ string }, number)
		local state = private[self]
		if state == nil then
			return {}, 0
		end
		return table.clone(state.imported), state.importMs
	end

	function Vault.timeSave(self: Vault, size: number): (number?, string?)
		local ok, ms, why = pcall(function(): (number?, string?)
			local state = ready(self)
			local keys = state.keys
			if keys == nil or not saving(state) then
				return nil, "nothing is saved this session"
			end
			local name = `{VaultConfig.DEV}time{size}`
			local text = randomBytes(size)
			local started = os.clock()
			local wrote, err = writeCopy(state, keys, name, text)
			if not wrote then
				return nil, err
			end
			local back = pick(copiesOf(state, keys, normalize(name)))
			local elapsed = (os.clock() - started) * 1000
			remove(state, keys, name)
			if back == nil or back.data ~= text then
				return nil, "it did not read back the same"
			end
			return math.floor(elapsed + 0.5), nil
		end)
		if not ok then
			return nil, tostring(ms)
		end
		return ms, why
	end

	function Vault.saveSample(self: Vault): (boolean, string?)
		local ok, wrote, why = pcall(function(): (boolean, string?)
			local state = ready(self)
			local keys = state.keys
			if keys == nil or not saving(state) then
				return false, "nothing is saved this session"
			end
			local lines: { string } = {}
			for index = 0, 47 do
				table.insert(
					lines,
					string.format("Corny v2 vault sample line %03d: the quick brown fox jumps over the lazy dog\n", index)
				)
			end
			return writeCopy(state, keys, `{VaultConfig.DEV}sample`, table.concat(lines))
		end)
		if not ok then
			return false, tostring(wrote)
		end
		return wrote, why
	end
end

local GameConfig = table.freeze({
	KEY = "MM2",
	NAME = "Murder Mystery 2",
	PLACE_ID = 142823291,
	OLD_FILES = false,

	IMPORTS = { "autoplay.json", "esp.json", "gunaim.json", "knifeaim.json", "navmaps/" },

	SCRIPT_URL = "https://raw.githubusercontent.com/Urvoge/Corny/main/loader.lua",
})

type GameRefs = {

	playerDataChanged: RemoteEvent,
	roundStart: RemoteEvent,
	coinCollected: RemoteEvent,
	coinsStarted: RemoteEvent,
	victoryScreen: RemoteEvent,
	roundEndFade: RemoteEvent,
	loadingMap: RemoteEvent,

	gunFired: RemoteEvent,
}

local Game = {
	refs = nil :: GameRefs?,
	files = newVault(GameConfig.KEY, GameConfig.OLD_FILES, GameConfig.IMPORTS),
}

function Game.resolve(): GameRefs
	local remotes = findChild(ReplicatedStorage, "Remotes")
	local gameplay = findChild(remotes, "Gameplay")
	return {
		playerDataChanged = findRemoteEvent(gameplay, "PlayerDataChanged"),
		roundStart = findRemoteEvent(gameplay, "RoundStart"),
		coinCollected = findRemoteEvent(gameplay, "CoinCollected"),
		coinsStarted = findRemoteEvent(gameplay, "CoinsStarted"),
		victoryScreen = findRemoteEvent(gameplay, "VictoryScreen"),
		roundEndFade = findRemoteEvent(gameplay, "RoundEndFade"),
		loadingMap = findRemoteEvent(gameplay, "LoadingMap"),
		gunFired = findRemoteEvent(
			findChild(findChild(ReplicatedStorage, "ClientServices"), "WeaponService"),
			"GunFired"
		),
	}
end

function Game.get(): GameRefs
	local refs = Game.refs
	if refs == nil then
		if game.PlaceId ~= GameConfig.PLACE_ID then
			warnOnce(
				"game.place",
				`this is the {GameConfig.NAME} script, but this game is place {game.PlaceId}`
			)
		end
		local fresh = Game.resolve()
		Game.refs = fresh
		return fresh
	end
	return refs
end

local SettingsConfig = table.freeze({
	SAVE_DELAY = 1,
})

type SettingsValidate = (decoded: { [any]: any }, data: any) -> ()

type SettingsFields = {
	path: string,
	data: any,
	_files: Vault,
	_name: string,
	_validate: SettingsValidate,
	_log: Logger,
	_saveThread: thread?,
}

local Settings = {}
Settings.__index = Settings

type Settings = typeof(setmetatable({} :: SettingsFields, Settings))

local function newSettings(
	files: Vault,
	name: string,
	data: any,
	validate: SettingsValidate,
	logger: Logger
): Settings
	local self = setmetatable({} :: SettingsFields, Settings)
	self.path = files:path(name)
	self.data = data
	self._files = files
	self._name = name
	self._validate = validate
	self._log = logger
	self._saveThread = nil
	return self
end

function Settings.load(self: Settings): ()
	self._files:adopt(self._name)
	local decoded = self._files:readJson(self._name)
	if type(decoded) ~= "table" then
		return
	end
	local checked, err = try(self._validate, decoded, self.data)
	if not checked then
		self._log.warn(`{self.path}: {err} - the other settings kept their defaults`)
	end
end

function Settings.write(self: Settings): ()
	local ok, err = self._files:writeJson(self._name, self.data)
	if not ok then
		self._log.warn(`could not save settings: {err}`)
	end
end

function Settings.save(self: Settings): ()
	if self._saveThread then
		return
	end
	self._saveThread = task.delay(SettingsConfig.SAVE_DELAY, function()
		self._saveThread = nil
		self:write()
	end)
end

function Settings.flush(self: Settings): ()
	local pending = self._saveThread
	if pending == nil then
		return
	end
	self._saveThread = nil
	try(task.cancel, pending)
	self:write()
end

local JobsConfig = table.freeze({
	GENV_KEY = "CornyJobs",
})

type JobsToken = {
	name: string,
	thread: thread?,
}

local Jobs = {}

function Jobs.holder(): JobsToken?
	local held = getgenv()[JobsConfig.GENV_KEY]
	if type(held) ~= "table" or type(held.name) ~= "string" then
		return nil
	end
	local thread = held.thread
	if type(thread) == "thread" and coroutine.status(thread) == "dead" then
		return nil
	end
	return held
end

function Jobs.holderName(): string?
	local held = Jobs.holder()
	return if held then held.name else nil
end

function Jobs.claim(name: string): (JobsToken?, string?)
	local held = Jobs.holder()
	if held ~= nil then
		return nil, held.name
	end
	local token: JobsToken = { name = name, thread = coroutine.running() }
	getgenv()[JobsConfig.GENV_KEY] = token
	return token, nil
end

function Jobs.adopt(token: JobsToken, thread: thread): ()
	if rawequal(getgenv()[JobsConfig.GENV_KEY], token) then
		token.thread = thread
	end
end

function Jobs.holds(token: JobsToken): boolean
	return rawequal(getgenv()[JobsConfig.GENV_KEY], token)
end

function Jobs.release(token: JobsToken): ()
	local genv = getgenv()
	if rawequal(genv[JobsConfig.GENV_KEY], token) then
		genv[JobsConfig.GENV_KEY] = nil
	end
end

type AntiIdleFields = {
	kicksStopped: number,
	_idled: { any },
	_connection: RBXScriptConnection?,
	_handler: () -> (),
}

local AntiIdle = {}
AntiIdle.__index = AntiIdle

type AntiIdle = typeof(setmetatable({} :: AntiIdleFields, AntiIdle))

local function newAntiIdle(): AntiIdle
	local self = setmetatable({} :: AntiIdleFields, AntiIdle)
	self.kicksStopped = 0
	self._idled = {}
	self._connection = nil
	self._handler = function(): ()
		self:_onIdled()
	end
	return self
end

function AntiIdle._disableIdled(self: AntiIdle): ()
	local connectionsOf: any = getconnections
	local ok, list = pcall(connectionsOf, LocalPlayer.Idled)
	if not ok or type(list) ~= "table" then
		return
	end
	local found = false
	for _, connection in list do
		local read, fn = pcall(function(): any
			return (connection :: any).Function
		end)
		if read and fn == self._handler then
			found = true
			break
		end
	end
	if not found then
		warnOnce("antiidle.own", "could not tell the game's idle listeners from this one: left them on")
		return
	end
	for _, connection in list do
		local read, enabled, fn = pcall(function(): (any, any)
			return (connection :: any).Enabled, (connection :: any).Function
		end)
		if
			read
			and enabled ~= false
			and fn ~= self._handler
			and not table.find(self._idled, connection)
		then
			if pcall(function(): ()
				(connection :: any):Disable()
			end) then
				table.insert(self._idled, connection)
			end
		end
	end
end

function AntiIdle._onIdled(self: AntiIdle): ()
	self:_disableIdled()
	local clicked, problem = try(function(): ()
		local virtual = game:GetService("VirtualUser")
		virtual:CaptureController()
		virtual:ClickButton2(Vector2.zero)
	end)
	if clicked then
		self.kicksStopped += 1
	else
		warnOnce("antiidle.click", `could not reset the idle timer: {problem}`)
	end
end

function AntiIdle.isOn(self: AntiIdle): boolean
	return self._connection ~= nil
end

function AntiIdle.start(self: AntiIdle): ()
	if self._connection ~= nil then
		return
	end

	self._connection = LocalPlayer.Idled:Connect(self._handler)
	self:_disableIdled()
end

function AntiIdle.stop(self: AntiIdle): ()
	local connection = self._connection
	self._connection = nil
	if connection ~= nil then
		connection:Disconnect()
	end
	for _, disabled in self._idled do
		pcall(function(): ()
			(disabled :: any):Enable()
		end)
	end
	table.clear(self._idled)
end

function AntiIdle.Destroy(self: AntiIdle): ()
	self:stop()
end

local RoundConfig = table.freeze({
	KNIFE_TAG = "Weapon_Knife",
	GUN_TAG = "Weapon_Gun",
	COIN_TAG = "ServerCoinPart",
	THROWN_TAG = "ThrowingKnife",
	MAP_TAG = "CurrentMap",

	GUN_DROP = "GunDrop",
	TRAP_PART = "TrapVisual",
	TIMER_PART = "RoundTimerPart",
	KNIFE_SPEED = 96,
	CHILD_WAIT = 0.5,
	ROUND_KEYS = table.freeze({ "PlayerData", "PlayerDataChanged", "GetLatestPlayerData" }),
	ROLE_NAMES = table.freeze({
		Murderer = "Murderer",
		Sheriff = "Sheriff",
		Hero = "Hero",
		Innocent = "Innocent",
	}),
})

type RoundCoin = { part: BasePart, kind: string }

type RoundThrown = {
	object: Instance,
	origin: Vector3,
	direction: Vector3,
	speed: number,
	seenAt: number,
}

type RoundBag = { count: number, max: number? }

type RoundFields = {
	data: { [string]: any },
	map: Model?,
	mapId: string?,
	gunDrop: BasePart?,
	thrown: { [Instance]: RoundThrown },
	bags: { [string]: RoundBag },
	playing: boolean,
	ended: boolean,
	startedAt: number,
	version: number,
	_log: Logger,
	_roundTable: { [any]: any }?,
	_knives: { [Tool]: boolean },
	_guns: { [Tool]: boolean },
	_coins: { [BasePart]: boolean },
	_traps: { [BasePart]: boolean },
	_janitor: VeyraJanitor,
	_started: boolean,
}

local Round = {}
Round.__index = Round

type Round = typeof(setmetatable({} :: RoundFields, Round))

local function newRound(log: Logger): Round
	local self = setmetatable({} :: RoundFields, Round)
	self.data = {}
	self.map = nil
	self.mapId = nil
	self.gunDrop = nil
	self.thrown = {}
	self.bags = {}
	self.playing = false
	self.ended = false
	self.startedAt = 0
	self.version = 0
	self._log = log
	self._roundTable = nil
	self._knives = {}
	self._guns = {}
	self._coins = {}
	self._traps = {}
	self._janitor = Veyra.newJanitor()
	self._started = false
	return self
end

function Round._findRoundTable(): { [any]: any }?
	local finder: any = filtergc
	if type(finder) ~= "function" then
		return nil
	end
	local ok, found = try(finder, "table", { Keys = RoundConfig.ROUND_KEYS }, true)
	if ok and type(found) == "table" then
		return found
	end
	return nil
end

function Round.ownerOf(tool: Instance): Player?
	local parent = tool.Parent
	if parent == nil then
		return nil
	end
	if parent:IsA("Backpack") then
		local player = parent.Parent
		if player and player:IsA("Player") then
			return player
		end
		return nil
	end
	if parent:IsA("Model") then
		return Players:GetPlayerFromCharacter(parent)
	end
	return nil
end

function Round.positionOf(object: Instance): Vector3?
	if object:IsA("BasePart") then
		return object.Position
	end
	if object:IsA("Model") then
		local ok, pivot = try(object.GetPivot, object)
		if ok and typeof(pivot) == "CFrame" then
			return pivot.Position
		end
	end
	return nil
end

function Round._bump(self: Round): ()
	self.version += 1
end

function Round._setData(self: Round, data: any): ()
	if type(data) == "table" then
		self.data = data
		self:_bump()
	end
end

function Round._setMap(self: Round, map: Instance?): ()
	if map and map:IsA("Model") and map:IsDescendantOf(workspace) then
		self.map = map
		local id = map:GetAttribute("MapID")
		self.mapId = if type(id) == "string" and id ~= "" then id else map.Name
	else
		self.map = nil
		self.mapId = nil
	end
	self:_bump()
end

function Round._addTool(self: Round, tool: Instance, set: { [Tool]: boolean }): ()
	if tool:IsA("Tool") then
		set[tool] = true
		self:_bump()
	end
end

function Round._removeTool(self: Round, tool: Instance, set: { [Tool]: boolean }): ()
	if tool:IsA("Tool") and set[tool] then
		set[tool] = nil
		self:_bump()
	end
end

function Round._addCoin(self: Round, part: Instance): ()
	if part:IsA("BasePart") then
		self._coins[part] = true
	end
end

function Round._addThrown(self: Round, object: Instance): ()
	if self.thrown[object] then
		return
	end
	local taggedAt = os.clock()
	local function record(): boolean
		local direction = object:GetAttribute("Direction")
		if typeof(direction) ~= "Vector3" or direction.Magnitude < 1e-3 then
			return false
		end
		local blade = object:FindFirstChild("BladePosition")
		local origin: Vector3? = nil
		if blade then
			origin = Round.positionOf(blade)
		end
		if origin == nil then
			origin = Round.positionOf(object)
		end
		if origin == nil then
			return false
		end
		local speed = object:GetAttribute("ThrowSpeed")
		self.thrown[object] = {
			object = object,
			origin = origin,
			direction = direction.Unit,
			speed = if type(speed) == "number" and speed > 0
				then speed
				else RoundConfig.KNIFE_SPEED,
			seenAt = taggedAt,
		}
		return true
	end
	if record() then
		return
	end

	task.spawn(function()
		awaitSignal(object.ChildAdded, RoundConfig.CHILD_WAIT, nil, record)
		if self.thrown[object] == nil then
			record()
		end
	end)
end

function Round._watchDrop(self: Round, part: Instance): ()
	if part.Name == RoundConfig.GUN_DROP then
		local found: BasePart? = nil
		if part:IsA("BasePart") then
			found = part
		elseif part:IsA("Model") then
			found = part.PrimaryPart or part:FindFirstChildWhichIsA("BasePart", true)
		end
		if found then
			self.gunDrop = found
			self:_bump()
		end
	elseif part.Name == RoundConfig.TRAP_PART and part:IsA("BasePart") then
		self._traps[part] = true
	end
end

function Round.start(self: Round): ()
	if self._started then
		return
	end
	local refs = Game.get()
	self._started = true
	local janitor = self._janitor
	local CollectionService = game:GetService("CollectionService")

	local roundTable = Round._findRoundTable()
	self._roundTable = roundTable
	if roundTable then
		self:_setData(roundTable.PlayerData)
	else
		self._log.warn("could not read the game's round data yet: roles come from the next update")
	end

	janitor:give(refs.playerDataChanged.OnClientEvent:Connect(function(data: any)
		self:_setData(data)
		if self.map then
			self.playing = true
		end
	end))
	janitor:give(refs.roundStart.OnClientEvent:Connect(function(_seconds: any, data: any)
		self:_setData(data)
		self.playing = true
		self.ended = false
		self.startedAt = os.clock()
		table.clear(self.thrown)
		self.gunDrop = nil
	end))
	local function roundOver(): ()
		self.playing = false
		self.ended = true
		table.clear(self.thrown)
		self:_bump()
	end
	janitor:give(refs.victoryScreen.OnClientEvent:Connect(roundOver))
	janitor:give(refs.roundEndFade.OnClientEvent:Connect(roundOver))
	janitor:give(refs.loadingMap.OnClientEvent:Connect(roundOver))
	janitor:give(refs.coinCollected.OnClientEvent:Connect(function(kind: any, count: any, max: any)
		if type(kind) ~= "string" or type(count) ~= "number" then
			return
		end
		self.bags[kind] = { count = count, max = if type(max) == "number" then max else nil }
	end))
	janitor:give(refs.coinsStarted.OnClientEvent:Connect(function(bags: any)
		table.clear(self.bags)
		if type(bags) == "table" then
			for kind in bags do
				if type(kind) == "string" then
					self.bags[kind] = { count = 0, max = nil }
				end
			end
		end
	end))

	local function watchTag(tag: string, added: (Instance) -> (), removed: (Instance) -> ()): ()
		janitor:give(CollectionService:GetInstanceAddedSignal(tag):Connect(added))
		janitor:give(CollectionService:GetInstanceRemovedSignal(tag):Connect(removed))
		for _, object in CollectionService:GetTagged(tag) do
			added(object)
		end
	end
	watchTag(RoundConfig.KNIFE_TAG, function(tool: Instance)
		self:_addTool(tool, self._knives)
	end, function(tool: Instance)
		self:_removeTool(tool, self._knives)
	end)
	watchTag(RoundConfig.GUN_TAG, function(tool: Instance)
		self:_addTool(tool, self._guns)
	end, function(tool: Instance)
		self:_removeTool(tool, self._guns)
	end)
	watchTag(RoundConfig.COIN_TAG, function(part: Instance)
		self:_addCoin(part)
	end, function(part: Instance)
		if part:IsA("BasePart") then
			self._coins[part] = nil
		end
	end)
	watchTag(RoundConfig.THROWN_TAG, function(object: Instance)
		self:_addThrown(object)
	end, function(object: Instance)
		self.thrown[object] = nil
	end)
	watchTag(RoundConfig.MAP_TAG, function(map: Instance)
		self:_setMap(map)
	end, function(map: Instance)
		if self.map == map then
			self:_setMap(nil)
		end
	end)

	janitor:give(workspace.DescendantAdded:Connect(function(object: Instance)
		local name = object.Name
		if name == RoundConfig.GUN_DROP or name == RoundConfig.TRAP_PART then
			self:_watchDrop(object)
		end
	end))
	local drop = workspace:FindFirstChild(RoundConfig.GUN_DROP, true)
	if drop then
		self:_watchDrop(drop)
	end

	janitor:give(task.spawn(function()
		local all = workspace:GetDescendants()
		for index, object in all do
			if object.Name == RoundConfig.TRAP_PART then
				self:_watchDrop(object)
			end
			if index % 4000 == 0 then
				RunService.Heartbeat:Wait()
			end
		end
	end))
	if self.map and next(self.data) ~= nil then
		self.playing = true
	end
end

function Round.entry(self: Round, player: Player): { [string]: any }?
	local entry = self.data[player.Name]
	if type(entry) == "table" then
		return entry
	end
	return nil
end

function Round.toolOf(self: Round, player: Player, kind: string): Tool?
	local set: { [Tool]: boolean } = if kind == "Knife" then self._knives else self._guns
	for tool in set do
		if tool.Parent == nil then
			set[tool] = nil
			continue
		end
		if Round.ownerOf(tool) == player then
			return tool
		end
	end
	return nil
end

function Round.weapon(self: Round, player: Player): string?
	if self:toolOf(player, "Knife") then
		return "Knife"
	end
	if self:toolOf(player, "Gun") then
		return "Gun"
	end
	return nil
end

function Round.holding(self: Round, player: Player, kind: string): boolean
	local tool = self:toolOf(player, kind)
	local character = player.Character
	return tool ~= nil and character ~= nil and tool.Parent == character
end

function Round.role(self: Round, player: Player): string
	local entry = self:entry(player)
	if entry and type(entry.Role) == "string" and entry.Role ~= "" then
		return entry.Role
	end
	local weapon = self:weapon(player)
	if weapon == "Knife" then
		return RoundConfig.ROLE_NAMES.Murderer
	elseif weapon == "Gun" then
		return RoundConfig.ROLE_NAMES.Sheriff
	end
	return ""
end

function Round.perk(self: Round, player: Player): string?
	local entry = self:entry(player)
	if entry and type(entry.Perk) == "string" and entry.Perk ~= "" then
		return entry.Perk
	end
	return nil
end

function Round.body(player: Player): (Humanoid?, BasePart?)
	local character = player.Character
	if character == nil then
		return nil, nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or humanoid.Health <= 0 then
		return nil, nil
	end
	if root == nil or not root:IsA("BasePart") then
		return humanoid, nil
	end
	return humanoid, root
end

function Round.alive(self: Round, player: Player): boolean
	local entry = self:entry(player)
	if entry and entry.Dead == true then
		return false
	end
	local humanoid, root = Round.body(player)
	return humanoid ~= nil and root ~= nil
end

function Round.dead(self: Round, player: Player): boolean
	local entry = self:entry(player)
	return entry ~= nil and entry.Dead == true
end

function Round.inRound(self: Round, player: Player): boolean
	if self.map == nil or self.ended then
		return false
	end
	local entry = self:entry(player)
	if entry == nil or entry.Dead == true then
		return false
	end
	return self:alive(player)
end

function Round.withRole(self: Round, role: string): { Player }
	local found: { Player } = {}
	for _, player in Players:GetPlayers() do
		if self:role(player) == role and self:inRound(player) then
			table.insert(found, player)
		end
	end
	return found
end

function Round.murderer(self: Round): Player?
	return self:withRole(RoundConfig.ROLE_NAMES.Murderer)[1]
end

function Round.shooters(self: Round): { Player }
	local found: { Player } = {}
	for _, player in Players:GetPlayers() do
		if not self:inRound(player) then
			continue
		end
		local role = self:role(player)
		if role == RoundConfig.ROLE_NAMES.Murderer then
			continue
		end
		if
			role == RoundConfig.ROLE_NAMES.Sheriff
			or role == RoundConfig.ROLE_NAMES.Hero
			or self:toolOf(player, "Gun") ~= nil
		then
			table.insert(found, player)
		end
	end
	return found
end

function Round.coins(self: Round): { RoundCoin }
	local found: { RoundCoin } = {}
	for part in self._coins do
		if part.Parent == nil then
			self._coins[part] = nil
			continue
		end
		if part:GetAttribute("Collected") == true then
			continue
		end
		local kind = part:GetAttribute("CoinID")
		table.insert(found, { part = part, kind = if type(kind) == "string" then kind else "Coin" })
	end
	return found
end

function Round.bagFull(self: Round, kind: string): boolean
	local bag = self.bags[kind]
	if bag == nil then
		return false
	end
	local max = bag.max
	return max ~= nil and bag.count >= max
end

function Round.bagsFull(self: Round): boolean
	local any = false
	for kind in self.bags do
		any = true
		if not self:bagFull(kind) then
			return false
		end
	end
	return any
end

function Round.droppedGun(self: Round): BasePart?
	local drop = self.gunDrop
	if drop and drop:IsDescendantOf(workspace) then
		return drop
	end
	self.gunDrop = nil
	return nil
end

function Round.traps(self: Round): { BasePart }
	local found: { BasePart } = {}
	for part in self._traps do
		if not part:IsDescendantOf(workspace) then
			self._traps[part] = nil
			continue
		end
		table.insert(found, part)
	end
	return found
end

function Round.knivesInFlight(self: Round): { RoundThrown }
	local found: { RoundThrown } = {}
	for object, thrown in self.thrown do
		if object.Parent == nil then
			self.thrown[object] = nil
			continue
		end
		table.insert(found, thrown)
	end
	return found
end

function Round.timeLeft(self: Round): number?
	local part = workspace:FindFirstChild(RoundConfig.TIMER_PART)
	if part == nil then
		return nil
	end
	local seconds = part:GetAttribute("Time")
	if type(seconds) == "number" and seconds > 0 then
		return seconds
	end
	return nil
end

function Round.Destroy(self: Round): ()
	self._janitor:destroy()
	self._started = false
	table.clear(self.thrown)
	table.clear(self._coins)
	table.clear(self._knives)
	table.clear(self._guns)
	table.clear(self._traps)
end

local CheatersConfig = table.freeze({
	SAMPLE_EVERY = 0.1,
	WINDOW = 0.6,
	WALK_LIMIT = 24,
	MURDERER_LIMIT = 31,
	TELEPORT = 30,
	FLY_TIME = 2.5,
	FALL_SPEED = 8,
	GLIDE_SPEED = 12,
	GLIDE_REPORTED = 2,
	GRACE = 4,
	PAD_RADIUS = 12,
	PAD_NAMES = table.freeze({ "Teleport" }),
	FLYING_PERKS = table.freeze({ VampireBat = true }),
	INSIDE_BOX = Vector3.new(1, 2.4, 1),
	SCORES = table.freeze({
		speed = 1.5,
		walls = 1.5,
		inside = 1,
		fly = 2,
		glide = 1,
		teleport = 4,
	}),
	FLAG_SCORE = 6,
	DECAY = 0.12,
	SLOW_EVERY = 0.5,

	REASONS = table.freeze({
		speed = "too fast",
		walls = "through walls",
		inside = "inside walls",
		fly = "flying",
		glide = "gliding",
		teleport = "teleporting",
	}),
})

type CheatersSample = { t: number, at: Vector3 }

type CheatersTrack = {
	character: Model?,
	spawnedAt: number,
	samples: { CheatersSample },
	airSince: number?,
	slowAt: number,
	score: number,
	counts: { [string]: number },
}

type CheatersFields = {
	_round: Round,
	_tracks: { [Player]: CheatersTrack },
	_pads: { Vector3 },
	_padsMap: Model?,
	_boundsCFrame: CFrame?,
	_boundsSize: Vector3?,
	_lastAt: number,
	_params: RaycastParams,
	_overlap: OverlapParams,
	_connection: RBXScriptConnection?,
}

local Cheaters = {}
Cheaters.__index = Cheaters

type Cheaters = typeof(setmetatable({} :: CheatersFields, Cheaters))

local function newCheaters(round: Round): Cheaters
	local self = setmetatable({} :: CheatersFields, Cheaters)
	self._round = round
	self._tracks = {}
	self._pads = {}
	self._padsMap = nil
	self._boundsCFrame = nil
	self._boundsSize = nil
	self._lastAt = 0
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.RespectCanCollide = true
	self._params = params
	local overlap = OverlapParams.new()
	overlap.FilterType = Enum.RaycastFilterType.Exclude
	overlap.RespectCanCollide = true
	self._overlap = overlap
	self._connection = nil
	return self
end

function Cheaters.start(self: Cheaters): ()
	if self._connection then
		return
	end
	self._connection = RunService.Heartbeat:Connect(function()
		local now = os.clock()
		if now - self._lastAt < CheatersConfig.SAMPLE_EVERY then
			return
		end
		self._lastAt = now
		self:_look(now)
	end)
end

function Cheaters._readMap(self: Cheaters, map: Model?): ()
	if map == self._padsMap then
		return
	end
	self._padsMap = map
	self._pads = {}
	self._boundsCFrame = nil
	self._boundsSize = nil
	if map == nil then
		return
	end
	for _, object in map:GetDescendants() do
		if not object:IsA("BasePart") then
			continue
		end
		for _, word in CheatersConfig.PAD_NAMES do
			if
				string.find(object.Name, word, 1, true)
				or (object.Parent and string.find(object.Parent.Name, word, 1, true))
			then
				table.insert(self._pads, object.Position)
				break
			end
		end
	end
	local frame: CFrame? = nil
	local size: Vector3? = nil
	try(function()
		frame, size = map:GetBoundingBox()
	end)
	self._boundsCFrame = frame
	self._boundsSize = size
end

function Cheaters._onMap(self: Cheaters, at: Vector3): boolean
	local frame = self._boundsCFrame
	local size = self._boundsSize
	if frame == nil or size == nil then
		return false
	end
	local here = frame:PointToObjectSpace(at)
	local half = size / 2 + Vector3.one * 20
	return math.abs(here.X) <= half.X and math.abs(here.Y) <= half.Y and math.abs(here.Z) <= half.Z
end

function Cheaters._nearPad(self: Cheaters, at: Vector3): boolean
	for _, pad in self._pads do
		if (pad - at).Magnitude <= CheatersConfig.PAD_RADIUS then
			return true
		end
	end
	return false
end

function Cheaters._add(track: CheatersTrack, kind: string): ()
	track.score += CheatersConfig.SCORES[kind] or 1
	track.counts[kind] = (track.counts[kind] or 0) + 1
end

function Cheaters._grounded(self: Cheaters, humanoid: Humanoid, root: BasePart): boolean
	local reach = humanoid.HipHeight + root.Size.Y / 2 + 1.2
	return workspace:Raycast(root.Position, Vector3.new(0, -reach, 0), self._params) ~= nil
end

function Cheaters._look(self: Cheaters, now: number): ()
	local round = self._round
	local map = if round.ended then nil else round.map
	self:_readMap(map)
	local characters: { Instance } = {}
	for _, player in Players:GetPlayers() do
		if player.Character then
			table.insert(characters, player.Character)
		end
	end
	self._params.FilterDescendantsInstances = characters
	self._overlap.FilterDescendantsInstances = characters
	local graceUntil = round.startedAt + CheatersConfig.GRACE
	for _, player in Players:GetPlayers() do
		if player == LocalPlayer then
			continue
		end
		local track = self._tracks[player]
		if track == nil then
			track = {
				character = nil,
				spawnedAt = now,
				samples = {},
				airSince = nil,
				slowAt = 0,
				score = 0,
				counts = {},
			}
			self._tracks[player] = track
		end
		local elapsed = CheatersConfig.SAMPLE_EVERY
		track.score = math.max(track.score - CheatersConfig.DECAY * elapsed, 0)
		local humanoid, root = Round.body(player)
		local character = player.Character
		if
			humanoid == nil
			or root == nil
			or character == nil
			or map == nil
			or not round:inRound(player)
		then
			table.clear(track.samples)
			track.airSince = nil
			continue
		end
		if track.character ~= character then
			track.character = character
			track.spawnedAt = now
			table.clear(track.samples)
		end
		local at = root.Position
		if
			not self:_onMap(at)
			or now < graceUntil
			or now - track.spawnedAt < CheatersConfig.GRACE
		then
			table.clear(track.samples)
			table.insert(track.samples, { t = now, at = at })
			continue
		end
		local samples = track.samples
		local last = samples[#samples]
		table.insert(samples, { t = now, at = at })
		while #samples > 0 and now - samples[1].t > CheatersConfig.WINDOW * 1.5 do
			table.remove(samples, 1)
		end
		if last then
			local step = at - last.at

			if step.Magnitude >= CheatersConfig.TELEPORT then
				if not self:_nearPad(last.at) and not self:_nearPad(at) then
					Cheaters._add(track, "teleport")
				end
				table.clear(samples)
				table.insert(samples, { t = now, at = at })
				continue
			end

			if step.Magnitude > 1.5 then
				local result = workspace:Raycast(last.at, step, self._params)
				if
					result
					and result.Instance:IsA("BasePart")
					and result.Instance.Transparency < 1
				then
					Cheaters._add(track, "walls")
				end
			end
		end
		local perk = round:perk(player)
		local flies = perk ~= nil
			and CheatersConfig.FLYING_PERKS[perk] == true
			and round:role(player) == "Murderer"

		local first = samples[1]
		local span = now - first.t
		if span >= CheatersConfig.WINDOW and not flies then
			local moved = at - first.at
			local flat = Vector3.new(moved.X, 0, moved.Z).Magnitude / span
			local limit = if round:role(player) == "Murderer"
				then CheatersConfig.MURDERER_LIMIT
				else CheatersConfig.WALK_LIMIT
			if flat > limit then
				Cheaters._add(track, "speed")
				table.clear(samples)
				table.insert(samples, { t = now, at = at })
			end
		end

		if now - track.slowAt >= CheatersConfig.SLOW_EVERY then
			track.slowAt = now
			local parts = workspace:GetPartBoundsInBox(
				CFrame.new(at),
				CheatersConfig.INSIDE_BOX,
				self._overlap
			)
			for _, part in parts do
				if part.Transparency < 1 and part.CanCollide then
					Cheaters._add(track, "inside")
					break
				end
			end
			local grounded = self:_grounded(humanoid, root)
			local reported = root.AssemblyLinearVelocity
			if grounded then
				track.airSince = nil
			elseif track.airSince == nil then
				track.airSince = now
			elseif
				not flies
				and now - track.airSince >= CheatersConfig.FLY_TIME
				and reported.Y > -CheatersConfig.FALL_SPEED
			then
				Cheaters._add(track, "fly")
				track.airSince = now - CheatersConfig.FLY_TIME + 1
			end
			if #samples >= 2 then
				local older = samples[1]
				local gap = now - older.t
				if gap > 0.2 then
					local moved = at - older.at
					local flat = Vector3.new(moved.X, 0, moved.Z).Magnitude / gap
					local said = Vector3.new(reported.X, 0, reported.Z).Magnitude
					if
						flat > CheatersConfig.GLIDE_SPEED
						and said < CheatersConfig.GLIDE_REPORTED
					then
						Cheaters._add(track, "glide")
					end
				end
			end
		end
	end
	for player in self._tracks do
		if player.Parent == nil then
			self._tracks[player] = nil
		end
	end
end

function Cheaters.flagged(self: Cheaters, player: Player): boolean
	local track = self._tracks[player]
	return track ~= nil and track.score >= CheatersConfig.FLAG_SCORE
end

function Cheaters.score(self: Cheaters, player: Player): number
	local track = self._tracks[player]
	return if track then track.score else 0
end

function Cheaters.reasons(self: Cheaters, player: Player): { string }
	local track = self._tracks[player]
	local found: { string } = {}
	if track == nil then
		return found
	end
	local kinds: { string } = {}
	for kind in track.counts do
		table.insert(kinds, kind)
	end
	table.sort(kinds, function(a: string, b: string): boolean
		return track.counts[a] > track.counts[b]
	end)
	for _, kind in kinds do
		table.insert(found, CheatersConfig.REASONS[kind] or kind)
	end
	return found
end

function Cheaters.noclips(self: Cheaters, player: Player): boolean
	local track = self._tracks[player]
	if track == nil or track.score < CheatersConfig.FLAG_SCORE then
		return false
	end
	local counts = track.counts
	return (counts.walls or 0)
			+ (counts.inside or 0)
			+ (counts.teleport or 0)
			+ (counts.fly or 0)
			+ (counts.glide or 0)
		> 0
end

function Cheaters.list(self: Cheaters): { Player }
	local found: { Player } = {}
	for player, track in self._tracks do
		if track.score >= CheatersConfig.FLAG_SCORE and player.Parent ~= nil then
			table.insert(found, player)
		end
	end
	return found
end

function Cheaters.Destroy(self: Cheaters): ()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
	table.clear(self._tracks)
end

local AimConfig = table.freeze({

	PARTS = table.freeze({
		Head = table.freeze({ "Head" }),
		Chest = table.freeze({ "UpperTorso", "Torso" }),
		Middle = table.freeze({ "HumanoidRootPart" }),
		Waist = table.freeze({ "LowerTorso", "Torso" }),
		Legs = table.freeze({ "LeftUpperLeg", "RightUpperLeg", "Left Leg", "Right Leg" }),
	}),

	PART_CHOICES = table.freeze({
		table.freeze({ "Middle", "Middle of body" }),
		table.freeze({ "Chest", "Chest" }),
		table.freeze({ "Head", "Head" }),
		table.freeze({ "Waist", "Waist" }),
		table.freeze({ "Legs", "Legs" }),
	}),
	DEFAULT_PART = "Middle",
	SAMPLES = 8,
	WINDOW = 0.15,
	MAX_SPEED = 120,
	DEFAULT_PING = 0.1,
	MAX_PING = 1,
	SERVER_DELAY = 0.03,
	FLOOR_RAY = 60,
	ITERATIONS = 5,
	RAY_LENGTH = 400,
	SEE_THROUGH = 1,
	PASSTHROUGH_TAG = "WeaponPassthrough",
	MOUSE_LOCK = "MouseLock",
	FORGET = 5,
	GROUND_REACH = 1.2,
})

type AimSample = { t: number, at: Vector3 }

type AimTrack = {
	samples: { AimSample },
	velocity: Vector3,
	seenAt: number,
}

type AimFields = {
	lead: number,
	_tracks: { [Model]: AimTrack },
	_connection: RBXScriptConnection?,
}

local Aim = {}
Aim.__index = Aim

type Aim = typeof(setmetatable({} :: AimFields, Aim))

local function newAim(): Aim
	local self = setmetatable({} :: AimFields, Aim)
	self.lead = 1
	self._tracks = {}
	self._connection = nil
	return self
end

function Aim.start(self: Aim): ()
	if self._connection then
		return
	end
	self._connection = RunService.Heartbeat:Connect(function()
		self:_sample()
	end)
end

function Aim._sample(self: Aim): ()
	local now = os.clock()
	for character, track in self._tracks do
		local root = character:FindFirstChild("HumanoidRootPart")
		local forgotten = now - track.seenAt > AimConfig.FORGET
		if forgotten or character.Parent == nil or root == nil or not root:IsA("BasePart") then
			self._tracks[character] = nil
			continue
		end
		local samples = track.samples
		table.insert(samples, { t = now, at = root.Position })
		if #samples > AimConfig.SAMPLES then
			table.remove(samples, 1)
		end

		local newest = samples[#samples]
		local oldest = samples[1]
		for index = #samples - 1, 1, -1 do
			oldest = samples[index]
			if newest.t - oldest.t >= AimConfig.WINDOW then
				break
			end
		end
		local span = newest.t - oldest.t
		if span > 1e-3 then
			local velocity = (newest.at - oldest.at) / span
			if velocity.Magnitude <= AimConfig.MAX_SPEED then
				track.velocity = velocity
			else

				table.clear(samples)
				table.insert(samples, newest)
				track.velocity = Vector3.zero
			end
		end
	end
end

function Aim.velocity(self: Aim, character: Model): Vector3
	local track = self._tracks[character]
	if track == nil then
		local root = character:FindFirstChild("HumanoidRootPart")
		local velocity = if root and root:IsA("BasePart")
			then root.AssemblyLinearVelocity
			else Vector3.zero
		self._tracks[character] = { samples = {}, velocity = velocity, seenAt = os.clock() }
		return velocity
	end
	track.seenAt = os.clock()
	return track.velocity
end

function Aim.partOf(character: Model, choice: string): (BasePart?, Vector3?)
	local names = AimConfig.PARTS[choice] or AimConfig.PARTS[AimConfig.DEFAULT_PART]
	if choice == "Legs" then

		local sum = Vector3.zero
		local count = 0
		local first: BasePart? = nil
		for _, name in names do
			local part = character:FindFirstChild(name)
			if part and part:IsA("BasePart") then
				sum += part.Position
				count += 1
				first = first or part
			end
		end
		if count > 0 and first then
			return first, sum / count
		end
	else
		for _, name in names do
			local part = character:FindFirstChild(name)
			if part and part:IsA("BasePart") then
				return part, part.Position
			end
		end
	end
	local root = character:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		return root, root.Position
	end
	return nil, nil
end

function Aim.latency(): number
	local ok, ping = try(LocalPlayer.GetNetworkPing, LocalPlayer)
	if ok and type(ping) == "number" and ping > 0 and ping < AimConfig.MAX_PING then
		return ping
	end
	return AimConfig.DEFAULT_PING
end

function Aim.shotDelay(): number
	return Aim.latency() + AimConfig.SERVER_DELAY
end

function Aim.floorBelow(at: Vector3, ignore: { Instance }): number?
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.RespectCanCollide = true
	params.FilterDescendantsInstances = ignore
	local result = workspace:Raycast(at, Vector3.new(0, -AimConfig.FLOOR_RAY, 0), params)
	if result then
		return result.Position.Y
	end
	return nil
end

function Aim.grounded(humanoid: Humanoid, root: BasePart): boolean
	local character = root.Parent
	local floor = Aim.floorBelow(root.Position, if character then { character } else {})
	if floor == nil then
		return false
	end
	return root.Position.Y - floor <= humanoid.HipHeight + root.Size.Y / 2 + AimConfig.GROUND_REACH
end

function Aim.predict(self: Aim, character: Model, choice: string, ahead: number): Vector3?
	local part, point = Aim.partOf(character, choice)
	local root = character:FindFirstChild("HumanoidRootPart")
	if part == nil or point == nil or root == nil or not root:IsA("BasePart") then
		return nil
	end
	if self.lead <= 0 then
		return point
	end
	local velocity = self:velocity(character) * self.lead
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local airborne = humanoid ~= nil and not Aim.grounded(humanoid, root)
	local flat = Vector3.new(velocity.X, 0, velocity.Z) * ahead
	if not airborne then
		return point + flat
	end

	local gravity = workspace.Gravity
	local rise = velocity.Y * ahead - 0.5 * gravity * ahead * ahead
	local rootAt = root.Position + flat + Vector3.new(0, rise, 0)
	local hip = if humanoid then humanoid.HipHeight + root.Size.Y / 2 else 3
	local floor = Aim.floorBelow(root.Position + flat + Vector3.new(0, 2, 0), { character })
	if floor and rootAt.Y < floor + hip then
		rootAt = Vector3.new(rootAt.X, floor + hip, rootAt.Z)
	end
	return rootAt + (point - root.Position)
end

function Aim.intercept(
	self: Aim,
	origin: Vector3,
	speed: number,
	character: Model,
	choice: string,
	delay: number
): (Vector3?, number?)
	local point = self:predict(character, choice, delay)
	if point == nil or speed <= 0 then
		return nil, nil
	end
	local flight = (point - origin).Magnitude / speed
	for _ = 1, AimConfig.ITERATIONS do
		local ahead = self:predict(character, choice, delay + flight)
		if ahead == nil then
			return nil, nil
		end
		point = ahead
		flight = (ahead - origin).Magnitude / speed
	end

	local check = self:predict(character, choice, delay + flight)
	if check and (check - point).Magnitude > speed * 0.1 + 1 then
		return nil, nil
	end
	return point, flight
end

function Aim.ignoreList(extra: { Instance }): { Instance }
	local list: { Instance } = table.clone(extra)
	local CollectionService = game:GetService("CollectionService")
	for _, object in CollectionService:GetTagged(AimConfig.PASSTHROUGH_TAG) do
		table.insert(list, object)
	end
	return list
end

function Aim.clear(from: Vector3, to: Vector3, target: Model?): boolean
	local ignore: { Instance } = {}
	local mine = LocalPlayer.Character
	if mine then
		table.insert(ignore, mine)
	end
	ignore = Aim.ignoreList(ignore)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = ignore
	local offset = to - from
	if offset.Magnitude > AimConfig.RAY_LENGTH then
		return false
	end
	for _ = 1, 12 do
		local result = workspace:Raycast(from, offset, params)
		if result == nil then
			return true
		end
		local hit = result.Instance
		if target and hit:IsDescendantOf(target) then
			return true
		end
		if hit:IsA("BasePart") and hit.Transparency >= AimConfig.SEE_THROUGH then
			table.insert(ignore, hit)
			params.FilterDescendantsInstances = ignore
			continue
		end

		local model = hit:FindFirstAncestorOfClass("Model")
		if target and model == target then
			return true
		end
		return false
	end
	return false
end

function Aim.cursor(): Vector2
	local camera: Camera? = workspace.CurrentCamera
	local scripts = LocalPlayer:FindFirstChild("PlayerScripts")
	local lock = if scripts then scripts:FindFirstChild(AimConfig.MOUSE_LOCK) else nil
	local gamepad = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
	if camera and lock and lock:GetAttribute("Enabled") == true and not gamepad then
		return camera.ViewportSize / 2
	end
	return UserInputService:GetMouseLocation()
end

function Aim.toScreen(at: Vector3): (Vector2, boolean)
	local camera: Camera? = workspace.CurrentCamera
	if camera == nil then
		return Vector2.zero, false
	end

	local point, visible = camera:WorldToViewportPoint(at)
	return Vector2.new(point.X, point.Y), visible and point.Z > 0
end

function Aim.nearestToCursor(
	players: { Player },
	choice: string,
	radius: number,
	from: Vector3?
): Player?
	local cursor = Aim.cursor()
	local best: Player? = nil
	local bestDistance = radius
	for _, player in players do
		local character = player.Character
		if character == nil then
			continue
		end
		local _, point = Aim.partOf(character, choice)
		if point == nil then
			continue
		end
		local screen, visible = Aim.toScreen(point)
		if not visible then
			continue
		end
		local distance = (screen - cursor).Magnitude
		if distance > bestDistance then
			continue
		end
		if from and not Aim.clear(from, point, character) then
			continue
		end
		best = player
		bestDistance = distance
	end
	return best
end

function Aim.bestShot(
	self: Aim,
	origin: Vector3,
	character: Model,
	first: string,
	anyPart: boolean,
	delay: number,
	clearOnly: boolean,
	range: number
): Vector3?
	local choices: { string } = { first }
	if anyPart then
		for _, choice in AimConfig.PART_CHOICES do
			if choice[1] ~= first then
				table.insert(choices, choice[1])
			end
		end
	end
	for _, choice in choices do
		local point = self:predict(character, choice, delay)
		if point == nil or (point - origin).Magnitude > range then
			continue
		end
		if not clearOnly or Aim.clear(origin, point, character) then
			return point
		end
	end
	return nil
end

function Aim.Destroy(self: Aim): ()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
	table.clear(self._tracks)
end

local WeaponsConfig = table.freeze({
	HOOK_KEY = "CornyMM2Weapons",
	HOOK_VERSION = 1,
	SERVICE_KEYS = table.freeze({
		"GetMouseTargetCFrame",
		"GetTargetPosition",
		"IsMouseLockEnabled",
	}),
	AIM_NAME = "GetMouseTargetCFrame",
	AIM_SOURCE = "WeaponService",
	KNIFE_TAG = "Weapon_Knife",
	GUN_TAG = "Weapon_Gun",
	EQUIP_WAIT = 1,
	EQUIPPED_FOR = 0.15,
	STAB_WINDOW = 0.85,
	STAB_COOLDOWN = 0.85,
	CONFIRM = 0.25,
	SWINGS = table.freeze({ "Slash", "Downstab", "DualSlash", "DualStab" }),
	TOUCH_DELAY = 0.05,
	DEFAULT_CHARGE = 1,
	CONTEXT = "InputContext",
	GAMEPLAY = "GameplayContext",
	THROW = "Throw",
	RELEASE_AFTER = 0.05,
	GUN_ORIGIN = "GunRaycastAttachment",

	RELOAD_START = 1,
	RELOAD_MAX = 4,
	TRY_GAP = 0.35,
	FIRE_WAIT = 0.6,
})

type WeaponsAimer = (kind: string) -> CFrame?

type WeaponsEntry = { priority: number, aim: WeaponsAimer }

type WeaponsHook = {
	version: number,
	originals: { [any]: any },
	aimers: { [string]: WeaponsEntry },
	complete: boolean?,
	shotAt: number?,
	triedAt: number?,
	reload: number?,
	shots: number?,
}

type WeaponsFields = {
	stabbedAt: number,
	thrownAt: number,
	strikes: number,
	_pendingStab: number?,
	_touched: { [BasePart]: boolean },
	_equippedAt: number,
	_equippedTool: Tool?,
	_log: Logger,
	_connection: RBXScriptConnection?,
}

local Weapons = {}
Weapons.__index = Weapons

type Weapons = typeof(setmetatable({} :: WeaponsFields, Weapons))

local function newWeapons(log: Logger): Weapons
	local self = setmetatable({} :: WeaponsFields, Weapons)
	self.stabbedAt = -10
	self.thrownAt = -10
	self.strikes = 0
	self._pendingStab = nil
	self._touched = {}
	self._equippedAt = 0
	self._equippedTool = nil
	self._log = log
	self._connection = nil
	return self
end

function Weapons.hookState(): WeaponsHook?
	local genv = getgenv()
	local existing = genv[WeaponsConfig.HOOK_KEY]
	if existing == nil then
		local made: WeaponsHook =
			{ version = WeaponsConfig.HOOK_VERSION, originals = {}, aimers = {} }
		genv[WeaponsConfig.HOOK_KEY] = made
		return made
	end
	if type(existing) == "table" and existing.version == WeaponsConfig.HOOK_VERSION then
		return existing :: WeaponsHook
	end
	return nil
end

function Weapons.kindOf(tool: Instance): string?
	local CollectionService = game:GetService("CollectionService")
	if CollectionService:HasTag(tool, WeaponsConfig.KNIFE_TAG) then
		return "Knife"
	end
	if CollectionService:HasTag(tool, WeaponsConfig.GUN_TAG) then
		return "Gun"
	end
	return nil
end

function Weapons.held(): (string?, Tool?)
	local character = LocalPlayer.Character
	if character == nil then
		return nil, nil
	end
	for _, child in character:GetChildren() do
		if child:IsA("Tool") then
			local kind = Weapons.kindOf(child)
			if kind then
				return kind, child
			end
		end
	end
	return nil, nil
end

function Weapons.mine(kind: string): Tool?
	local places: { Instance? } =
		{ LocalPlayer.Character, LocalPlayer:FindFirstChildOfClass("Backpack") }
	for _, place in places do
		if place == nil then
			continue
		end
		for _, child in place:GetChildren() do
			if child:IsA("Tool") and Weapons.kindOf(child) == kind then
				return child
			end
		end
	end
	return nil
end

function Weapons.gunOrigin(): Vector3?
	local root = rootPart()
	if root == nil then
		return nil
	end
	local attachment = root:FindFirstChild(WeaponsConfig.GUN_ORIGIN)
	if attachment and attachment:IsA("Attachment") then
		return attachment.WorldPosition
	end
	return root.Position + Vector3.new(0, 1.5, 0)
end

function Weapons._service(): { [any]: any }?
	local finder: any = filtergc
	if type(finder) ~= "function" then
		return nil
	end
	local ok, found = try(finder, "table", { Keys = WeaponsConfig.SERVICE_KEYS }, true)
	if ok and type(found) == "table" then
		return found
	end
	return nil
end

function Weapons._targets(): { any }
	local found: { any } = {}
	local service = Weapons._service()
	if service then
		local fn = rawget(service, WeaponsConfig.AIM_NAME)
		if type(fn) == "function" then
			table.insert(found, fn)
			return found
		end
	end
	local finder: any = filtergc
	if type(finder) ~= "function" then
		return found
	end
	local ok, list =
		try(finder, "function", { Name = WeaponsConfig.AIM_NAME, IgnoreExecutor = true }, false)
	if not ok or type(list) ~= "table" then
		return found
	end
	for _, fn in list do
		local okSource, source = try(debug.info, fn, "s")
		if
			okSource
			and type(source) == "string"
			and string.find(source, WeaponsConfig.AIM_SOURCE, 1, true)
		then
			table.insert(found, fn)
		end
	end
	return found
end

function Weapons.askGame(): (boolean, any)
	local service = Weapons._service()
	if service == nil then
		return false, "the game's weapon service was not found"
	end
	return try(function(): any
		return service:GetMouseTargetCFrame()
	end)
end

function Weapons._complete(hooks: WeaponsHook): boolean
	if hooks.complete ~= nil then
		return hooks.complete
	end
	return next(hooks.originals) ~= nil
end

function Weapons.install(self: Weapons): (WeaponsHook?, string?)
	local hooks = Weapons.hookState()
	if hooks == nil then
		return nil, "old"
	end
	if Weapons._complete(hooks) then
		return hooks, nil
	end
	local hookFunction: any = hookfunction
	if type(hookFunction) ~= "function" then
		return nil, "this executor has no hookfunction"
	end
	local targets = Weapons._targets()
	if #targets == 0 then
		return nil, "missing"
	end
	for _, target in targets do
		if hooks.originals[target] ~= nil then
			continue
		end
		local original: any = nil

		local function dispatch(...: any): ...any
			local kind = Weapons.held()
			if kind then
				local best: CFrame? = nil
				local bestPriority = -math.huge
				for owner, entry in hooks.aimers do
					if entry.priority <= bestPriority then
						continue
					end
					local ok, result = pcall(entry.aim, kind)
					if not ok then
						warnOnce(`weapons.aim.{owner}`, `{owner} (while aiming): {result}`)
					elseif typeof(result) == "CFrame" then
						best = result
						bestPriority = entry.priority
					end
				end
				if best then
					return best
				end
			end
			return original(...)
		end
		local ok, result = try(hookFunction, target, dispatch)
		if not ok or type(result) ~= "function" then
			hooks.complete = false
			return nil, `could not hook the game's aim: {result}`
		end
		original = result
		hooks.originals[target] = result
	end
	hooks.complete = true
	self._log.info(`aim hook ready ({#targets} function)`)
	return hooks, nil
end

function Weapons.setAimer(owner: string, priority: number, aim: WeaponsAimer): ()
	local hooks = Weapons.hookState()
	if hooks then
		hooks.aimers[owner] = { priority = priority, aim = aim }
	end
end

function Weapons.clearAimer(owner: string, aim: WeaponsAimer): ()
	local hooks = Weapons.hookState()
	if hooks then
		local entry = hooks.aimers[owner]
		if entry and rawequal(entry.aim, aim) then
			hooks.aimers[owner] = nil
		end
	end
end

function Weapons.start(self: Weapons): ()
	if self._connection then
		return
	end
	local refs = Game.get()
	self._connection = refs.gunFired.OnClientEvent:Connect(function(gun: any)
		if typeof(gun) ~= "Instance" then
			return
		end
		local character = LocalPlayer.Character
		local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
		local mine = (character ~= nil and gun:IsDescendantOf(character))
			or (backpack ~= nil and gun:IsDescendantOf(backpack))
		if not mine then
			return
		end
		local hooks = Weapons.hookState()
		if hooks then
			hooks.shotAt = os.clock()
			hooks.shots = (hooks.shots or 0) + 1
		end
	end)
end

function Weapons.equip(kind: string, stop: StopToken?): Tool?
	local heldKind, heldTool = Weapons.held()
	if heldKind == kind then
		return heldTool
	end
	local tool = Weapons.mine(kind)
	local character = LocalPlayer.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if tool == nil or character == nil or humanoid == nil or humanoid.Health <= 0 then
		return nil
	end
	local ok = try(humanoid.EquipTool, humanoid, tool)
	if not ok then
		return nil
	end
	if tool.Parent ~= character then
		awaitSignal(tool.AncestryChanged, WeaponsConfig.EQUIP_WAIT, stop, function(): boolean
			return tool.Parent == character
		end)
	end
	if tool.Parent == character then
		return tool
	end
	return nil
end

function Weapons.stabbing(self: Weapons): boolean
	return self._pendingStab == nil and os.clock() - self.stabbedAt < WeaponsConfig.STAB_WINDOW
end

function Weapons.chargeTime(knife: Tool?): number
	if knife then
		local seconds = knife:GetAttribute("ThrowSpeed")
		if type(seconds) == "number" and seconds > 0 and seconds < 5 then
			return seconds
		end
	end
	return WeaponsConfig.DEFAULT_CHARGE
end

function Weapons.canStab(self: Weapons): boolean
	local kind, tool = Weapons.held()
	if kind ~= "Knife" or tool == nil then
		return false
	end
	local now = os.clock()
	if tool ~= self._equippedTool then
		self._equippedTool = tool
		self._equippedAt = now
	end
	if now - self._equippedAt < WeaponsConfig.EQUIPPED_FOR then
		return false
	end
	if tool:GetAttribute("Disabled") == true then
		return false
	end
	if now - self.thrownAt < Weapons.chargeTime(tool) * 2 then
		return false
	end
	if self._pendingStab ~= nil then
		return false
	end
	return now - self.stabbedAt >= WeaponsConfig.STAB_COOLDOWN
end

function Weapons._swingIds(tool: Tool): { [string]: boolean }
	local ids: { [string]: boolean } = {}
	for _, name in WeaponsConfig.SWINGS do
		local animation = tool:FindFirstChild(name, true)
		if animation and animation:IsA("Animation") then
			local number = string.match(animation.AnimationId, "(%d+)%s*$")
			if number then
				ids[number] = true
			end
		end
	end
	return ids
end

function Weapons._swinging(tool: Tool): boolean
	local character = LocalPlayer.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local animator = if humanoid then humanoid:FindFirstChildOfClass("Animator") else nil
	if animator == nil then
		return false
	end
	local ids = Weapons._swingIds(tool)
	for _, track in animator:GetPlayingAnimationTracks() do
		local animation = track.Animation
		local number = if animation then string.match(animation.AnimationId, "(%d+)%s*$") else nil
		if number and ids[number] then
			return true
		end
	end
	return false
end

function Weapons.stab(self: Weapons): boolean
	if not self:canStab() then
		return false
	end
	local _, tool = Weapons.held()
	if tool == nil then
		return false
	end
	local ok = try(tool.Activate, tool)
	if ok then
		self._pendingStab = os.clock()
	end
	return ok
end

function Weapons.touch(self: Weapons, part: BasePart): boolean
	local kind, tool = Weapons.held()
	if kind ~= "Knife" or tool == nil or not self:stabbing() then
		return false
	end
	local handle = tool:FindFirstChild("Handle")
	local toucher: any = firetouchinterest
	if handle == nil or not handle:IsA("BasePart") or type(toucher) ~= "function" then
		return false
	end
	local ok = try(toucher, handle, part, 0)
	try(toucher, handle, part, 1)
	return ok
end

function Weapons.strike(self: Weapons, parts: { BasePart }): boolean
	local now = os.clock()
	local kind, tool = Weapons.held()

	local pending = self._pendingStab
	if pending and tool and kind == "Knife" then
		if Weapons._swinging(tool) then
			self._pendingStab = nil
			self.stabbedAt = pending
			table.clear(self._touched)
		elseif now - pending > WeaponsConfig.CONFIRM then
			self._pendingStab = nil
		end
	elseif pending then
		self._pendingStab = nil
	end
	if #parts == 0 or kind ~= "Knife" then
		return false
	end
	if self:canStab() then
		self:stab()
		return true
	end
	if self:stabbing() and now - self.stabbedAt >= WeaponsConfig.TOUCH_DELAY then
		for _, part in parts do
			if not self._touched[part] and part.Parent ~= nil then
				self._touched[part] = true
				if self:touch(part) then
					self.strikes += 1
				end
			end
		end
	end
	return true
end

function Weapons._throwAction(): Instance?
	local gui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local context = if gui then gui:FindFirstChild(WeaponsConfig.CONTEXT) else nil
	local gameplay = if context then context:FindFirstChild(WeaponsConfig.GAMEPLAY) else nil
	if gameplay then
		return gameplay:FindFirstChild(WeaponsConfig.THROW)
	end
	return nil
end

function Weapons.throw(self: Weapons): boolean
	local kind = Weapons.held()
	local action = Weapons._throwAction()
	if kind ~= "Knife" or action == nil then
		return false
	end
	local fired = try(function(): ()
		(action :: any):Fire(true)
	end)
	if fired then
		self.thrownAt = os.clock()
		task.delay(WeaponsConfig.RELEASE_AFTER, function()
			try(function(): ()
				(action :: any):Fire(false)
			end)
		end)
		return true
	end

	local okSignal, pressed = try(function(): any
		return (action :: any).Pressed
	end)
	local fire: any = firesignal
	if not okSignal or typeof(pressed) ~= "RBXScriptSignal" or type(fire) ~= "function" then
		warnOnce("weapons.throw", "the game's throw action could not be pressed")
		return false
	end
	self.thrownAt = os.clock()
	task.spawn(function()
		try(fire, pressed)
	end)
	return true
end

function Weapons.gunReady(): boolean
	local hooks = Weapons.hookState()
	if hooks == nil then
		return false
	end
	local now = os.clock()
	local triedAt = hooks.triedAt or -10
	local shotAt = hooks.shotAt or -10
	if now - triedAt < WeaponsConfig.TRY_GAP then
		return false
	end

	if triedAt > shotAt and now - triedAt >= WeaponsConfig.FIRE_WAIT then
		local waited = triedAt - shotAt
		if waited < WeaponsConfig.RELOAD_MAX then
			hooks.reload = math.max(hooks.reload or WeaponsConfig.RELOAD_START, waited + 0.05)
		end
	end
	return now - shotAt >= (hooks.reload or WeaponsConfig.RELOAD_START)
end

function Weapons.reloadTime(): number
	local hooks = Weapons.hookState()
	return if hooks then hooks.reload or WeaponsConfig.RELOAD_START else WeaponsConfig.RELOAD_START
end

function Weapons.shoot(): boolean
	local kind, tool = Weapons.held()
	if kind ~= "Gun" or tool == nil then
		return false
	end
	local ok = try(tool.Activate, tool)
	if ok then
		local hooks = Weapons.hookState()
		if hooks then
			hooks.triedAt = os.clock()
		end
	end
	return ok
end

function Weapons.Destroy(self: Weapons): ()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
end

local ThreatsConfig = table.freeze({

	CHARGE_IDS = table.freeze({ "1957618848" }),
	CHARGE_NAME = "ThrowCharge",
	HOLD_NAME = "ThrowHold",
	DEFAULT_CHARGE = 1,
	CHARGE_GRACE = 0.4,
	HIT_RADIUS = 2.6,
	HIT_ABOVE = 2.8,
	HIT_BELOW = 3.4,
	MARGIN = 1.5,
	HORIZON = 1.5,
	JUMP_TIME = 0.15,
	JUMP_LIMIT = 0.42,

	ROOM = 7,
	STRAFE_MIN = 0.25,
	STRAFE_MAX = 0.6,
	THROW_RANGE = 160,
	EYE = 1.5,
})

type ThreatsCharge = { thrower: Player, startedAt: number, releaseAt: number }

type ThreatsIncoming = {
	thrown: RoundThrown,
	hitIn: number,
	miss: number,
	across: Vector3,
	height: number,
}

type ThreatsDodge = { direction: Vector3?, jump: boolean, reason: string }

type ThreatsFields = {
	charge: ThreatsCharge?,
	dodges: number,
	_round: Round,
	_aim: Aim,
	_watched: Model?,
	_watchConnections: { RBXScriptConnection },
	_strafeSide: number,
	_strafeUntil: number,
	_dodged: { [Instance]: boolean },
	_random: Random,
	_connection: RBXScriptConnection?,
}

local Threats = {}
Threats.__index = Threats

type Threats = typeof(setmetatable({} :: ThreatsFields, Threats))

local function newThreats(round: Round, aim: Aim): Threats
	local self = setmetatable({} :: ThreatsFields, Threats)
	self.charge = nil
	self.dodges = 0
	self._round = round
	self._aim = aim
	self._watched = nil
	self._watchConnections = {}
	self._strafeSide = 1
	self._strafeUntil = 0
	self._dodged = {}
	self._random = Random.new()
	self._connection = nil
	return self
end

function Threats.start(self: Threats): ()
	if self._connection then
		return
	end
	self._connection = RunService.Heartbeat:Connect(function()
		self:_follow()
	end)
end

function Threats.animationNumber(id: string): string
	return string.match(id, "(%d+)%s*$") or id
end

function Threats._chargeIds(knife: Tool?): { [string]: boolean }
	local ids: { [string]: boolean } = {}
	for _, id in ThreatsConfig.CHARGE_IDS do
		ids[id] = true
	end
	if knife then
		for _, name in { ThreatsConfig.CHARGE_NAME, ThreatsConfig.HOLD_NAME } do
			local animation = knife:FindFirstChild(name, true)
			if animation and animation:IsA("Animation") then
				ids[Threats.animationNumber(animation.AnimationId)] = true
			end
		end
	end
	return ids
end

function Threats.chargeTime(knife: Tool?): number
	if knife then
		local seconds = knife:GetAttribute("ThrowSpeed")
		if type(seconds) == "number" and seconds > 0 and seconds < 5 then
			return seconds
		end
	end
	return ThreatsConfig.DEFAULT_CHARGE
end

function Threats._unwatch(self: Threats): ()
	for _, connection in self._watchConnections do
		connection:Disconnect()
	end
	table.clear(self._watchConnections)
	self._watched = nil
end

function Threats._follow(self: Threats): ()
	local murderer = self._round:murderer()
	local character = if murderer then murderer.Character else nil
	if character ~= self._watched then
		self:_unwatch()
		self.charge = nil
		if murderer and character then
			self:_watch(murderer, character)
		end
	end
	local charge = self.charge
	if charge and os.clock() > charge.releaseAt + ThreatsConfig.CHARGE_GRACE then
		self.charge = nil
	end
	for object in self._dodged do
		if object.Parent == nil then
			self._dodged[object] = nil
		end
	end
end

function Threats._watch(self: Threats, murderer: Player, character: Model): ()
	self._watched = character
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local animator = if humanoid then humanoid:FindFirstChildOfClass("Animator") else nil
	if animator == nil then
		self._watched = nil
		return
	end
	table.insert(
		self._watchConnections,
		animator.AnimationPlayed:Connect(function(track: AnimationTrack)
			local animation: Animation? = track.Animation
			if animation == nil then
				return
			end
			local knife = self._round:toolOf(murderer, "Knife")
			local ids = Threats._chargeIds(knife)
			if not ids[Threats.animationNumber(animation.AnimationId)] then
				return
			end
			local now = os.clock()
			self.charge = {
				thrower = murderer,
				startedAt = now,
				releaseAt = now + Threats.chargeTime(knife),
			}
			table.insert(
				self._watchConnections,
				track.Stopped:Connect(function()
					local charge = self.charge
					if charge and charge.startedAt == now then

						charge.releaseAt = math.min(charge.releaseAt, os.clock())
					end
				end)
			)
		end)
	)
end

function Threats.knifeNow(thrown: RoundThrown): Vector3
	local flown = (os.clock() - thrown.seenAt + Aim.latency() / 2) * thrown.speed
	return thrown.origin + thrown.direction * flown
end

function Threats.incoming(self: Threats, root: BasePart, velocity: Vector3): ThreatsIncoming?
	local best: ThreatsIncoming? = nil

	local lag = Aim.latency() / 2
	local me = root.Position - velocity * lag
	for _, thrown in self._round:knivesInFlight() do
		local knife = Threats.knifeNow(thrown)
		local knifeVelocity = thrown.direction * thrown.speed
		local relative = me - knife
		local closing = velocity - knifeVelocity
		local closingSquared = closing:Dot(closing)
		if closingSquared < 1e-6 then
			continue
		end
		local t = -relative:Dot(closing) / closingSquared
		if t < 0 or t > ThreatsConfig.HORIZON then
			continue
		end
		local offset = relative + closing * t
		local flat = Vector3.new(offset.X, 0, offset.Z)
		local height = -offset.Y
		local reach = ThreatsConfig.HIT_RADIUS + ThreatsConfig.MARGIN
		if flat.Magnitude > reach then
			continue
		end
		if
			height > ThreatsConfig.HIT_ABOVE + ThreatsConfig.MARGIN
			or height < -ThreatsConfig.HIT_BELOW - ThreatsConfig.MARGIN
		then
			continue
		end

		local along = Vector3.new(thrown.direction.X, 0, thrown.direction.Z)
		local across = if along.Magnitude > 1e-3
			then Vector3.new(-along.Z, 0, along.X).Unit
			else Vector3.new(1, 0, 0)
		if flat:Dot(across) < 0 then
			across = -across
		end
		if best == nil or t < best.hitIn then
			best = {
				thrown = thrown,
				hitIn = t,
				miss = flat.Magnitude,
				across = across,
				height = height,
			}
		end
	end
	return best
end

function Threats.room(root: BasePart, direction: Vector3): number
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.RespectCanCollide = true
	local ignore: { Instance } = {}
	for _, player in Players:GetPlayers() do
		if player.Character then
			table.insert(ignore, player.Character)
		end
	end
	params.FilterDescendantsInstances = ignore
	local best = ThreatsConfig.ROOM
	for _, rise in { -1, 1 } do
		local from = root.Position + Vector3.new(0, rise, 0)
		local result = workspace:Raycast(from, direction * ThreatsConfig.ROOM, params)
		if result then
			best = math.min(best, (result.Position - from).Magnitude)
		end
	end

	local ahead = root.Position + direction * math.min(best, 4)
	local floor = workspace:Raycast(ahead, Vector3.new(0, -12, 0), params)
	if floor == nil then
		best = math.min(best, 1)
	end
	return best
end

function Threats.seenBy(player: Player, root: BasePart): boolean
	local _, theirRoot = Round.body(player)
	if theirRoot == nil then
		return false
	end
	local from = theirRoot.Position + Vector3.new(0, ThreatsConfig.EYE, 0)
	if (from - root.Position).Magnitude > ThreatsConfig.THROW_RANGE then
		return false
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignore: { Instance } = {}
	local character = player.Character
	if character then
		table.insert(ignore, character)
	end
	params.FilterDescendantsInstances = Aim.ignoreList(ignore)
	local result = workspace:Raycast(from, root.Position - from, params)
	if result == nil then
		return true
	end
	local mine = LocalPlayer.Character
	return mine ~= nil and result.Instance:IsDescendantOf(mine)
end

function Threats.gunOnYou(self: Threats, root: BasePart): Player?
	for _, shooter in self._round:shooters() do
		if shooter == LocalPlayer then
			continue
		end
		if self._round:holding(shooter, "Gun") and Threats.seenBy(shooter, root) then
			return shooter
		end
	end
	return nil
end

function Threats.strafe(self: Threats, root: BasePart, from: Vector3): Vector3
	local now = os.clock()
	if now >= self._strafeUntil then
		self._strafeSide = if self._random:NextNumber() < 0.5 then 1 else -1
		self._strafeUntil = now
			+ self._random:NextNumber(ThreatsConfig.STRAFE_MIN, ThreatsConfig.STRAFE_MAX)
	end
	local toMe = root.Position - from
	local flat = Vector3.new(toMe.X, 0, toMe.Z)
	if flat.Magnitude < 1e-3 then
		flat = Vector3.new(0, 0, 1)
	end
	local across = Vector3.new(-flat.Z, 0, flat.X).Unit * self._strafeSide
	if Threats.room(root, across) < 2 then
		self._strafeSide = -self._strafeSide
		across = -across
	end
	return across
end

function Threats.dodge(self: Threats, root: BasePart, velocity: Vector3): ThreatsDodge?
	local incoming = self:incoming(root, velocity)
	if incoming then
		local object = incoming.thrown.object
		if not self._dodged[object] then
			self._dodged[object] = true
			self.dodges += 1
		end
		local across = incoming.across
		if Threats.room(root, across) < 2.5 and Threats.room(root, -across) >= 2.5 then
			across = -across
		end

		local jump = incoming.hitIn >= ThreatsConfig.JUMP_TIME
			and incoming.hitIn <= ThreatsConfig.JUMP_LIMIT
			and incoming.height > -1.5
			and incoming.height < 2
		return { direction = across, jump = jump, reason = "knife" }
	end
	local charge = self.charge
	if charge and charge.thrower ~= LocalPlayer and Threats.seenBy(charge.thrower, root) then
		local _, theirRoot = Round.body(charge.thrower)
		if theirRoot then
			return {
				direction = self:strafe(root, theirRoot.Position),
				jump = false,
				reason = "charge",
			}
		end
	end
	return nil
end

function Threats.Destroy(self: Threats): ()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
	self:_unwatch()
	self.charge = nil
end

local NavConfig = table.freeze({
	VERSION = 2,
	FOLDER = "navmaps",
	CELL = 3,
	SAME_FLOOR = 3,
	STEP = 2.2,
	JUMP = 6,
	DROP = 18,

	BODY_WIDTH = 2.2,
	BODY_LOW = 1.2,
	BODY_HIGH = 4.9,
	SWEEP = 1,
	SWEEP_LOW = 1.7,
	SWEEP_HIGH = 3.7,
	JUMP_ROOM = 7.5,
	FLOOR_GAP = 1.5,
	FLOOR_DROP = 3,

	NUDGES = table.freeze({
		Vector2.new(0, 0),
		Vector2.new(0.25, 0),
		Vector2.new(-0.25, 0),
		Vector2.new(0, 0.25),
		Vector2.new(0, -0.25),
		Vector2.new(0.4, 0.4),
		Vector2.new(-0.4, 0.4),
		Vector2.new(0.4, -0.4),
		Vector2.new(-0.4, -0.4),
	}),
	PROBE_BUDGET = 0.0008,
	MAX_NODES = 20000,
	OBSERVE_EVERY = 0.2,
	OBSERVE_SPEED = 22,
	OBSERVE_BOX = Vector3.new(1.2, 2.4, 1.2),
	BOUNDS_MARGIN = 30,
	NEAR = 4.5,
	BLOCK_AFTER = 2,
	SEARCH_LIMIT = 6000,
	COST_PROVEN = 1,
	COST_PROBED = 1.15,
	COST_CLIMB = 2.5,
	COST_DROP = 1,
	COST_LADDER = 4,
	DEATH_COST = 2,
	DEATH_CAP = 8,
	SIGHT_CELL = 4,
	SIGHT_KEEP = 24,

	LADDER_MIN = 4,
	LADDER_REACH = 1.3,

	AGENTS = table.freeze({
		table.freeze({ radius = 1.2, jump = true }),
		table.freeze({ radius = 0.8, jump = true }),
	}),
	AGENT_HEIGHT = 5,
	WAYPOINT_SPACING = 3,
	SPAWNS = "Spawns",

	PROBED = 1,
	SEEN = 2,
	COIN = 4,
	SPAWN = 8,
	PATH = 16,
	LADDER_END = 32,

	WALK = 1,
	CLIMB = 2,
	FALL = 4,
	WALKED = 8,
	LADDER = 16,
})

type NavNode = {
	id: number,
	ix: number,
	iz: number,
	x: number,
	y: number,
	z: number,
	flags: number,
	seen: number,
	deaths: number,
	links: { [number]: number },
}

type NavPoint = { at: Vector3, jump: boolean, node: number?, ladder: BasePart? }

type NavCost = (node: NavNode, at: Vector3) -> number

type NavSearch = {
	cost: { [number]: number },
	length: { [number]: number },
	came: { [number]: number },
	order: { number },
}

type NavFields = {
	mapId: string?,
	origin: Vector3,
	nodes: { NavNode },
	rounds: number,
	learn: boolean,
	dirty: boolean,
	probes: number,
	ladders: number,
	trust: (player: Player) -> boolean,
	_columns: { [string]: { number } },
	_frontier: { number },
	_frontierHead: number,
	_blocked: { [number]: number },
	_ladderOf: { [number]: BasePart },
	_lastNode: { [Player]: number },
	_files: Vault,
	_log: Logger,
	_map: Model?,
	_boundsCFrame: CFrame?,
	_boundsSize: Vector3?,
	_observedAt: number,
	_sight: { [string]: { [number]: boolean } },
	_sightKeys: { string },
	_params: RaycastParams,
	_sightParams: RaycastParams,
	_overlap: OverlapParams,
	_ignore: { Instance },
	_ignoreAt: number,
	_connection: RBXScriptConnection?,
}

local Nav = {}
Nav.__index = Nav

type Nav = typeof(setmetatable({} :: NavFields, Nav))

local function newNav(files: Vault, log: Logger): Nav
	local self = setmetatable({} :: NavFields, Nav)
	self.mapId = nil
	self.origin = Vector3.zero
	self.nodes = {}
	self.rounds = 0
	self.learn = true
	self.dirty = false
	self.probes = 0
	self.ladders = 0
	self.trust = function(_player: Player): boolean
		return true
	end
	self._columns = {}
	self._frontier = {}
	self._frontierHead = 1
	self._blocked = {}
	self._ladderOf = {}
	self._lastNode = {}
	self._files = files
	self._log = log
	self._map = nil
	self._boundsCFrame = nil
	self._boundsSize = nil
	self._observedAt = 0
	self._sight = {}
	self._sightKeys = {}
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.RespectCanCollide = true
	self._params = params
	local sight = RaycastParams.new()
	sight.FilterType = Enum.RaycastFilterType.Exclude
	self._sightParams = sight
	local overlap = OverlapParams.new()
	overlap.FilterType = Enum.RaycastFilterType.Exclude
	overlap.RespectCanCollide = true
	self._overlap = overlap
	self._ignore = {}
	self._ignoreAt = -1
	self._connection = nil
	return self
end

function Nav._refreshIgnore(self: Nav): ()
	local now = os.clock()
	if now - self._ignoreAt < 0.5 then
		return
	end
	self._ignoreAt = now
	local ignore: { Instance } = {}
	for _, player in Players:GetPlayers() do
		if player.Character then
			table.insert(ignore, player.Character)
		end
	end
	self._ignore = ignore
	self._params.FilterDescendantsInstances = ignore
	self._sightParams.FilterDescendantsInstances = ignore
	self._overlap.FilterDescendantsInstances = ignore
end

function Nav._columnKey(ix: number, iz: number): string
	return `{ix}:{iz}`
end

function Nav._stepKey(a: number, b: number): number
	return a * 1000000 + b
end

function Nav.worldOf(self: Nav, node: NavNode): Vector3
	return self.origin + Vector3.new(node.x, node.y, node.z)
end

function Nav._queue(self: Nav, node: NavNode): ()
	if bit32.band(node.flags, NavConfig.PROBED) == 0 then
		table.insert(self._frontier, node.id)
	end
end

function Nav._spot(self: Nav, x: number, y: number, z: number, flags: number): NavNode?
	local cell = NavConfig.CELL
	local ix = math.floor(x / cell)
	local iz = math.floor(z / cell)
	local key = Nav._columnKey(ix, iz)
	local column = self._columns[key]
	if column then
		for _, id in column do
			local node = self.nodes[id]
			if math.abs(node.y - y) < NavConfig.SAME_FLOOR then
				if bit32.band(flags, NavConfig.SEEN) ~= 0 then
					local weight = 1 / (node.seen + 2)
					node.x += (x - node.x) * weight
					node.z += (z - node.z) * weight
					node.y += (y - node.y) * weight
				end
				if bit32.bor(node.flags, flags) ~= node.flags then
					node.flags = bit32.bor(node.flags, flags)
					self.dirty = true
				end
				return node
			end
		end
	end
	if #self.nodes >= NavConfig.MAX_NODES then
		return nil
	end
	if column == nil then
		column = {}
		self._columns[key] = column
	end
	local node: NavNode = {
		id = #self.nodes + 1,
		ix = ix,
		iz = iz,
		x = x,
		y = y,
		z = z,
		flags = flags,
		seen = 0,
		deaths = 0,
		links = {},
	}
	table.insert(self.nodes, node)
	table.insert(column, node.id)
	self:_queue(node)
	self.dirty = true
	return node
end

function Nav._stepKind(rise: number): number?
	if rise > NavConfig.JUMP or rise < -NavConfig.DROP then
		return nil
	end
	if rise > NavConfig.STEP then
		return NavConfig.CLIMB
	end
	if rise < -NavConfig.STEP then
		return NavConfig.FALL
	end
	return NavConfig.WALK
end

function Nav._link(self: Nav, a: NavNode, b: NavNode, walked: boolean): ()
	if a.id == b.id then
		return
	end
	local kind = Nav._stepKind(b.y - a.y)
	if kind == nil then
		return
	end
	local value = if walked then bit32.bor(kind, NavConfig.WALKED) else kind
	local old = a.links[b.id]
	if old == nil or (walked and bit32.band(old, NavConfig.WALKED) == 0) then
		a.links[b.id] = value
		self.dirty = true
	end
	if walked then
		self._blocked[Nav._stepKey(a.id, b.id)] = nil
	end
	local back = Nav._stepKind(a.y - b.y)
	if back and b.links[a.id] == nil then
		b.links[a.id] = back
		self.dirty = true
	end
end

function Nav.nodeAt(self: Nav, at: Vector3): NavNode?
	return self:nearestNode(at, NavConfig.NEAR, NavConfig.SAME_FLOOR + 1)
end

function Nav.nearestNode(self: Nav, at: Vector3, radius: number, rise: number?): NavNode?
	local here = at - self.origin
	local cell = NavConfig.CELL
	local ix = math.floor(here.X / cell)
	local iz = math.floor(here.Z / cell)
	local cells = math.ceil(radius / cell)
	local maxRise = rise or radius
	local best: NavNode? = nil
	local bestDistance = math.huge
	for dx = -cells, cells do
		for dz = -cells, cells do
			local column = self._columns[Nav._columnKey(ix + dx, iz + dz)]
			if column == nil then
				continue
			end
			for _, id in column do
				local node = self.nodes[id]
				local up = math.abs(node.y - here.Y)
				if up > maxRise then
					continue
				end
				local flat = Vector2.new(node.x - here.X, node.z - here.Z).Magnitude
				if flat > radius then
					continue
				end
				local distance = flat + up * 0.5
				if distance < bestDistance then
					best = node
					bestDistance = distance
				end
			end
		end
	end
	return best
end

function Nav.feetOf(humanoid: Humanoid, root: BasePart): Vector3
	return root.Position - Vector3.new(0, humanoid.HipHeight + root.Size.Y / 2, 0)
end

function Nav._floorBelow(self: Nav, from: Vector3, depth: number): Vector3?
	self:_refreshIgnore()
	local params = self._params
	local skipped: { Instance }? = nil
	for _ = 1, 4 do
		local result = workspace:Raycast(from, Vector3.new(0, -depth, 0), params)
		if result == nil then
			return nil
		end
		local hit = result.Instance
		if hit:IsA("BasePart") and hit.Transparency >= 1 and hit.Size.Y > 6 then

			local list = skipped or table.clone(self._ignore)
			skipped = list
			table.insert(list, hit)
			local own = RaycastParams.new()
			own.FilterType = Enum.RaycastFilterType.Exclude
			own.RespectCanCollide = true
			own.FilterDescendantsInstances = list
			params = own
			continue
		end
		return result.Position
	end
	return nil
end

function Nav._open(self: Nav, from: Vector3, to: Vector3): boolean
	return workspace:Raycast(from, to - from, self._params) == nil
end

function Nav._fits(self: Nav, floor: Vector3): boolean
	self:_refreshIgnore()
	local low = NavConfig.BODY_LOW
	local high = NavConfig.BODY_HIGH
	local width = NavConfig.BODY_WIDTH
	local center = floor + Vector3.new(0, (low + high) / 2, 0)
	local parts = workspace:GetPartBoundsInBox(
		CFrame.new(center),
		Vector3.new(width, high - low, width),
		self._overlap
	)
	return #parts == 0
end

function Nav._sweep(self: Nav, a: Vector3, b: Vector3, base: number, rise: number): boolean
	local from = Vector3.new(a.X, base + rise, a.Z)
	local to = Vector3.new(b.X, base + rise, b.Z)
	local offset = to - from
	if offset.Magnitude < 1e-3 then
		return true
	end
	local ok, result = try(function(): any
		return workspace:Spherecast(from, NavConfig.SWEEP, offset, self._params)
	end)
	if not ok then

		local side = Vector3.new(-offset.Z, 0, offset.X).Unit * NavConfig.SWEEP
		return self:_open(from, to)
			and self:_open(from + side, to + side)
			and self:_open(from - side, to - side)
	end
	return result == nil
end

function Nav._floorAlong(self: Nav, a: Vector3, b: Vector3): boolean
	local length = Vector2.new(b.X - a.X, b.Z - a.Z).Magnitude
	local steps = math.floor(length / NavConfig.FLOOR_GAP)
	local low = math.min(a.Y, b.Y)
	for step = 1, steps do
		local at = a:Lerp(b, step / (steps + 1))
		local from = Vector3.new(at.X, math.max(a.Y, b.Y) + 1, at.Z)
		local floor = self:_floorBelow(from, (from.Y - low) + NavConfig.FLOOR_DROP)
		if floor == nil then
			return false
		end
	end
	return true
end

function Nav.passable(self: Nav, from: Vector3, to: Vector3): boolean
	self:_refreshIgnore()
	local rise = to.Y - from.Y
	local kind = Nav._stepKind(rise)
	if kind == nil then
		return false
	end
	local base = math.max(from.Y, to.Y)
	if kind == NavConfig.CLIMB then

		if
			not self:_open(
				from + Vector3.new(0, 0.5, 0),
				from + Vector3.new(0, NavConfig.JUMP_ROOM, 0)
			)
		then
			return false
		end
		return self:_sweep(from, to, base, NavConfig.SWEEP_LOW)
			and self:_sweep(from, to, base, NavConfig.SWEEP_HIGH)
	end
	if kind == NavConfig.FALL then

		return self:_sweep(from, to, from.Y, NavConfig.SWEEP_LOW)
			and self:_sweep(from, to, from.Y, NavConfig.SWEEP_HIGH)
	end
	return self:_sweep(from, to, base, NavConfig.SWEEP_LOW)
		and self:_sweep(from, to, base, NavConfig.SWEEP_HIGH)
		and self:_floorAlong(from, to)
end

function Nav._cellFloor(self: Nav, ix: number, iz: number, top: number, depth: number): Vector3?
	local cell = NavConfig.CELL
	for _, nudge in NavConfig.NUDGES do
		local x = (ix + 0.5 + nudge.X) * cell
		local z = (iz + 0.5 + nudge.Y) * cell
		local column = self.origin + Vector3.new(x, top, z)
		local floor = self:_floorBelow(column, depth)
		if floor and self:_fits(floor) then
			return floor
		end
	end
	return nil
end

function Nav.onMap(self: Nav, at: Vector3): boolean
	local frame = self._boundsCFrame
	local size = self._boundsSize
	if frame == nil or size == nil then
		return false
	end
	local here = frame:PointToObjectSpace(at)
	local half = size / 2 + Vector3.one * NavConfig.BOUNDS_MARGIN
	return math.abs(here.X) <= half.X and math.abs(here.Y) <= half.Y and math.abs(here.Z) <= half.Z
end

function Nav._fileName(mapId: string): string
	local safe = string.gsub(mapId, "[^%w_%-]", "_")
	return `{NavConfig.FOLDER}/{safe}.json`
end

function Nav.setMap(self: Nav, map: Model?, mapId: string?): ()
	if map == self._map then
		return
	end
	if self.mapId and self.mapId ~= mapId then
		self:save()
	end
	self._map = map
	self._lastNode = {}
	self._sight = {}
	self._sightKeys = {}
	if map == nil or mapId == nil then
		self._boundsCFrame = nil
		self._boundsSize = nil
		return
	end
	self._ignoreAt = -1
	local okPivot, pivot = try(map.GetPivot, map)
	local boxFrame: CFrame? = nil
	local boxSize: Vector3? = nil
	try(function()
		boxFrame, boxSize = map:GetBoundingBox()
	end)
	self._boundsCFrame = boxFrame
	self._boundsSize = boxSize
	if self.mapId ~= mapId then
		self.mapId = mapId
		self.origin = if okPivot and typeof(pivot) == "CFrame" then pivot.Position else Vector3.zero
		self:_clear()
		self:load()
	end
	self.rounds += 1
	self.dirty = true
	self:_seedSpawns(map)
	self:_readLadders(map)
end

function Nav._clear(self: Nav): ()
	self.nodes = {}
	self.rounds = 0
	self.ladders = 0
	self._columns = {}
	self._frontier = {}
	self._frontierHead = 1
	self._blocked = {}
	self._ladderOf = {}
	self._sight = {}
	self._sightKeys = {}
	self.dirty = false
end

function Nav._seedSpawns(self: Nav, map: Model): ()
	local spawns = map:FindFirstChild(NavConfig.SPAWNS)
	if spawns == nil then
		return
	end
	for _, pad in spawns:GetChildren() do
		if pad:IsA("BasePart") then
			local top = pad.Position + Vector3.new(0, pad.Size.Y / 2, 0)
			local floor = self:_floorBelow(top + Vector3.new(0, 2, 0), 6)
			if floor and self:_fits(floor) then
				local here = floor - self.origin
				self:_spot(here.X, here.Y, here.Z, NavConfig.SPAWN)
			end
		end
	end
end

function Nav._worldBox(part: BasePart): (Vector3, Vector3)
	local frame = part.CFrame
	local size = part.Size
	local right = frame.RightVector * size.X
	local up = frame.UpVector * size.Y
	local look = frame.LookVector * size.Z
	local half = Vector3.new(
		math.abs(right.X) + math.abs(up.X) + math.abs(look.X),
		math.abs(right.Y) + math.abs(up.Y) + math.abs(look.Y),
		math.abs(right.Z) + math.abs(up.Z) + math.abs(look.Z)
	) / 2
	return frame.Position, half
end

function Nav._readLadders(self: Nav, map: Model): ()
	local found = 0
	for _, part in map:GetDescendants() do
		if not part:IsA("TrussPart") then
			continue
		end
		local center, half = Nav._worldBox(part)
		if half.Y * 2 < NavConfig.LADDER_MIN then
			continue
		end
		local bottom = center.Y - half.Y
		local top = center.Y + half.Y
		local sides: { Vector3 } = {
			Vector3.new(half.X + NavConfig.LADDER_REACH, 0, 0),
			Vector3.new(-half.X - NavConfig.LADDER_REACH, 0, 0),
			Vector3.new(0, 0, half.Z + NavConfig.LADDER_REACH),
			Vector3.new(0, 0, -half.Z - NavConfig.LADDER_REACH),
		}
		local feet: { Vector3 } = {}
		local tops: { Vector3 } = {}
		for _, side in sides do
			local around = Vector3.new(center.X, 0, center.Z) + side
			local low = self:_floorBelow(Vector3.new(around.X, bottom + 3, around.Z), 6)
			if low and math.abs(low.Y - bottom) <= 3 and self:_fits(low) then
				table.insert(feet, low)
			end
			local high = self:_floorBelow(Vector3.new(around.X, top + 3, around.Z), 6)
			if high and high.Y >= top - 2.5 and high.Y <= top + 1.5 and self:_fits(high) then
				table.insert(tops, high)
			end
		end
		if #feet == 0 or #tops == 0 then
			continue
		end

		local foot = feet[1]
		local exit = tops[1]
		local farthest = -math.huge
		for _, candidate in tops do
			local away = Vector2.new(candidate.X - foot.X, candidate.Z - foot.Z).Magnitude
			if away > farthest then
				exit = candidate
				farthest = away
			end
		end
		local footHere = foot - self.origin
		local exitHere = exit - self.origin
		local a = self:_spot(footHere.X, footHere.Y, footHere.Z, NavConfig.LADDER_END)
		local b = self:_spot(exitHere.X, exitHere.Y, exitHere.Z, NavConfig.LADDER_END)
		if a and b and a.id ~= b.id then
			a.links[b.id] = NavConfig.LADDER
			b.links[a.id] = NavConfig.LADDER
			self._ladderOf[Nav._stepKey(a.id, b.id)] = part
			self._ladderOf[Nav._stepKey(b.id, a.id)] = part
			found += 1
		end
	end
	self.ladders = found
end

function Nav.start(self: Nav): ()
	if self._connection then
		return
	end
	self._connection = RunService.Heartbeat:Connect(function()
		if not self.learn or self._map == nil then
			return
		end
		local now = os.clock()
		if now - self._observedAt >= NavConfig.OBSERVE_EVERY then
			self._observedAt = now
			self:_observe()
		end
		self:_expand(NavConfig.PROBE_BUDGET)
	end)
end

function Nav._observe(self: Nav): ()
	self:_refreshIgnore()
	for _, player in Players:GetPlayers() do
		local character = player.Character
		local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
		local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
		if humanoid == nil or root == nil or not root:IsA("BasePart") or humanoid.Health <= 0 then
			self._lastNode[player] = nil
			continue
		end
		if not self.trust(player) then
			self._lastNode[player] = nil
			continue
		end
		local velocity = root.AssemblyLinearVelocity
		if Vector3.new(velocity.X, 0, velocity.Z).Magnitude > NavConfig.OBSERVE_SPEED then
			self._lastNode[player] = nil
			continue
		end
		local hip = humanoid.HipHeight + root.Size.Y / 2
		local floor = self:_floorBelow(root.Position, hip + 1)
		if floor == nil then
			continue
		end
		if not self:onMap(floor) then
			self._lastNode[player] = nil
			continue
		end

		local inside = workspace:GetPartBoundsInBox(
			CFrame.new(root.Position),
			NavConfig.OBSERVE_BOX,
			self._overlap
		)
		if #inside > 0 then
			self._lastNode[player] = nil
			continue
		end
		local here = floor - self.origin
		local node = self:_spot(here.X, here.Y, here.Z, NavConfig.SEEN)
		if node == nil then
			continue
		end
		node.seen += 1
		local lastId = self._lastNode[player]
		if lastId and lastId ~= node.id then
			local last = self.nodes[lastId]
			if
				last
				and math.abs(last.ix - node.ix) <= 1
				and math.abs(last.iz - node.iz) <= 1
				and self:passable(self:worldOf(last), self:worldOf(node))
			then
				self:_link(last, node, true)
			end
		end
		self._lastNode[player] = node.id
	end
end

function Nav._expand(self: Nav, budget: number): ()
	self:_refreshIgnore()
	local started = os.clock()
	while os.clock() - started < budget and self._frontierHead <= #self._frontier do
		local id = self._frontier[self._frontierHead]
		self._frontierHead += 1
		local node = self.nodes[id]
		if node == nil or bit32.band(node.flags, NavConfig.PROBED) ~= 0 then
			continue
		end
		node.flags = bit32.bor(node.flags, NavConfig.PROBED)
		self:_probe(node)
		self.probes += 1
	end
	if self._frontierHead > 512 and self._frontierHead > #self._frontier / 2 then

		local rest = table.move(self._frontier, self._frontierHead, #self._frontier, 1, {})
		self._frontier = rest
		self._frontierHead = 1
	end
end

function Nav._probe(self: Nav, node: NavNode): ()
	local from = self:worldOf(node)
	for dx = -1, 1 do
		for dz = -1, 1 do
			if dx == 0 and dz == 0 then
				continue
			end
			local ix = node.ix + dx
			local iz = node.iz + dz

			local floors: { Vector3 } = {}
			local low = self:_cellFloor(
				ix,
				iz,
				node.y + NavConfig.STEP + 0.6,
				NavConfig.STEP + 0.6 + NavConfig.DROP
			)
			if low then
				table.insert(floors, low)
			end
			if low == nil or low.Y < from.Y + NavConfig.STEP then
				local high = self:_cellFloor(
					ix,
					iz,
					node.y + NavConfig.JUMP + 0.6,
					NavConfig.JUMP + 0.6 - NavConfig.STEP
				)
				if high and high.Y > from.Y + NavConfig.STEP then
					table.insert(floors, high)
				end
			end
			for _, floor in floors do
				if not self:onMap(floor) then
					continue
				end
				if self:passable(from, floor) then
					local here = floor - self.origin
					local next = self:_spot(here.X, here.Y, here.Z, 0)
					if next then
						self:_link(node, next, false)
					end
				end
			end
		end
	end
end

function Nav.noteCoin(self: Nav, at: Vector3): ()
	if not self.learn or not self:onMap(at) then
		return
	end
	local floor = self:_floorBelow(at + Vector3.new(0, 1, 0), 8)
	if floor and self:_fits(floor) then
		local here = floor - self.origin
		self:_spot(here.X, here.Y, here.Z, NavConfig.COIN)
	end
end

function Nav.noteSelf(self: Nav, feet: Vector3): ()
	if not self.learn or not self:onMap(feet) then
		return
	end
	local floor = self:_floorBelow(feet + Vector3.new(0, 1.5, 0), 3)
	if floor then
		local here = floor - self.origin
		self:_spot(here.X, here.Y, here.Z, NavConfig.SEEN)
	end
end

function Nav.noteDeath(self: Nav, at: Vector3): ()
	if not self.learn then
		return
	end
	local node = self:nodeAt(at)
	if node then
		node.deaths += 1
		self.dirty = true
	end
end

function Nav.walked(self: Nav, a: number, b: number, ok: boolean): ()
	local from = self.nodes[a]
	local to = self.nodes[b]
	if from == nil or to == nil then
		return
	end
	local key = Nav._stepKey(a, b)
	if ok then
		local truss: BasePart? = self._ladderOf[key]
		if truss == nil then
			self:_link(from, to, true)
		end
		self._blocked[key] = nil
		return
	end
	self._blocked[key] = (self._blocked[key] or 0) + 1
	self.dirty = true
end

function Nav._stepCost(self: Nav, a: NavNode, b: NavNode, kind: number): (number?, number)
	local length = Vector3.new(b.x - a.x, b.y - a.y, b.z - a.z).Magnitude
	if (self._blocked[Nav._stepKey(a.id, b.id)] or 0) >= NavConfig.BLOCK_AFTER then
		return nil, length
	end
	if bit32.band(kind, NavConfig.LADDER) ~= 0 then
		return length + NavConfig.COST_LADDER, length
	end
	local walked = bit32.band(kind, NavConfig.WALKED) ~= 0
	local cost = length * (if walked then NavConfig.COST_PROVEN else NavConfig.COST_PROBED)
	if bit32.band(kind, NavConfig.CLIMB) ~= 0 then
		cost += NavConfig.COST_CLIMB
	elseif bit32.band(kind, NavConfig.FALL) ~= 0 then
		cost += NavConfig.COST_DROP
	end
	cost += math.min(b.deaths, NavConfig.DEATH_CAP) * NavConfig.DEATH_COST
	return cost, length
end

function Nav.search(
	self: Nav,
	start: NavNode,
	extra: NavCost?,
	limit: number?,
	stopAt: ((node: NavNode, cost: number) -> boolean)?,
	goal: NavNode?,
	yieldEvery: number?
): NavSearch
	local cost: { [number]: number } = { [start.id] = 0 }
	local length: { [number]: number } = { [start.id] = 0 }
	local came: { [number]: number } = {}
	local order: { number } = {}
	local settled: { [number]: boolean } = {}

	local heap: { { number } } = { { 0, start.id } }
	local function push(priority: number, id: number): ()
		table.insert(heap, { priority, id })
		local index = #heap
		while index > 1 do
			local parent = index // 2
			if heap[parent][1] <= heap[index][1] then
				break
			end
			heap[parent], heap[index] = heap[index], heap[parent]
			index = parent
		end
	end
	local function pop(): { number }?
		local count = #heap
		if count == 0 then
			return nil
		end
		local top = heap[1]
		heap[1] = heap[count]
		heap[count] = nil
		count -= 1
		local index = 1
		while true do
			local left = index * 2
			local right = left + 1
			local smallest = index
			if left <= count and heap[left][1] < heap[smallest][1] then
				smallest = left
			end
			if right <= count and heap[right][1] < heap[smallest][1] then
				smallest = right
			end
			if smallest == index then
				break
			end
			heap[smallest], heap[index] = heap[index], heap[smallest]
			index = smallest
		end
		return top
	end
	local goalAt = if goal then Vector3.new(goal.x, goal.y, goal.z) else nil
	local max = limit or NavConfig.SEARCH_LIMIT
	while #order < max do
		local entry = pop()
		if entry == nil then
			break
		end
		local id = entry[2]
		if settled[id] then
			continue
		end
		settled[id] = true
		table.insert(order, id)
		if yieldEvery and #order % yieldEvery == 0 then
			RunService.Heartbeat:Wait()
		end
		local node = self.nodes[id]
		local here = cost[id]
		if goal and id == goal.id then
			break
		end
		if stopAt and stopAt(node, here) then
			break
		end
		for nextId, kind in node.links do
			if settled[nextId] then
				continue
			end
			local nextNode = self.nodes[nextId]
			if nextNode == nil then
				continue
			end
			local step, stepLength = self:_stepCost(node, nextNode, kind)
			if step == nil then
				continue
			end
			local total = here + step
			if extra then
				local danger = extra(nextNode, self:worldOf(nextNode))
				if danger == math.huge then
					continue
				end
				total += danger
			end
			local old = cost[nextId]
			if old == nil or total < old then
				cost[nextId] = total
				length[nextId] = length[id] + stepLength
				came[nextId] = id
				local priority = total
				if goalAt then
					priority += (Vector3.new(nextNode.x, nextNode.y, nextNode.z) - goalAt).Magnitude
				end
				push(priority, nextId)
			end
		end
	end
	return { cost = cost, length = length, came = came, order = order }
end

function Nav.routeTo(self: Nav, search: NavSearch, node: NavNode): { NavPoint }?
	if search.cost[node.id] == nil then
		return nil
	end
	local ids: { number } = {}
	local id: number? = node.id
	while id do
		table.insert(ids, 1, id)
		id = search.came[id]
	end
	local points: { NavPoint } = {}
	for index, stepId in ids do
		local step = self.nodes[stepId]
		local previousId = if index > 1 then ids[index - 1] else nil
		local previous = if previousId then self.nodes[previousId] else nil
		local kind = if previous then previous.links[stepId] else nil
		local jump = kind ~= nil and bit32.band(kind, NavConfig.CLIMB) ~= 0
		local ladder: BasePart? = nil
		if previous and previousId and kind ~= nil and bit32.band(kind, NavConfig.LADDER) ~= 0 then
			local truss = self._ladderOf[Nav._stepKey(previousId, stepId)]

			if truss and step.y > previous.y then
				ladder = truss
			end
		end
		table.insert(
			points,
			{ at = self:worldOf(step), jump = jump, node = stepId, ladder = ladder }
		)
	end
	return points
end

function Nav.path(
	self: Nav,
	from: Vector3,
	to: Vector3,
	extra: NavCost?,
	yieldEvery: number?
): { NavPoint }?
	local start = self:nodeAt(from)
	local goal = self:nodeAt(to)
	if start == nil or goal == nil then
		return nil
	end
	local search = self:search(start, extra, nil, nil, goal, yieldEvery)
	return self:routeTo(search, goal)
end

function Nav.pathfind(self: Nav, from: Vector3, to: Vector3): { NavPoint }?
	local pathfinding = game:GetService("PathfindingService")
	for _, agent in NavConfig.AGENTS do
		local path = pathfinding:CreatePath({
			AgentRadius = agent.radius,
			AgentHeight = NavConfig.AGENT_HEIGHT,
			AgentCanJump = agent.jump,
			AgentCanClimb = true,
			WaypointSpacing = NavConfig.WAYPOINT_SPACING,
		})
		local ok = try(path.ComputeAsync, path, from, to)
		if not ok or path.Status ~= Enum.PathStatus.Success then
			continue
		end
		self:_refreshIgnore()
		local points: { NavPoint } = {}
		local previous: NavNode? = nil
		local previousAt: Vector3? = nil
		for _, waypoint in path:GetWaypoints() do
			local at = waypoint.Position
			local node: NavNode? = nil
			if self.learn and self:onMap(at) and self:_fits(at) then
				local here = at - self.origin
				node = self:_spot(here.X, here.Y, here.Z, NavConfig.PATH)
				if
					previous
					and node
					and previousAt
					and math.abs(previous.ix - node.ix) <= 1
					and math.abs(previous.iz - node.iz) <= 1
					and self:passable(previousAt, at)
				then
					self:_link(previous, node, false)
				end
			end

			local ladder: BasePart? = nil
			local last = points[#points]
			if last and at.Y - last.at.Y > NavConfig.STEP then
				local hit =
					workspace:Raycast(last.at + Vector3.new(0, 2, 0), at - last.at, self._params)
				if hit and hit.Instance:IsA("TrussPart") then
					ladder = hit.Instance
				end
			end
			previous = node
			previousAt = at
			table.insert(points, {
				at = at,
				jump = waypoint.Action == Enum.PathWaypointAction.Jump,
				node = if node then node.id else nil,
				ladder = ladder,
			})
		end
		return points
	end
	return nil
end

function Nav.seenFrom(self: Nav, eye: Vector3, node: NavNode, mayCast: boolean?): boolean?
	local cell = NavConfig.SIGHT_CELL
	local key = `{math.floor(eye.X / cell)}:{math.floor(eye.Y / cell)}:{math.floor(eye.Z / cell)}`
	local cache = self._sight[key]
	if cache == nil then
		cache = {}
		self._sight[key] = cache
		table.insert(self._sightKeys, key)
		if #self._sightKeys > NavConfig.SIGHT_KEEP then
			local oldest = table.remove(self._sightKeys, 1)
			if oldest then
				self._sight[oldest] = nil
			end
		end
	end
	local known = cache[node.id]
	if known ~= nil then
		return known
	end
	if mayCast == false then
		return nil
	end
	local target = self:worldOf(node) + Vector3.new(0, 2.5, 0)
	self:_refreshIgnore()
	local seen = workspace:Raycast(eye, target - eye, self._sightParams) == nil
	cache[node.id] = seen
	return seen
end

function Nav.save(self: Nav): ()
	local mapId = self.mapId
	if mapId == nil or not self.dirty or #self.nodes == 0 then
		return
	end
	local nodeParts: { string } = table.create(#self.nodes)
	local linkParts: { string } = {}
	for _, node in self.nodes do
		table.insert(
			nodeParts,
			string.format(
				"%d,%d,%d,%d,%d,%d,%d,%d",
				node.ix,
				node.iz,
				math.round(node.x * 10),
				math.round(node.y * 10),
				math.round(node.z * 10),
				node.flags,
				math.min(node.seen, 99999),
				node.deaths
			)
		)
		for nextId, kind in node.links do
			if bit32.band(kind, NavConfig.LADDER) == 0 then
				table.insert(linkParts, `{node.id},{nextId},{kind}`)
			end
		end
	end
	local blockedParts: { string } = {}
	for key, count in self._blocked do
		table.insert(blockedParts, `{key // 1000000},{key % 1000000},{count}`)
	end
	local ok, err = self._files:writeJson(Nav._fileName(mapId), {
		v = NavConfig.VERSION,
		map = mapId,
		cell = NavConfig.CELL,
		rounds = self.rounds,
		nodes = table.concat(nodeParts, ";"),
		links = table.concat(linkParts, ";"),
		blocked = table.concat(blockedParts, ";"),
	})
	if ok then
		self.dirty = false
		self._log.info(
			`map {mapId} saved: {plural(#self.nodes, "spot")}, {plural(#linkParts, "step")}`
		)
	else
		self._log.warn(`could not save map {mapId}: {err}`)
	end
end

function Nav.load(self: Nav): ()
	local mapId = self.mapId
	if mapId == nil then
		return
	end
	local decoded = self._files:readJson(Nav._fileName(mapId))
	if
		type(decoded) ~= "table"
		or decoded.v ~= NavConfig.VERSION
		or decoded.cell ~= NavConfig.CELL
	then
		return
	end
	local nodesText = decoded.nodes
	local linksText = decoded.links
	if type(nodesText) ~= "string" or type(linksText) ~= "string" then
		return
	end
	for _, entry in string.split(nodesText, ";") do
		local fields = string.split(entry, ",")
		if #fields < 8 then
			continue
		end
		local values: { number } = {}
		for index = 1, 8 do
			local value = tonumber(fields[index])
			if value == nil or value ~= value then
				values = {}
				break
			end
			values[index] = value
		end
		if #values < 8 or #self.nodes >= NavConfig.MAX_NODES then
			continue
		end
		local ix, iz = values[1], values[2]
		local node: NavNode = {
			id = #self.nodes + 1,
			ix = ix,
			iz = iz,
			x = values[3] / 10,
			y = values[4] / 10,
			z = values[5] / 10,
			flags = values[6],
			seen = values[7],
			deaths = values[8],
			links = {},
		}
		table.insert(self.nodes, node)
		local key = Nav._columnKey(ix, iz)
		local column = self._columns[key]
		if column == nil then
			column = {}
			self._columns[key] = column
		end
		table.insert(column, node.id)
		self:_queue(node)
	end
	local count = #self.nodes
	for _, entry in string.split(linksText, ";") do
		local fields = string.split(entry, ",")
		local a, b, kind = tonumber(fields[1]), tonumber(fields[2]), tonumber(fields[3])
		if a and b and kind and a >= 1 and a <= count and b >= 1 and b <= count then
			self.nodes[a].links[b] = kind
		end
	end
	local blockedText = decoded.blocked
	if type(blockedText) == "string" then
		for _, entry in string.split(blockedText, ";") do
			local fields = string.split(entry, ",")
			local a, b, failures = tonumber(fields[1]), tonumber(fields[2]), tonumber(fields[3])
			if a and b and failures then
				self._blocked[Nav._stepKey(a, b)] = failures
			end
		end
	end
	local rounds = decoded.rounds
	self.rounds = if type(rounds) == "number" then rounds else 0
	self.dirty = false
	self._log.info(
		`map {mapId} loaded: {plural(count, "spot")} from {plural(self.rounds, "round")}`
	)
end

function Nav.Destroy(self: Nav): ()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
	self:save()
end

local WalkerConfig = table.freeze({
	ARRIVE = 1.8,
	ARRIVE_LAST = 1.2,
	LEVEL = 3.5,
	LOOK_AHEAD = 4,
	CHECK_EVERY = 0.12,
	SWEEP = 0.9,
	SWEEP_LOW = 1.7,
	SWEEP_HIGH = 3.6,
	FLOOR_GAP = 2,
	FLOOR_DROP = 3.5,
	LEVEL_CUT = 1.5,
	JUMP_RISE = 2.3,
	JUMP_NEAR = 3.5,
	JUMP_GAP = 0.45,
	PROGRESS = 0.35,
	STUCK_JUMP = 0.5,
	STUCK_SIDESTEP = 1,
	SIDESTEP_TIME = 0.4,
	SIDESTEP_REACH = 4,
	NO_CUT_AFTER = 1.2,
	STUCK_FAIL = 2,
	CLIMB_DONE = 1.2,
	CLIMB_PUSH = 2.5,
	DODGE_REACH = 8,
	LEAN_REACH = 3,
})

type WalkerPoint = { at: Vector3, jump: boolean, node: number?, ladder: BasePart? }

type WalkerFields = {
	walking: boolean,
	points: { WalkerPoint },
	index: number,
	jumps: number,
	unsticks: number,
	climbing: boolean,
	_after: { number },
	_onReach: ((index: number) -> ())?,
	_onStuck: ((index: number, cutting: boolean) -> ())?,
	_target: number,
	_checkedAt: number,
	_best: number,
	_progressAt: number,
	_jumpedAt: number,
	_sideUntil: number,
	_sideDirection: Vector3,
	_sideSign: number,
	_noCutUntil: number,
	_dodgeDirection: Vector3?,
	_dodgeUntil: number,
	_dodgeJump: boolean,
	_lean: Vector3?,
	_halted: boolean,
	_params: RaycastParams,
	_connection: RBXScriptConnection?,
}

local Walker = {}
Walker.__index = Walker

type Walker = typeof(setmetatable({} :: WalkerFields, Walker))

local function newWalker(): Walker
	local self = setmetatable({} :: WalkerFields, Walker)
	self.walking = false
	self.points = {}
	self.index = 1
	self.jumps = 0
	self.unsticks = 0
	self.climbing = false
	self._after = {}
	self._onReach = nil
	self._onStuck = nil
	self._target = 1
	self._checkedAt = 0
	self._best = math.huge
	self._progressAt = 0
	self._jumpedAt = 0
	self._sideUntil = 0
	self._sideDirection = Vector3.new(1, 0, 0)
	self._sideSign = 1
	self._noCutUntil = 0
	self._dodgeDirection = nil
	self._dodgeUntil = 0
	self._dodgeJump = false
	self._lean = nil
	self._halted = true
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.RespectCanCollide = true
	self._params = params
	self._connection = nil
	return self
end

function Walker.start(self: Walker): ()
	if self._connection then
		return
	end
	self._connection = RunService.Heartbeat:Connect(function()
		self:_step()
	end)
end

function Walker.body(): (Humanoid?, BasePart?)
	local character = LocalPlayer.Character
	if character == nil then
		return nil, nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or humanoid.Health <= 0 or root == nil or not root:IsA("BasePart") then
		return nil, nil
	end
	return humanoid, root
end

function Walker.follow(
	self: Walker,
	points: { WalkerPoint },
	onReach: ((index: number) -> ())?,
	onStuck: ((index: number, cutting: boolean) -> ())?
): ()
	self.points = points
	self.index = 1
	self._target = 1
	self._onReach = onReach
	self._onStuck = onStuck
	self._best = math.huge
	self._progressAt = os.clock()
	self._checkedAt = 0
	self.walking = #points > 0
	self._halted = false

	local after: { number } = table.create(#points, 0)
	for index = #points - 1, 1, -1 do
		after[index] = after[index + 1] + (points[index + 1].at - points[index].at).Magnitude
	end
	self._after = after

	local humanoid, root = Walker.body()
	if humanoid and root and #points > 1 then
		local first = points[1].at
		local flat = Vector2.new(first.X - root.Position.X, first.Z - root.Position.Z).Magnitude
		if flat < WalkerConfig.ARRIVE * 1.5 then
			self.index = 2
			self._target = 2
		end
	end
end

function Walker.goal(self: Walker): Vector3?
	local points = self.points
	if not self.walking or #points == 0 then
		return nil
	end
	return points[#points].at
end

function Walker.clear(self: Walker): ()
	self.walking = false
	self.climbing = false
	self.points = {}
	self._onReach = nil
	self._onStuck = nil
end

function Walker.halt(self: Walker): ()
	self:clear()
	self._lean = nil
	local humanoid, root = Walker.body()
	if humanoid and root and not self._halted then
		humanoid:MoveTo(root.Position)
	end
	self._halted = true
end

function Walker.dodge(self: Walker, direction: Vector3, jump: boolean, seconds: number): ()
	self._dodgeDirection = direction
	self._dodgeUntil = os.clock() + seconds
	self._dodgeJump = jump
	self._halted = false
end

function Walker.lean(self: Walker, direction: Vector3?): ()
	self._lean = direction
end

function Walker.dodging(self: Walker): boolean
	return self._dodgeDirection ~= nil and os.clock() < self._dodgeUntil
end

function Walker._jump(self: Walker, humanoid: Humanoid, force: boolean?): ()
	local now = os.clock()
	if not force and now - self._jumpedAt < WalkerConfig.JUMP_GAP then
		return
	end
	local state = humanoid:GetState()
	if state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.Climbing then
		return
	end
	self._jumpedAt = now
	self.jumps += 1
	humanoid.Jump = true
end

function Walker._sweep(self: Walker, a: Vector3, b: Vector3, base: number, rise: number): boolean
	local from = Vector3.new(a.X, base + rise, a.Z)
	local offset = Vector3.new(b.X, base + rise, b.Z) - from
	if offset.Magnitude < 1e-3 then
		return true
	end
	local ok, result = try(function(): any
		return workspace:Spherecast(from, WalkerConfig.SWEEP, offset, self._params)
	end)
	if not ok then
		return workspace:Raycast(from, offset, self._params) == nil
	end
	return result == nil
end

function Walker._straight(self: Walker, from: Vector3, to: Vector3): boolean
	if math.abs(to.Y - from.Y) > WalkerConfig.LEVEL_CUT then
		return false
	end
	local ignore: { Instance } = {}
	for _, player in Players:GetPlayers() do
		if player.Character then
			table.insert(ignore, player.Character)
		end
	end
	self._params.FilterDescendantsInstances = ignore
	local base = math.max(from.Y, to.Y)
	if
		not self:_sweep(from, to, base, WalkerConfig.SWEEP_LOW)
		or not self:_sweep(from, to, base, WalkerConfig.SWEEP_HIGH)
	then
		return false
	end
	local length = Vector2.new(to.X - from.X, to.Z - from.Z).Magnitude
	local steps = math.floor(length / WalkerConfig.FLOOR_GAP)
	for step = 1, steps do
		local at = Vector3.new(from.X, base, from.Z)
			:Lerp(Vector3.new(to.X, base, to.Z), step / (steps + 1)) + Vector3.new(0, 1, 0)
		if
			workspace:Raycast(at, Vector3.new(0, -(1 + WalkerConfig.FLOOR_DROP), 0), self._params)
			== nil
		then
			return false
		end
	end
	return true
end

function Walker._sideWithRoom(self: Walker, root: BasePart, along: Vector3): Vector3
	local flat = Vector3.new(along.X, 0, along.Z)
	if flat.Magnitude < 1e-3 then
		flat = Vector3.new(0, 0, 1)
	end
	local across = Vector3.new(-flat.Z, 0, flat.X).Unit
	local function room(direction: Vector3): number
		local result =
			workspace:Raycast(root.Position, direction * WalkerConfig.SIDESTEP_REACH, self._params)
		return if result
			then (result.Position - root.Position).Magnitude
			else WalkerConfig.SIDESTEP_REACH
	end

	local first = across * self._sideSign
	self._sideSign = -self._sideSign
	if room(first) >= 1.5 then
		return first
	end
	return -first
end

function Walker._step(self: Walker): ()
	local humanoid, root = Walker.body()
	if humanoid == nil or root == nil then
		return
	end
	local now = os.clock()
	local feet = root.Position - Vector3.new(0, humanoid.HipHeight + root.Size.Y / 2, 0)

	local dodgeDirection = self._dodgeDirection
	if dodgeDirection then
		if now < self._dodgeUntil then
			if self._dodgeJump then
				self._dodgeJump = false
				self:_jump(humanoid, true)
			end
			humanoid:MoveTo(root.Position + dodgeDirection * WalkerConfig.DODGE_REACH)
			self._progressAt = now
			return
		end
		self._dodgeDirection = nil
	end

	if not self.walking then
		self.climbing = false
		return
	end
	local points = self.points
	local count = #points
	if self.index > count then
		self.walking = false
		return
	end

	for index = self.index, math.min(count, self._target) do
		local point = points[index]
		local at = point.at
		local flat = Vector2.new(at.X - feet.X, at.Z - feet.Z).Magnitude
		local radius = if index == count then WalkerConfig.ARRIVE_LAST else WalkerConfig.ARRIVE
		local level = math.abs(at.Y - feet.Y) <= WalkerConfig.LEVEL
		if point.ladder and feet.Y < at.Y - WalkerConfig.CLIMB_DONE then
			level = false
		end
		if flat <= radius and level then
			for reached = self.index, index do
				local onReach = self._onReach
				if onReach then
					onReach(reached)
				end
			end
			self.index = index + 1
		end
	end
	if self.index > count then
		self.walking = false
		self.climbing = false
		humanoid:MoveTo(root.Position)
		return
	end
	if self._target < self.index then
		self._target = self.index
	end

	if now - self._checkedAt >= WalkerConfig.CHECK_EVERY then
		self._checkedAt = now
		local target = self.index
		if now >= self._noCutUntil and not points[self.index].ladder then
			local limit = self.index
			for ahead = self.index + 1, math.min(count, self.index + WalkerConfig.LOOK_AHEAD) do
				local point = points[ahead]
				if
					point.jump
					or point.ladder
					or math.abs(point.at.Y - points[ahead - 1].at.Y) > WalkerConfig.LEVEL_CUT
				then
					break
				end
				limit = ahead
			end
			for ahead = limit, self.index + 1, -1 do
				if self:_straight(feet, points[ahead].at) then
					target = ahead
					break
				end
			end
		end
		self._target = target
	end
	local point = points[self._target]

	local ladder = point.ladder
	local climbing = ladder ~= nil and feet.Y < point.at.Y - WalkerConfig.CLIMB_DONE
	self.climbing = climbing
	local goal: Vector3
	if climbing and ladder then
		local truss = Vector3.new(ladder.Position.X, feet.Y, ladder.Position.Z)
		local toward = Vector3.new(truss.X - feet.X, 0, truss.Z - feet.Z)
		if toward.Magnitude < 0.2 then
			toward = Vector3.new(point.at.X - feet.X, 0, point.at.Z - feet.Z)
		end
		if toward.Magnitude < 1e-3 then
			toward = Vector3.new(0, 0, 1)
		end
		goal = truss
			+ toward.Unit * WalkerConfig.CLIMB_PUSH
			+ Vector3.new(0, point.at.Y - feet.Y, 0)
	else
		goal = point.at
		local lean = self._lean
		if lean then
			goal += lean * WalkerConfig.LEAN_REACH
		end
	end
	if now < self._sideUntil then
		goal = root.Position + self._sideDirection * WalkerConfig.SIDESTEP_REACH
	end
	humanoid:MoveTo(goal)
	self._halted = false

	local next = points[self.index]
	local flatNext = Vector2.new(next.at.X - feet.X, next.at.Z - feet.Z).Magnitude
	if
		not climbing
		and not next.ladder
		and flatNext <= WalkerConfig.JUMP_NEAR
		and (next.jump or next.at.Y - feet.Y > WalkerConfig.JUMP_RISE)
	then
		self:_jump(humanoid)
	end

	local left = (point.at - feet).Magnitude + (self._after[self._target] or 0)
	if left < self._best - WalkerConfig.PROGRESS then
		self._best = left
		self._progressAt = now
	end
	local still = now - self._progressAt
	if still >= WalkerConfig.STUCK_FAIL then
		local onStuck = self._onStuck
		local index = self.index
		local cutting = self._target > self.index
		self:clear()
		if onStuck then
			onStuck(index, cutting)
		end
	elseif still >= WalkerConfig.STUCK_SIDESTEP and now >= self._sideUntil and not climbing then

		self._sideDirection = self:_sideWithRoom(root, goal - root.Position)
		self._sideUntil = now + WalkerConfig.SIDESTEP_TIME
		self._noCutUntil = now + WalkerConfig.NO_CUT_AFTER
		self._target = self.index
		self.unsticks += 1
		self:_jump(humanoid, true)
	elseif still >= WalkerConfig.STUCK_JUMP and not climbing then
		self:_jump(humanoid)
	end
end

function Walker.Destroy(self: Walker): ()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
	self:halt()
end

local CornyHostConfig = table.freeze({
	VERSION = 1,
	GENV_KEY = "CornyHost",
	LIBRARY = "Veyra",
	WINDOW_ID = "Corny",
	TITLE = "Corny",
	OPEN_KEY = "RightShift",
})

type CornyHostOptions = {
	title: string?,
	subtitle: string?,
	folder: string?,
	key: string?,
}

type CornyHostEntry = { page: VeyraPage, tab: VeyraTab?, section: VeyraSection?, release: (() -> ())? }

type CornyHostState = {
	window: VeyraWindow,
	library: string,

	version: number,
	build: number,
	veyraVersion: number,
	veyraBuild: number,
	pages: { [string]: CornyHostEntry },
	queue: { () -> () },
	destroyed: boolean,
}

type CornyHostFields = {
	state: CornyHostState,
	window: VeyraWindow,
	folder: string?,
	sections: boolean,
	tab: VeyraTab?,
	shared: VeyraPage?,
}

local CornyHost = {}
CornyHost.__index = CornyHost

CornyHost.apiSession = nil :: (() -> (string, string))?

type CornyHost = typeof(setmetatable({} :: CornyHostFields, CornyHost))

function CornyHost._view(state: CornyHostState, folder: string?): CornyHost
	local self = setmetatable({} :: CornyHostFields, CornyHost)
	self.state = state
	self.window = state.window
	self.folder = folder
	self.sections = false
	self.tab = nil
	self.shared = nil
	return self
end

function CornyHost.get(options: CornyHostOptions?): CornyHost
	local genv = getgenv()
	local running: any = genv[CornyHostConfig.GENV_KEY]
	if type(running) == "table" and type(running.state) == "table" then
		local state: any = running.state
		if
			running.version == CornyHostConfig.VERSION
			and state.library == CornyHostConfig.LIBRARY
			and type(state.veyraVersion) == "number"
			and type(state.veyraBuild) == "number"
			and state.destroyed == false
		then
			local newer = Veyra.VERSION > state.veyraVersion
				or (Veyra.VERSION == state.veyraVersion and Veyra.BUILD > state.veyraBuild)
			if not newer then
				return CornyHost._view(state, nil)
			end
		end

		pcall(function(): ()
			if type(state.window) == "table" then
				state.window:Destroy()
			end
		end)
	end
	local given: CornyHostOptions = options or {}
	local window = Veyra.new({
		id = CornyHostConfig.WINDOW_ID,
		title = given.title or CornyHostConfig.TITLE,
		subtitle = given.subtitle,
		folder = given.folder,
		key = given.key or CornyHostConfig.OPEN_KEY,
		open = false,
	})
	local state: CornyHostState = {
		window = window,
		library = CornyHostConfig.LIBRARY,
		version = 0,
		build = 0,
		veyraVersion = Veyra.VERSION,
		veyraBuild = Veyra.BUILD,
		pages = {},
		queue = {},
		destroyed = false,
	}
	local entry = { version = CornyHostConfig.VERSION, state = state }
	genv[CornyHostConfig.GENV_KEY] = entry

	window:track(game:GetService("RunService").RenderStepped:Connect(function(): ()
		local queue = state.queue
		if #queue == 0 then
			return
		end
		state.queue = {}
		for _, fn in queue do
			local ok, err = pcall(fn :: any)
			if not ok then
				warn(`[CornyHost] a deferred call failed: {err}`)
			end
		end
	end))
	window:onDestroy(function(): ()
		state.destroyed = true
		table.clear(state.queue)
		if rawequal(genv[CornyHostConfig.GENV_KEY], entry) then
			genv[CornyHostConfig.GENV_KEY] = nil
		end
	end)
	return CornyHost._view(state, nil)
end

function CornyHost.within(self: CornyHost, folder: string, sections: boolean?): CornyHost
	local view = CornyHost._view(self.state, folder)
	view.sections = sections == true
	return view
end

function CornyHost._remove(state: CornyHostState, name: string): ()
	local old = state.pages[name]
	if old == nil then
		return
	end
	state.pages[name] = nil
	local release = old.release
	if release ~= nil then
		pcall(release :: any)
	end
	local oldTab = old.tab
	local oldSection = old.section
	if oldTab ~= nil then
		oldTab:Destroy()
	elseif oldSection ~= nil then
		oldSection:Destroy()
	else
		old.page:Destroy()
	end
end

function CornyHost._folderTab(self: CornyHost, folder: string): VeyraTab
	local window = self.state.window
	local tab = self.tab
	if tab == nil or not rawequal(window:getTab(folder), tab) then
		tab = window:tab(folder)
		self.tab = tab
		self.shared = nil
	end
	assert(tab ~= nil)
	return tab
end

function CornyHost.part(self: CornyHost, name: string, release: () -> ()): (VeyraPage, VeyraSection)
	local state = self.state
	CornyHost._remove(state, name)
	local page: VeyraPage
	local own: VeyraTab? = nil
	local folder = self.folder
	if folder ~= nil and self.sections then
		local tab = self:_folderTab(folder)
		local shared = self.shared
		if shared == nil then
			shared = tab:page(folder)
			self.shared = shared
		end
		assert(shared ~= nil)
		page = shared
	elseif folder ~= nil then
		page = self:_folderTab(folder):page(name)
	else
		local tab = state.window:tab(name)
		own = tab
		page = tab:page(name)
	end
	local section = page:section(name)
	local entry: CornyHostEntry = { page = page, tab = own, section = section, release = release }
	state.pages[name] = entry
	page:onDestroy(function(): ()
		if state.pages[name] == entry then
			state.pages[name] = nil
			pcall(release :: any)
		end
		if own ~= nil then
			own:Destroy()
		end
	end)
	return page, section
end

function CornyHost.page(self: CornyHost, name: string): VeyraPage
	local state = self.state
	local window = state.window
	CornyHost._remove(state, name)
	local page: VeyraPage
	local own: VeyraTab? = nil
	local folder = self.folder
	if folder == nil then
		local tab = window:tab(name)
		own = tab
		page = tab:page(name)
	else
		page = self:_folderTab(folder):page(name)
	end
	local entry: CornyHostEntry = { page = page, tab = own }
	state.pages[name] = entry
	page:onDestroy(function(): ()
		if state.pages[name] == entry then
			state.pages[name] = nil
		end

		if own ~= nil then
			own:Destroy()
		end
	end)
	return page
end

function CornyHost.getPage(self: CornyHost, name: string): VeyraPage?
	local entry = self.state.pages[name]
	return if entry ~= nil then entry.page else nil
end

function CornyHost.defer(self: CornyHost, fn: () -> ()): ()
	if not self.state.destroyed then
		table.insert(self.state.queue, fn)
	end
end

function CornyHost.isDestroyed(self: CornyHost): boolean
	return self.state.destroyed
end

function CornyHost.Destroy(self: CornyHost): ()
	self.state.window:Destroy()
end

local OverlayConfig = table.freeze({
	ACCENT = Color3.fromRGB(0, 190, 255),
	TEXT_SIZE = 13,
	TEXT = Color3.fromHex("#ededed"),
	WIDTHS_MAX = 500,
})

type OverlayDraw = {
	width: number,
	height: number,
	time: number,
	scale: number,
	accent: Color3,
	rect: (
		self: OverlayDraw,
		x: number,
		y: number,
		w: number,
		h: number,
		color: Color3,
		opacity: number?
	) -> (),
	outline: (
		self: OverlayDraw,
		x: number,
		y: number,
		w: number,
		h: number,
		color: Color3,
		opacity: number?,
		thickness: number?
	) -> (),
	line: (
		self: OverlayDraw,
		x1: number,
		y1: number,
		x2: number,
		y2: number,
		color: Color3,
		opacity: number?,
		thickness: number?
	) -> (),
	triangle: (
		self: OverlayDraw,
		x1: number,
		y1: number,
		x2: number,
		y2: number,
		x3: number,
		y3: number,
		color: Color3,
		opacity: number?
	) -> (),
	text: (
		self: OverlayDraw,
		x: number,
		y: number,
		text: string,
		size: number?,
		color: Color3?,
		opacity: number?
	) -> number,
	measure: (self: OverlayDraw, text: string, size: number?) -> number,
}
type OverlayPainter = (draw: OverlayDraw) -> ()

type OverlayOptions = { visible: boolean?, animate: boolean? }

type OverlayLayer = {
	redraw: (self: OverlayLayer) -> (),
	setVisible: (self: OverlayLayer, visible: boolean) -> (),
	setAnimated: (self: OverlayLayer, animate: boolean) -> (),
	Destroy: (self: OverlayLayer) -> (),
}

type OverlayFields = {
	painter: OverlayPainter,
	path: string,
	visible: boolean,
	animate: boolean,
	dirty: boolean,
	shownLast: boolean,
	draw: OverlayDraw,
	pools: { [string]: { any } },
	used: { [string]: number },
	last: { [any]: { [string]: any } },
	order: number,
	measurer: any,
	widths: { [string]: number },
	widthCount: number,
	connection: RBXScriptConnection?,
	broken: boolean,
	warned: boolean,
	destroyed: boolean,
}

local Overlay = {}
Overlay.__index = Overlay

type Overlay = typeof(setmetatable({} :: OverlayFields, Overlay))

function Overlay._report(path: string, problem: any): ()
	warn(`[CornyMenu] {path}: {problem}`)
end

function Overlay.new(
	painter: OverlayPainter,
	opts: OverlayOptions?,
	path: string
): Overlay
	local given: OverlayOptions = opts or {}
	local self = setmetatable({} :: OverlayFields, Overlay)
	self.painter = painter
	self.path = path
	self.visible = given.visible ~= false
	self.animate = given.animate == true
	self.dirty = true
	self.shownLast = false
	self.pools = { Square = {}, Line = {}, Triangle = {}, Text = {} }
	self.used = { Square = 0, Line = 0, Triangle = 0, Text = 0 }
	self.last = setmetatable({}, { __mode = "k" }) :: any
	self.order = 0
	self.measurer = nil
	self.widths = {}
	self.widthCount = 0
	self.broken = false
	self.warned = false
	self.destroyed = false
	self.draw = self:_newDraw()
	self.connection = game:GetService("RunService").RenderStepped:Connect(function(): ()
		self:_frame()
	end)
	return self
end

function Overlay._put(
	self: Overlay,
	object: any,
	key: string,
	value: any
): ()
	local written = self.last[object]
	if written == nil then
		written = {}
		self.last[object] = written
	end
	if written[key] ~= value then
		written[key] = value
		object[key] = value
	end
end

function Overlay._take(self: Overlay, kind: string): any
	local count = self.used[kind] + 1
	self.used[kind] = count
	local pool = self.pools[kind]
	local object = pool[count]
	if object == nil then

		local ok, made = pcall(function(): any
			return (Drawing :: any).new(kind)
		end)
		if not ok then
			self.broken = true
			error(`Drawing is not available: {made}`, 0)
		end
		object = made
		if kind == "Text" then
			pcall(function(): ()
				object.Font = Drawing.Fonts.Plex
			end)
			object.Center = false
			object.Outline = false
		end
		pool[count] = object
	end
	self.order += 1
	self:_put(object, "ZIndex", self.order)
	self:_put(object, "Visible", true)
	return object
end

function Overlay._newDraw(self: Overlay): OverlayDraw
	local overlay = self
	local draw = {
		width = 0,
		height = 0,
		time = 0,
		scale = 1,
		accent = OverlayConfig.ACCENT,
	} :: any
	function draw.rect(
		_: any,
		x: number,
		y: number,
		w: number,
		h: number,
		color: Color3,
		opacity: number?
	): ()
		local object = overlay:_take("Square")
		overlay:_put(object, "Filled", true)
		overlay:_put(object, "Thickness", 1)
		overlay:_put(object, "Position", Vector2.new(x, y))
		overlay:_put(object, "Size", Vector2.new(w, h))
		overlay:_put(object, "Color", color)
		overlay:_put(object, "Transparency", opacity or 1)
	end
	function draw.outline(
		_: any,
		x: number,
		y: number,
		w: number,
		h: number,
		color: Color3,
		opacity: number?,
		thickness: number?
	): ()
		local object = overlay:_take("Square")
		overlay:_put(object, "Filled", false)
		overlay:_put(object, "Thickness", thickness or 1)
		overlay:_put(object, "Position", Vector2.new(x, y))
		overlay:_put(object, "Size", Vector2.new(w, h))
		overlay:_put(object, "Color", color)
		overlay:_put(object, "Transparency", opacity or 1)
	end
	function draw.line(
		_: any,
		x1: number,
		y1: number,
		x2: number,
		y2: number,
		color: Color3,
		opacity: number?,
		thickness: number?
	): ()
		local object = overlay:_take("Line")
		overlay:_put(object, "From", Vector2.new(x1, y1))
		overlay:_put(object, "To", Vector2.new(x2, y2))
		overlay:_put(object, "Thickness", thickness or 1)
		overlay:_put(object, "Color", color)
		overlay:_put(object, "Transparency", opacity or 1)
	end
	function draw.triangle(
		_: any,
		x1: number,
		y1: number,
		x2: number,
		y2: number,
		x3: number,
		y3: number,
		color: Color3,
		opacity: number?
	): ()
		local object = overlay:_take("Triangle")
		overlay:_put(object, "Filled", true)
		overlay:_put(object, "Thickness", 1)
		overlay:_put(object, "PointA", Vector2.new(x1, y1))
		overlay:_put(object, "PointB", Vector2.new(x2, y2))
		overlay:_put(object, "PointC", Vector2.new(x3, y3))
		overlay:_put(object, "Color", color)
		overlay:_put(object, "Transparency", opacity or 1)
	end
	function draw.text(
		_: any,
		x: number,
		y: number,
		text: string,
		size: number?,
		color: Color3?,
		opacity: number?
	): number
		local object = overlay:_take("Text")
		overlay:_put(object, "Text", text)
		overlay:_put(object, "Size", size or OverlayConfig.TEXT_SIZE)
		overlay:_put(object, "Position", Vector2.new(x, y))
		overlay:_put(object, "Color", color or OverlayConfig.TEXT)
		overlay:_put(object, "Transparency", opacity or 1)
		local ok, bounds = pcall(function(): Vector2
			return object.TextBounds
		end)
		return if ok and typeof(bounds) == "Vector2"
			then bounds.X
			else #text * (size or OverlayConfig.TEXT_SIZE) * 0.5
	end
	function draw.measure(_: any, text: string, size: number?): number
		return overlay:_measure(text, size or OverlayConfig.TEXT_SIZE)
	end
	return draw :: OverlayDraw
end

function Overlay._measure(
	self: Overlay,
	text: string,
	size: number
): number
	local key = `{size}\0{text}`
	local known = self.widths[key]
	if known ~= nil then
		return known
	end
	local width = #text * size * 0.5
	local ok = pcall(function(): ()
		local measurer = self.measurer
		if measurer == nil then
			measurer = Drawing.new("Text")
			pcall(function(): ()
				measurer.Font = Drawing.Fonts.Plex
			end)
			measurer.Visible = false
			self.measurer = measurer
		end
		measurer.Size = size
		measurer.Text = text
		width = measurer.TextBounds.X
	end)
	if ok then
		if self.widthCount >= OverlayConfig.WIDTHS_MAX then
			table.clear(self.widths)
			self.widthCount = 0
		end
		self.widths[key] = width
		self.widthCount += 1
	end
	return width
end

function Overlay._hideAll(self: Overlay): ()
	for _, pool in self.pools do
		for _, object in pool do
			self:_put(object, "Visible", false)
		end
	end
	self.shownLast = false
end

function Overlay._frame(self: Overlay): ()
	if self.destroyed or self.broken then
		if self.broken and not self.destroyed and self.shownLast then
			self:_hideAll()
		end
		return
	end
	if not self.visible then
		if self.shownLast then
			self:_hideAll()
		end
		return
	end
	if not (self.dirty or self.animate) then
		return
	end
	self.dirty = false
	local camera = workspace.CurrentCamera
	local screen = if camera then camera.ViewportSize else Vector2.new(1280, 720)
	local draw: any = self.draw
	draw.width = screen.X
	draw.height = screen.Y
	draw.time = os.clock()
	for kind in self.used do
		self.used[kind] = 0
	end
	self.order = 0
	local thread = coroutine.create(self.painter)
	local ok, problem = coroutine.resume(thread, self.draw)
	if not ok then
		if not self.warned then
			self.warned = true
			Overlay._report(self.path, problem)
		end
	elseif coroutine.status(thread) ~= "dead" then
		coroutine.close(thread)
		if not self.warned then
			self.warned = true
			Overlay._report(
				self.path,
				"the painter yielded (painters must not wait); cut off"
			)
		end
	end

	for kind, pool in self.pools do
		for index = self.used[kind] + 1, #pool do
			self:_put(pool[index], "Visible", false)
		end
	end
	self.shownLast = true
end

function Overlay.redraw(self: Overlay): ()
	self.dirty = true
end

function Overlay.setVisible(self: Overlay, visible: boolean): ()
	self.visible = visible
	self.dirty = true
end

function Overlay.setAnimated(self: Overlay, animate: boolean): ()
	self.animate = animate
	self.dirty = true
end

function Overlay.Destroy(self: Overlay): ()
	if self.destroyed then
		return
	end
	self.destroyed = true
	local connection = self.connection
	if connection ~= nil then
		connection:Disconnect()
		self.connection = nil
	end
	for _, pool in self.pools do
		for _, object in pool do
			pcall(function(): ()
				object:Remove()
			end)
		end
		table.clear(pool)
	end
	local measurer = self.measurer
	if measurer ~= nil then
		pcall(function(): ()
			measurer:Remove()
		end)
		self.measurer = nil
	end
end

local ExecutorFunctions = {
	_available = nil :: { [string]: boolean }?,
}

function ExecutorFunctions._read(): { [string]: boolean }
	local available = ExecutorFunctions._available
	if available == nil then
		available = {
			["filtergc"] = type(filtergc) == "function", ["firetouchinterest"] = type(firetouchinterest) == "function", ["hookfunction"] = type(hookfunction) == "function",
		}
		ExecutorFunctions._available = available
	end
	return available :: { [string]: boolean }
end

function ExecutorFunctions.has(need: string): boolean
	local available = ExecutorFunctions._read()
	for name in string.gmatch(need, "[^|]+") do
		if available[name] == true then
			return true
		end
	end
	return false
end

function ExecutorFunctions.missing(needs: (string | { string })?): { string }
	local list: { string } = {}
	if needs == nil then
		return list
	end
	local given: { string } = if type(needs) == "string" then { needs } else needs
	for _, need in given do
		if not ExecutorFunctions.has(need) then
			table.insert(list, (string.gsub(need, "|", " or ")))
		end
	end
	return list
end

function ExecutorFunctions.note(missing: { string }): string
	return `Your executor can't run this. It's missing: {table.concat(missing, ", ")}.`
end

type UiOptions = {
	description: string?,
	enabled: boolean?,
	visible: boolean?,
	color: Color3?,
	confirm: (boolean | string)?,

	busy: boolean?,
	done: string?,
	min: number?,
	max: number?,
	step: number?,
	format: ((value: number) -> string)?,
	placeholder: string?,
	integer: boolean?,
	maxLength: number?,
	searchable: boolean?,
	emptyText: string?,
	stay: boolean?,

	onHighlight: ((key: string?, item: UiItem?) -> ())?,
	key: Enum.KeyCode?,
	onKey: ((key: Enum.KeyCode?) -> ())?,

	requires: (string | { string })?,
	prefix: string?,
	suffix: string?,
	limit: number?,
	cardWidth: number?,
	collapsed: boolean?,
	collapsible: boolean?,
}

type UiItem = { key: string, text: string, dim: boolean?, description: string? }

type UiPromptKey = { key: string, text: string, callback: (() -> ())? }
type UiPrompt = { title: string?, lines: { string }?, keys: { UiPromptKey } }

type UiNotify = { title: string?, color: Color3?, duration: number? }

type UiRow = {
	kind: string,
	page: string,
	name: string,
	badge: string?,
	callback: ((...any) -> ())?,
}

type UiSection = {
	veyra: VeyraSection,
	page: string,
	name: string?,
	shown: boolean,
	setHeader: (self: UiSection, text: string) -> (),
	showHeader: (self: UiSection, on: boolean) -> (),
	label: (self: UiSection, text: string, opts: UiOptions?) -> VeyraControl,
	separator: (self: UiSection, text: string?, opts: UiOptions?) -> VeyraControl,
	button: (self: UiSection, text: string, callback: (() -> ())?, opts: UiOptions?) -> VeyraControl,
	toggle: (
		self: UiSection,
		text: string,
		default: boolean?,
		callback: ((on: boolean) -> ())?,
		opts: UiOptions?
	) -> VeyraControl,
	dropdown: (
		self: UiSection,
		text: string,
		choices: { any },
		default: any,
		callback: ((value: any, text: string) -> ())?,
		opts: UiOptions?
	) -> VeyraControl,
	slider: (
		self: UiSection,
		text: string,
		default: number,
		callback: ((value: number) -> ())?,
		opts: UiOptions
	) -> VeyraControl,
	rangeslider: (
		self: UiSection,
		text: string,
		low: number,
		high: number,
		callback: ((low: number, high: number) -> ())?,
		opts: UiOptions
	) -> VeyraControl,
	multidropdown: (
		self: UiSection,
		text: string,
		items: { UiItem },
		default: { string }?,
		callback: ((keys: { string }) -> ())?,
		opts: UiOptions?
	) -> VeyraControl,
	keybind: (
		self: UiSection,
		text: string,
		default: Enum.KeyCode?,
		callback: ((key: Enum.KeyCode?) -> ())?,
		opts: UiOptions?
	) -> VeyraControl,
	input: (
		self: UiSection,
		text: string,
		default: (string | number)?,
		callback: ((value: string) -> ())?,
		opts: UiOptions?
	) -> VeyraControl,
	number: (
		self: UiSection,
		text: string,
		default: (string | number)?,
		callback: ((value: number) -> ())?,
		opts: UiOptions?
	) -> UiNumber,
	list: (
		self: UiSection,
		text: string,
		items: { UiItem },
		callback: ((key: string, item: UiItem) -> ())?,
		opts: UiOptions?
	) -> UiList,
	submenu: (self: UiSection, text: string, opts: UiOptions?) -> VeyraPage,
	grid: (
		self: UiSection,
		text: string,
		cards: { VeyraGridCard },
		callback: ((key: any, card: VeyraGridCard) -> ())?,
		opts: UiOptions?
	) -> VeyraControl,
	canvas: (self: UiSection, height: number, painter: OverlayPainter, opts: UiOptions?) -> any,
}

type UiNumber = {
	control: VeyraControl,
	row: UiRow,
	integer: boolean,
	min: number?,
	max: number?,
	value: number?,
	_fit: (self: UiNumber, number: number) -> number,
	_typed: (self: UiNumber, typed: string) -> (),
	get: (self: UiNumber) -> number?,
	set: (self: UiNumber, value: any) -> (),
	getText: (self: UiNumber) -> string,
	setText: (self: UiNumber, text: string) -> (),
	setDescription: (self: UiNumber, text: string?) -> (),
	setVisible: (self: UiNumber, on: boolean) -> (),
	setEnabled: (self: UiNumber, on: boolean, reason: string?) -> (),
	setColor: (self: UiNumber, color: Color3?) -> (),
	flash: (self: UiNumber, text: string?, kind: ("done" | "error")?) -> (),
	onChange: (self: UiNumber, callback: ((...any) -> ())?) -> (),
	Destroy: (self: UiNumber) -> (),
}

type UiPart = {
	name: string,
	page: VeyraPage,
	section: UiSection,
	destroyed: boolean,
	_janitor: VeyraJanitor,
	_cleanups: { () -> () },
	_cards: { VeyraTask },
	_statuses: { [string]: boolean },
	_prompts: { [string]: boolean },
	_gone: (self: UiPart) -> (),
	task: (self: UiPart, title: string, opts: VeyraTaskOptions?) -> VeyraTask,
	status: (self: UiPart, id: string, text: string?, color: Color3?) -> (),
	prompt: (self: UiPart, id: string, spec: VeyraPrompt) -> (),
	hidePrompt: (self: UiPart, id: string) -> (),
	onDestroy: (self: UiPart, fn: () -> ()) -> (),
	track: (self: UiPart, item: any) -> (),
	isShowing: (self: UiPart) -> boolean,
	open: (self: UiPart) -> (),
}

type UiList = {
	control: VeyraControl,
	row: UiRow,
	items: { [string]: UiItem },
	get: (self: UiList) -> string?,
	select: (self: UiList, key: string?) -> (),
	set: (self: UiList, key: any) -> (),
	setItems: (self: UiList, items: { UiItem }) -> (),
	getText: (self: UiList) -> string,
	setText: (self: UiList, text: string) -> (),
	setDescription: (self: UiList, text: string?) -> (),
	setVisible: (self: UiList, on: boolean) -> (),
	setEnabled: (self: UiList, on: boolean, reason: string?) -> (),
	setColor: (self: UiList, color: Color3?) -> (),
	flash: (self: UiList, text: string?, kind: ("done" | "error")?) -> (),
	onChange: (self: UiList, callback: ((...any) -> ())?) -> (),
	open: (self: UiList) -> (),
	Destroy: (self: UiList) -> (),
}

local Ui = {

	palette = table.freeze({
		background = Color3.fromHex("#0a111e"),
		header = Color3.fromHex("#111a2b"),
		field = Color3.fromHex("#09101c"),
		border = Color3.fromHex("#1f2c42"),
		text = Color3.fromHex("#e6ecf5"),
		subtext = Color3.fromHex("#8d9bb2"),
		dim = Color3.fromHex("#5f6d85"),
		good = Color3.fromHex("#3dd68c"),
		bad = Color3.fromHex("#f05d6c"),
		warn = Color3.fromHex("#f2b33d"),
		white = Color3.new(1, 1, 1),
	}),

	_pages = setmetatable(
		{} :: { [any]: { name: string, title: string, badge: string?, section: VeyraSection? } },
		{ __mode = "k" }
	),
	_rows = setmetatable({} :: { [any]: UiRow }, { __mode = "k" }),

	_passing = { depth = 0, epoch = 0 } :: { [string]: any },

	INERT = table.freeze({
		get = function(_: any): any
			return nil
		end,
		getText = function(_: any): string
			return ""
		end,
		set = function(_: any, _value: any): () end,
		setText = function(_: any, _text: string): () end,
		setDescription = function(_: any, _text: string?): () end,
		setVisible = function(_: any, _on: boolean): () end,
		setEnabled = function(_: any, _on: boolean, _reason: string?): () end,
		setColor = function(_: any, _color: Color3?): () end,
		onChange = function(_: any, _callback: any): () end,
		flash = function(_: any, _text: string?, _kind: any): () end,
		redraw = function(_: any): () end,
		setAnimated = function(_: any, _animate: boolean): () end,
		Destroy = function(_: any): () end,
	}),
}

do
	local UiConfig = table.freeze({
		INPUT_MAX = 200,
		SEARCH_OVER = 10,

		OLD = table.freeze({
			table.freeze({
				good = Color3.fromRGB(90, 210, 120),
				bad = Color3.fromRGB(235, 85, 85),
				warn = Color3.fromRGB(240, 185, 60),
			}),
			table.freeze({
				good = Color3.fromHex("#6cc07a"),
				bad = Color3.fromHex("#e06c6c"),
				warn = Color3.fromHex("#d9a441"),
			}),
		}),
	})

	local UiSection = {}
	UiSection.__index = UiSection
	local UiNumber = {}
	UiNumber.__index = UiNumber
	local UiList = {}
	UiList.__index = UiList
	local UiPart = {}
	UiPart.__index = UiPart

	function Ui.report(path: string, problem: any): ()
		warn(`[CornyMenu] {path}: {problem}`)
	end

	function Ui.call(path: string, fn: ((...any) -> ())?, ...: any): ()
		if fn == nil then
			return
		end
		local ok, problem = xpcall(fn :: any, debug.traceback, ...)
		if not ok then
			Ui.report(path, problem)
		end
	end

	function Ui.near(a: Color3, b: Color3): boolean
		return math.abs(a.R - b.R) < 0.02 and math.abs(a.G - b.G) < 0.02 and math.abs(a.B - b.B) < 0.02
	end

	function Ui.isRole(color: Color3, role: string): boolean
		if Ui.near(color, (Ui.palette :: any)[role]) then
			return true
		end
		for _, old in UiConfig.OLD do
			if Ui.near(color, (old :: any)[role]) then
				return true
			end
		end
		return false
	end

	function Ui.kind(color: Color3?): "info" | "warning" | "error" | "done"
		if color == nil then
			return "info"
		elseif Ui.isRole(color, "good") then
			return "done"
		elseif Ui.isRole(color, "bad") then
			return "error"
		elseif Ui.isRole(color, "warn") then
			return "warning"
		end
		return "info"
	end

	function Ui.shown(name: string, badge: string?): string
		return if badge ~= nil and badge ~= "" then `{name} ({badge})` else name
	end

	function Ui.options(opts: UiOptions?): VeyraControlOptions
		local given: UiOptions = opts or {}
		local missing = ExecutorFunctions.missing(given.requires)
		return {
			description = given.description,
			enabled = if #missing > 0 then false else given.enabled,
			reason = if #missing > 0 then ExecutorFunctions.note(missing) else nil,
			visible = given.visible,
			color = given.color,
			key = given.key,
		}
	end

	function Ui.choices(list: { any }): { any }
		local out: { any } = {}
		for _, choice in list do
			if type(choice) == "string" then
				table.insert(out, choice)
			elseif type(choice) == "table" then
				local text: any = choice.text
				local value: any = choice.value
				if text == nil and choice[1] ~= nil then
					text = choice[1]
					value = choice[2]
				end
				if value == nil then
					value = text
				end
				table.insert(out, { text = tostring(text), value = value })
			end
		end
		return out
	end

	function Ui.items(list: { UiItem }): ({ any }, { [string]: UiItem })
		local choices: { any } = {}
		local byKey: { [string]: UiItem } = {}
		for _, item in list do
			byKey[item.key] = item
			table.insert(choices, {
				text = item.text,
				value = item.key,
				dim = item.dim,
				description = item.description,
			})
		end
		return choices, byKey
	end

	function Ui.number(value: number): string
		if value % 1 == 0 and math.abs(value) < 1e15 then
			return string.format("%d", value)
		end
		return tostring(value)
	end

	function Ui._row(kind: string, page: string, name: string, callback: ((...any) -> ())?): UiRow
		return { kind = kind, page = page, name = name, badge = nil, callback = callback }
	end

	function Ui._fire(row: UiRow, ...: any): ()
		Ui.call(`{row.page} > {row.name}`, row.callback, ...)
	end

	function Ui._onKey(row: UiRow, opts: UiOptions?): ((key: Enum.KeyCode?) -> ())?
		local onKey = if opts then opts.onKey else nil
		if onKey == nil then
			return nil
		end
		return function(key: Enum.KeyCode?): ()
			Ui.call(`{row.page} > {row.name}`, onKey :: any, key)
		end
	end

	function Ui.nameOf(page: any): string
		local known = Ui._pages[page]
		return if known ~= nil then known.name else "Page"
	end

	function Ui.page(host: CornyHost, name: string): VeyraPage
		local page = host:page(name)
		Ui._pages[page] = { name = name, title = name, badge = nil }
		return page
	end

	function Ui.part(host: CornyHost, name: string): UiPart
		local self: UiPart = setmetatable({} :: any, UiPart)
		self.name = name
		self.destroyed = false
		self._janitor = Veyra.newJanitor()
		self._cleanups = {}
		self._cards = {}
		self._statuses = {}
		self._prompts = {}
		local page, section = host:part(name, function(): ()
			self:_gone()
		end)
		self.page = page
		local rows: UiSection = setmetatable({} :: any, UiSection)
		rows.veyra = section
		rows.page = name
		rows.name = name
		rows.shown = true
		self.section = rows
		Ui._pages[self] = { name = name, title = name, badge = nil, section = section }
		return self
	end

	function Ui.unavailable(host: CornyHost, name: string, sections: boolean, missing: { string }): ()
		local rows = if sections then Ui.part(host, name).section else Ui.section(Ui.page(host, name), name)
		rows:label(ExecutorFunctions.note(missing), { color = Ui.palette.warn })
	end

	function Ui._cannot(opts: UiOptions?): boolean
		return #ExecutorFunctions.missing(if opts then opts.requires else nil) > 0
	end

	function Ui._held(control: any, opts: UiOptions?): ()
		if Ui._cannot(opts) then
			control.setEnabled = function(_self: any, _on: boolean, _reason: string?): () end
		end
	end

	function Ui.missingNote(section: UiSection, need: string | { string }, loses: string): ()
		local missing = ExecutorFunctions.missing(need)
		if #missing > 0 then
			section:label(`Your executor is missing {table.concat(missing, ", ")}. {loses}`, { color = Ui.palette.warn })
		end
	end

	function Ui.section(page: VeyraPage, name: string?, opts: UiOptions?): UiSection
		local self: UiSection = setmetatable({} :: any, UiSection)
		self.veyra = page:section(name, if opts ~= nil
			then { collapsed = opts.collapsed, collapsible = opts.collapsible }
			else nil)
		self.page = Ui.nameOf(page)
		self.name = name
		self.shown = name ~= nil
		return self
	end

	function Ui.clear(page: VeyraPage): ()
		page:clear(true)
	end

	function Ui._title(page: any, text: string): ()
		local known = Ui._pages[page]
		local section = if known ~= nil then known.section else nil
		if section ~= nil then
			section:setName(text)
		else
			page:setTitle(text)
		end
	end

	function Ui.setTitle(page: any, title: string): ()
		local known = Ui._pages[page]
		if known == nil then
			known = { name = title, title = title, badge = nil, section = nil }
			Ui._pages[page] = known
		end
		assert(known ~= nil)
		known.title = title
		Ui._title(page, Ui.shown(title, known.badge))
	end

	function Ui.pageBadge(page: any, badge: string?): ()
		local known = Ui._pages[page]
		if known == nil then
			return
		end
		known.badge = badge
		Ui._title(page, Ui.shown(known.title, badge))
	end

	function Ui.prompt(page: any, id: string, spec: UiPrompt): ()
		local name = Ui.nameOf(page)
		local keys: { VeyraPromptKey } = {}
		for _, key in spec.keys do
			local callback = key.callback
			table.insert(keys, {
				key = key.key,
				text = key.text,
				callback = if callback ~= nil
					then function(): ()
						Ui.call(`{name} > {key.text}`, callback)
					end
					else nil,
			})
		end
		page:prompt(id, { title = spec.title, lines = spec.lines, keys = keys })
	end

	function Ui.overlay(page: any, painter: OverlayPainter, opts: OverlayOptions?): OverlayLayer
		local overlay = Overlay.new(painter, opts, `{Ui.nameOf(page)} > overlay`)
		page:track(overlay)
		return overlay :: any
	end

	function Ui.notify(window: VeyraWindow, text: string, opts: UiNotify?): ()
		local given: UiNotify = opts or {}
		window:notify(text, { title = given.title, kind = Ui.kind(given.color), duration = given.duration })
	end

	function Ui._window(): VeyraWindow?
		local ok, window = pcall(function(): any
			local running: any = getgenv()[CornyHostConfig.GENV_KEY]
			local state: any = if type(running) == "table" then running.state else nil
			if type(state) ~= "table" or state.destroyed ~= false or type(state.window) ~= "table" then
				return nil
			end
			return state.window
		end)
		return if ok then window else nil
	end

	function Ui.themeColors(): { [string]: Color3 }?
		local window: any = Ui._window()
		if window == nil or type(window.getThemeColors) ~= "function" then
			return nil
		end
		return window:getThemeColors()
	end

	function Ui.onThemeChanged(fn: (colors: { [string]: Color3 }) -> ()): () -> ()
		local window: any = Ui._window()
		if window == nil or type(window.onThemeChanged) ~= "function" then
			return function(): () end
		end
		return window:onThemeChanged(function(colors: { [string]: Color3 }): ()
			Ui.call("Theme", fn :: any, colors)
		end)
	end

	function Ui.passClicks(work: () -> ()): ()
		local passing = Ui._passing

		passing.deadline = math.max(passing.deadline or 0, os.clock() + 10)
		passing.depth += 1
		if passing.depth == 1 then
			Ui._passBegin()
		end

		local epoch = passing.epoch
		local ok, err = pcall(work :: any)
		if passing.epoch == epoch then
			passing.depth = math.max(passing.depth - 1, 0)
			if passing.depth == 0 then
				Ui._passEnd()
			end
		end
		if not ok then
			error(err, 0)
		end
	end

	function Ui._passBegin(): ()
		local passing: any = Ui._passing
		passing.epoch = (passing.epoch or 0) + 1
		passing.changed = {}
		passing.runtime = nil
		passing.before = nil
		passing.mark = os.clock() + 1e6
		pcall(function(): ()
			local running: any = getgenv()[CornyHostConfig.GENV_KEY]
			local state: any = if type(running) == "table" then running.state else nil
			local window: any = if type(state) == "table" then state.window else nil
			local runtime: any = if type(window) == "table" then window.runtime else nil
			local gui: any = if type(runtime) == "table" then runtime.gui else nil
			local screen: any = if type(gui) == "table" then gui.screen else nil
			passing.runtime = runtime
			if typeof(screen) == "Instance" then
				for node in Ui._passTargets(screen) do
					Ui._letThrough(node)
				end
			end
			if type(runtime) == "table" and type(runtime.lastTouchAt) == "number" then
				passing.before = runtime.lastTouchAt
				runtime.lastTouchAt = passing.mark
			end

			if type(runtime) == "table" and runtime.press == nil then
				passing.press = {
					input = { UserInputState = Enum.UserInputState.Begin },
					mode = "none",
					start = Vector2.zero,
					last = Vector2.zero,
					began = os.clock(),
					held = true,
					caught = true,
				}
				runtime.press = passing.press
			end
		end)
		passing.watch = RunService.Heartbeat:Connect(function(): ()
			pcall(function(): ()
				if os.clock() > (passing.deadline or 0) then
					warnOnce("Ui.passClicks.late", "[Ui] a click let through the Corny window did not end: the window takes clicks again")
					passing.depth = 0
					passing.epoch += 1
					Ui._passEnd()
				end
			end)
		end)
	end

	function Ui._passTargets(screen: Instance): { [Instance]: boolean }
		local passing: any = Ui._passing
		local cache: any = passing.cache
		if cache and cache.screen == screen then
			return cache.nodes
		end
		if cache then
			for _, link in cache.links do
				pcall(function(): ()
					link:Disconnect()
				end)
			end
		end
		local nodes: { [Instance]: boolean } = {}
		local function catches(node: any): boolean
			local okNode, yes = pcall(function(): boolean
				return node:IsA("GuiButton") or node:IsA("TextBox") or (node:IsA("GuiObject") and node.Active == true)
			end)
			return okNode and yes == true
		end
		for _, node in screen:GetDescendants() do
			if catches(node) then
				nodes[node] = true
			end
		end
		local links = {
			screen.DescendantAdded:Connect(function(node: Instance)
				pcall(function(): ()
					if catches(node) then
						nodes[node] = true
						if passing.depth > 0 then
							Ui._letThrough(node)
						end
					end
				end)
			end),
			screen.DescendantRemoving:Connect(function(node: Instance)
				pcall(function(): ()
					nodes[node] = nil
				end)
			end),
		}
		passing.cache = { screen = screen, nodes = nodes, links = links }
		return nodes
	end

	function Ui._letThrough(node: any): ()
		local passing: any = Ui._passing
		local okNode, err = pcall(function(): any
			if node.Interactable == true then
				node.Interactable = false
				table.insert(passing.changed, node)
			end
			return nil
		end)
		if not okNode then
			warnOnce("Ui.passClicks", `[Ui] the Corny window cannot let clicks through here: {err}`)
		end
	end

	function Ui._passEnd(): ()
		local passing: any = Ui._passing
		if passing.watch then
			passing.watch:Disconnect()
			passing.watch = nil
		end
		for _, node: any in passing.changed or {} do
			pcall(function(): ()
				node.Interactable = true
			end)
		end
		passing.changed = {}
		local runtime: any = passing.runtime
		pcall(function(): ()
			if passing.before ~= nil and runtime.lastTouchAt == passing.mark then
				runtime.lastTouchAt = passing.before
			end
			if passing.press ~= nil and rawequal(runtime.press, passing.press) then
				runtime.press = nil
			end
		end)
		passing.runtime = nil
		passing.before = nil
		passing.press = nil
	end

	function Ui.rename(control: any, text: string): ()
		local row = Ui._rows[control]
		if row == nil then
			control:setText(text)
			return
		end
		row.name = text
		local target: any = if row.kind == "number" or row.kind == "list" then control.control else control
		target:setText(Ui.shown(text, row.badge))
	end

	function Ui.set(control: any, value: any, color: Color3?): ()
		local row = Ui._rows[control]
		local kind = if row ~= nil then row.kind else ""
		if kind == "label" or kind == "button" then
			Ui.rename(control, tostring(value))
		elseif kind == "input" then
			control:set(if value ~= nil then tostring(value) else "")
		else
			control:set(value)
		end
		if color ~= nil then
			control:setColor(color)
		end
	end

	function Ui.get(control: any): any
		local row = Ui._rows[control]
		if row ~= nil and (row.kind == "label" or row.kind == "button") then
			return row.name
		end
		return control:get()
	end

	function Ui.flash(control: any, color: Color3?): ()
		local good = color ~= nil and Ui.isRole(color, "good")
		control:flash(nil, if good then "done" else "error")
	end

	function Ui.getText(control: any): string
		local row = Ui._rows[control]
		if row ~= nil then
			return row.name
		end
		return control:getText()
	end

	function Ui.badge(control: any, badge: string?): ()
		local row = Ui._rows[control]
		if row == nil then
			return
		end
		row.badge = badge
		Ui.rename(control, row.name)
	end

	function Ui.onChange(control: any, callback: ((...any) -> ())?): ()
		local row = Ui._rows[control]
		if row ~= nil then
			row.callback = callback
		else
			control:onChange(callback)
		end
	end

	function Ui.setItems(control: VeyraControl, items: { UiItem }): ()
		control:setChoices((Ui.items(items)))
	end

	function Ui.setChoices(control: VeyraControl, choices: { any }): ()
		control:setChoices(Ui.choices(choices))
	end

	function UiSection.setHeader(self: UiSection, text: string): ()
		self.name = text
		if self.shown then
			self.veyra:setName(text)
		end
	end

	function UiSection.showHeader(self: UiSection, on: boolean): ()
		self.shown = on and self.name ~= nil
		self.veyra:setName(if self.shown then self.name else nil)
	end

	function UiSection.label(self: UiSection, text: string, opts: UiOptions?): VeyraControl
		local control = self.veyra:label(text, Ui.options(opts))
		Ui._rows[control] = Ui._row("label", self.page, text, nil)
		return control
	end

	function UiSection.separator(self: UiSection, text: string?, opts: UiOptions?): VeyraControl
		local control = self.veyra:separator(text, Ui.options(opts))
		Ui._rows[control] = Ui._row("separator", self.page, text or "", nil)
		return control
	end

	function UiSection.button(
		self: UiSection,
		text: string,
		callback: (() -> ())?,
		opts: UiOptions?
	): VeyraControl
		local row = Ui._row("button", self.page, text, callback)
		local options = Ui.options(opts)
		options.confirm = if opts then opts.confirm else nil
		options.busy = if opts then opts.busy else nil
		options.done = if opts then opts.done else nil
		options.onKey = Ui._onKey(row, opts)
		local control = self.veyra:button(text, function(): ()
			Ui._fire(row)
		end, options)
		Ui._rows[control] = row
		Ui._held(control, opts)
		return control
	end

	function UiSection.toggle(
		self: UiSection,
		text: string,
		default: boolean?,
		callback: ((on: boolean) -> ())?,
		opts: UiOptions?
	): VeyraControl
		local row = Ui._row("toggle", self.page, text, callback :: any)
		local options = Ui.options(opts)
		options.onKey = Ui._onKey(row, opts)
		local control = self.veyra:toggle(text, if Ui._cannot(opts) then false else default, function(on: boolean): ()
			Ui._fire(row, on)
		end, options)
		Ui._rows[control] = row
		Ui._held(control, opts)
		return control
	end

	function UiSection.dropdown(
		self: UiSection,
		text: string,
		choices: { any },
		default: any,
		callback: ((value: any, text: string) -> ())?,
		opts: UiOptions?
	): VeyraControl
		local row = Ui._row("dropdown", self.page, text, callback :: any)
		local control = self.veyra:dropdown(text, Ui.choices(choices), default, function(value: any, shown: string): ()
			Ui._fire(row, value, shown)
		end, Ui.options(opts))
		Ui._rows[control] = row
		Ui._held(control, opts)
		return control
	end

	function UiSection.slider(
		self: UiSection,
		text: string,
		default: number,
		callback: ((value: number) -> ())?,
		opts: UiOptions
	): VeyraControl
		local row = Ui._row("slider", self.page, text, callback :: any)
		local options = Ui.options(opts)
		options.min = opts.min
		options.max = opts.max
		options.step = opts.step
		options.format = opts.format
		options.prefix = opts.prefix
		options.suffix = opts.suffix
		local control = self.veyra:slider(text, default, function(value: number): ()
			Ui._fire(row, value)
		end, options)
		Ui._rows[control] = row
		Ui._held(control, opts)
		return control
	end

	function UiSection.rangeslider(
		self: UiSection,
		text: string,
		low: number,
		high: number,
		callback: ((low: number, high: number) -> ())?,
		opts: UiOptions
	): VeyraControl
		local row = Ui._row("rangeslider", self.page, text, callback :: any)
		local options = Ui.options(opts)
		options.min = opts.min
		options.max = opts.max
		options.step = opts.step
		options.format = opts.format
		options.prefix = opts.prefix
		options.suffix = opts.suffix
		local control = self.veyra:rangeslider(text, low, high, function(newLow: number, newHigh: number): ()
			Ui._fire(row, newLow, newHigh)
		end, options)
		Ui._rows[control] = row
		Ui._held(control, opts)
		return control
	end

	function UiSection.multidropdown(
		self: UiSection,
		text: string,
		items: { UiItem },
		default: { string }?,
		callback: ((keys: { string }) -> ())?,
		opts: UiOptions?
	): VeyraControl
		local given: UiOptions = opts or {}
		local row = Ui._row("multidropdown", self.page, text, callback :: any)
		local options = Ui.options(opts)
		options.placeholder = given.placeholder or "None"
		options.emptyText = given.emptyText or "Nothing here"
		options.search = if given.searchable ~= nil
			then given.searchable
			else (#items == 0 or #items > UiConfig.SEARCH_OVER)
		options.limit = given.limit
		local control = self.veyra:multidropdown(
			text,
			(Ui.items(items)),
			default,
			function(values: { any }, _texts: { string }): ()
				Ui._fire(row, values)
			end,
			options
		)
		Ui._rows[control] = row
		Ui._held(control, opts)
		return control
	end

	function UiSection.keybind(
		self: UiSection,
		text: string,
		default: Enum.KeyCode?,
		callback: ((key: Enum.KeyCode?) -> ())?,
		opts: UiOptions?
	): VeyraControl
		local row = Ui._row("keybind", self.page, text, callback :: any)
		local control = self.veyra:keybind(text, default, function(key: Enum.KeyCode?): ()
			Ui._fire(row, key)
		end, Ui.options(opts))
		Ui._rows[control] = row
		Ui._held(control, opts)
		return control
	end

	function UiSection.input(
		self: UiSection,
		text: string,
		default: (string | number)?,
		callback: ((value: string) -> ())?,
		opts: UiOptions?
	): VeyraControl
		local given: UiOptions = opts or {}
		local row = Ui._row("input", self.page, text, callback :: any)
		local options = Ui.options(opts)
		options.placeholder = given.placeholder or "Type here"
		options.maxLength = given.maxLength or UiConfig.INPUT_MAX
		local shown = if default ~= nil then tostring(default) else ""
		local control = self.veyra:input(text, shown, function(typed: string): ()
			Ui._fire(row, typed)
		end, options)
		Ui._rows[control] = row
		Ui._held(control, opts)
		return control
	end

	function UiSection.number(
		self: UiSection,
		text: string,
		default: (string | number)?,
		callback: ((value: number) -> ())?,
		opts: UiOptions?
	): UiNumber
		return UiNumber.new(self, text, default, callback, opts)
	end

	function UiSection.list(
		self: UiSection,
		text: string,
		items: { UiItem },
		callback: ((key: string, item: UiItem) -> ())?,
		opts: UiOptions?
	): UiList
		return UiList.new(self, text, items, callback, opts)
	end

	function UiSection.submenu(self: UiSection, text: string, opts: UiOptions?): VeyraPage
		local page = self.veyra:submenu(text, Ui.options(opts))
		Ui._pages[page] = { name = text, title = text, badge = nil }
		return page
	end

	function UiSection.grid(
		self: UiSection,
		text: string,
		cards: { VeyraGridCard },
		callback: ((key: any, card: VeyraGridCard) -> ())?,
		opts: UiOptions?
	): VeyraControl
		local row = Ui._row("grid", self.page, text, callback :: any)
		local options = Ui.options(opts)
		options.cardWidth = if opts then opts.cardWidth else nil
		options.emptyText = if opts then opts.emptyText else nil
		local control = self.veyra:grid(text, cards, if callback ~= nil
			then function(key: any, card: VeyraGridCard): ()
				Ui._fire(row, key, card)
			end
			else nil, options)
		Ui._rows[control] = row
		return control
	end

	function UiSection.canvas(_self: UiSection, _height: number, _painter: OverlayPainter, _opts: UiOptions?): any
		return Ui.INERT
	end

	function UiNumber.new(
		section: UiSection,
		text: string,
		default: (string | number)?,
		callback: ((value: number) -> ())?,
		opts: UiOptions?
	): UiNumber
		local given: UiOptions = opts or {}
		local self: UiNumber = setmetatable({} :: any, UiNumber)
		self.row = Ui._row("number", section.page, text, callback :: any)
		self.integer = given.integer == true
		self.min = given.min
		self.max = given.max
		self.value = nil
		local shown = ""
		local number = tonumber(default)
		if number ~= nil then
			number = self:_fit(number)
			self.value = number
			shown = Ui.number(number)
		end
		local options = Ui.options(opts)
		options.placeholder = given.placeholder or "0"
		options.maxLength = given.maxLength or UiConfig.INPUT_MAX
		self.control = section.veyra:input(text, shown, function(typed: string): ()
			self:_typed(typed)
		end, options)
		Ui._rows[self] = self.row
		Ui._held(self.control, opts)
		return self
	end

	function UiNumber._fit(self: UiNumber, number: number): number
		if self.integer then
			number = math.round(number)
		end
		local low, high = self.min, self.max
		if low ~= nil and number < low then
			number = low
		end
		if high ~= nil and number > high then
			number = high
		end
		return number
	end

	function UiNumber._typed(self: UiNumber, typed: string): ()
		local number = tonumber((string.gsub(typed, "^%s*(.-)%s*$", "%1")))
		if number == nil or number ~= number or number == math.huge or number == -math.huge then
			local value = self.value
			self.control:set(if value ~= nil then Ui.number(value) else "")
			self.control:flash(nil, "error")
			return
		end
		number = self:_fit(number)
		self.value = number
		local shown = Ui.number(number)
		if shown ~= typed then
			self.control:set(shown)
		end
		Ui._fire(self.row, number)
	end

	function UiNumber.get(self: UiNumber): number?
		return self.value
	end

	function UiNumber.set(self: UiNumber, value: any): ()
		local number = tonumber(value)
		self.value = if number ~= nil then self:_fit(number) else nil
		local fitted = self.value
		self.control:set(if fitted ~= nil then Ui.number(fitted) else "")
	end

	function UiNumber.getText(self: UiNumber): string
		return self.row.name
	end

	function UiNumber.setText(self: UiNumber, text: string): ()
		Ui.rename(self, text)
	end

	function UiNumber.setDescription(self: UiNumber, text: string?): ()
		self.control:setDescription(text)
	end

	function UiNumber.setVisible(self: UiNumber, on: boolean): ()
		self.control:setVisible(on)
	end

	function UiNumber.setEnabled(self: UiNumber, on: boolean, reason: string?): ()
		self.control:setEnabled(on, reason)
	end

	function UiNumber.setColor(self: UiNumber, color: Color3?): ()
		self.control:setColor(color)
	end

	function UiNumber.flash(self: UiNumber, text: string?, kind: ("done" | "error")?): ()
		self.control:flash(text, kind)
	end

	function UiNumber.onChange(self: UiNumber, callback: ((...any) -> ())?): ()
		self.row.callback = callback
	end

	function UiNumber.Destroy(self: UiNumber): ()
		self.control:Destroy()
	end

	function UiList.new(
		section: UiSection,
		text: string,
		items: { UiItem },
		callback: ((key: string, item: UiItem) -> ())?,
		opts: UiOptions?
	): UiList
		local given: UiOptions = opts or {}
		local self: UiList = setmetatable({} :: any, UiList)
		local row = Ui._row("list", section.page, text, callback :: any)
		self.row = row
		local choices, byKey = Ui.items(items)
		self.items = byKey
		local options = Ui.options(opts)
		options.placeholder = given.placeholder or "None"
		options.emptyText = given.emptyText or "Nothing here"

		options.search = if given.searchable ~= nil
			then given.searchable
			else (#items == 0 or #items > UiConfig.SEARCH_OVER)
		local onHighlight = given.onHighlight
		if onHighlight ~= nil then
			options.onHighlight = function(value: any, _choice: VeyraPicked?): ()
				local key: string? = if type(value) == "string" then value else nil
				Ui.call(
					`{row.page} > {row.name} (highlight)`,
					onHighlight :: any,
					key,
					if key ~= nil then self.items[key] else nil
				)
			end
		end
		self.control = section.veyra:dropdown(text, choices, nil, function(value: any, _shown: string): ()
			Ui._fire(row, value, self.items[value])
		end, options)
		Ui._rows[self] = row
		Ui._held(self.control, opts)
		return self
	end

	function UiList.get(self: UiList): string?
		local value = self.control:get()
		return if type(value) == "string" then value else nil
	end

	function UiList.select(self: UiList, key: string?): ()
		self.control:set(key)
	end

	function UiList.set(self: UiList, key: any): ()
		self.control:set(key)
	end

	function UiList.setItems(self: UiList, items: { UiItem }): ()
		local choices, byKey = Ui.items(items)
		self.items = byKey
		self.control:setChoices(choices)
	end

	function UiList.getText(self: UiList): string
		return self.row.name
	end

	function UiList.setText(self: UiList, text: string): ()
		Ui.rename(self, text)
	end

	function UiList.setDescription(self: UiList, text: string?): ()
		self.control:setDescription(text)
	end

	function UiList.setVisible(self: UiList, on: boolean): ()
		self.control:setVisible(on)
	end

	function UiList.setEnabled(self: UiList, on: boolean, reason: string?): ()
		self.control:setEnabled(on, reason)
	end

	function UiList.setColor(self: UiList, color: Color3?): ()
		self.control:setColor(color)
	end

	function UiList.flash(self: UiList, text: string?, kind: ("done" | "error")?): ()
		self.control:flash(text, kind)
	end

	function UiList.onChange(self: UiList, callback: ((...any) -> ())?): ()
		self.row.callback = callback
	end

	function UiList.open(_self: UiList): () end

	function UiList.Destroy(self: UiList): ()
		self.control:Destroy()
	end

	function UiPart._gone(self: UiPart): ()
		if self.destroyed then
			return
		end
		self.destroyed = true
		for id in self._statuses do
			pcall(function(): ()
				self.page:status(id, nil)
			end)
		end
		for id in self._prompts do
			pcall(function(): ()
				self.page:hidePrompt(id)
			end)
		end
		for _, card in self._cards do
			pcall(function(): ()
				card:Destroy()
			end)
		end
		local cleanups = self._cleanups
		self._cleanups = {}
		for _, fn in cleanups do
			pcall(fn :: any)
		end
		self._janitor:destroy()
	end

	function UiPart.task(self: UiPart, title: string, opts: VeyraTaskOptions?): VeyraTask
		local card = self.page:task(title, opts)
		if not self.destroyed then
			table.insert(self._cards, card)
		end
		return card
	end

	function UiPart.status(self: UiPart, id: string, text: string?, color: Color3?): ()
		if self.destroyed then
			return
		end
		if text ~= nil then
			self._statuses[id] = true
		else
			self._statuses[id] = nil
		end
		self.page:status(id, text, color)
	end

	function UiPart.prompt(self: UiPart, id: string, spec: VeyraPrompt): ()
		if self.destroyed then
			return
		end
		self._prompts[id] = true
		self.page:prompt(id, spec)
	end

	function UiPart.hidePrompt(self: UiPart, id: string): ()
		self._prompts[id] = nil
		self.page:hidePrompt(id)
	end

	function UiPart.onDestroy(self: UiPart, fn: () -> ()): ()
		if self.destroyed then
			pcall(fn :: any)
			return
		end
		table.insert(self._cleanups, fn)
	end

	function UiPart.track(self: UiPart, item: any): ()
		if self.destroyed then
			local janitor = Veyra.newJanitor()
			janitor:give(item)
			janitor:destroy()
			return
		end
		self._janitor:give(item)
	end

	function UiPart.isShowing(self: UiPart): boolean
		return not self.destroyed and self.page:isShowing()
	end

	function UiPart.open(self: UiPart): ()
		self.page:open()
	end
end

local StorageConfig = table.freeze({
	PAGE = "Storage",
	LOG_PREFIX = "[Storage]",
})

local Storage = {
	log = newLogger(StorageConfig.LOG_PREFIX),
}

function Storage.build(host: CornyHost, files: Vault): VeyraPage
	local page = Ui.page(host, StorageConfig.PAGE)
	local about = Ui.section(page)
	about:label("Dev tools for how this game's settings are saved. Open Test.")
	local tests = Ui.section(page):submenu("Test")
	local check = Ui.section(tests, "Storage check")
	local summary = check:label("Not run yet.")
	local stepRows: { VeyraControl } = {}
	local function showSteps(): ()
		local steps, saving = files:selfTest()
		for _, row in stepRows do
			row:Destroy()
		end
		table.clear(stepRows)
		for _, entry in steps do
			local line = `{entry.name}: {if entry.ok then "ok" else "FAILED"} - {entry.detail}`
			local row = check:label(line, { color = if entry.ok then Ui.palette.good else Ui.palette.bad })
			table.insert(stepRows, row)
			Storage.log.info(line)
		end
		local text = if saving then "Saving works this session." else "Nothing is saved this session."
		Ui.set(summary, text, if saving then Ui.palette.good else Ui.palette.bad)
		Storage.log.info(text)
	end
	check:button("Run the storage check", showSteps)

	local saved = Ui.section(tests, "This game's files")
	local listing = saved:label("Press List to see them.")
	saved:button("List this game's files in F9", function(): ()
		local listed = files:files()
		for _, file in listed do
			Storage.log.info(`{file.name}: {file.size} bytes, generation {file.generation}, {file.slots}`)
		end
		local brought, ms = files:imported()
		Storage.log.info(`brought in from v1 this run: {#brought} file(s) in {ms} ms {table.concat(brought, ", ")}`)
		Ui.set(listing, `{#listed} file(s); {#brought} brought in from v1 this run ({ms} ms). Details in F9.`)
	end)

	local timing = Ui.section(tests, "Speed")
	local timed = timing:label("Not timed yet.")
	local function time(size: number, label: string): ()
		local ms, why = files:timeSave(size)
		local text = if ms ~= nil then `{label}: saved and read back in {ms} ms` else `{label}: {why}`
		Ui.set(timed, text, if ms ~= nil then Ui.palette.good else Ui.palette.bad)
		Storage.log.info(text)
	end
	timing:button("Time a 1 KB save", function(): ()
		time(1024, "1 KB")
	end)
	timing:button("Time a 1 MB save", function(): ()
		time(1024 * 1024, "1 MB")
	end, { description = "The game may pause for a moment." })

	local pc = Ui.section(tests, "PC check")
	local sample = pc:label("Not saved yet.")
	pc:button("Save a sample for the PC check", function(): ()
		local ok, why = files:saveSample()
		local text = if ok
			then "Saved. On your PC: py tools/vault/vault.py check-sample --game <KEY> (add --dev for a test build)"
			else `Not saved: {why}`
		Ui.set(sample, text, if ok then Ui.palette.good else Ui.palette.bad)
		Storage.log.info(text)
	end)
	return page
end

local AutoPlayConfig = table.freeze({
	PAGE = "Auto Play",
	STATUS_ID = "autoplay",
	LOG_PREFIX = "[AutoPlay]",

	SAVE_FILE = "autoplay.json",
	DEBUG_FILE = "debug/autoplay.txt",
	PRIORITY = 100,
	THINK_EVERY = 0.25,
	REPLAN_EVERY = 1.2,
	CHASE_REPLAN = 0.5,
	FLEE_REPLAN = 0.6,
	PATHFINDER_AFTER_STUCK = 4,
	YIELD_EVERY = 300,
	SIGHT_BUDGET = 160,

	MURDERER_RADIUS = 38,
	MURDERER_WEIGHT = 80,
	SIGHT_WEIGHT = 10,
	SIGHT_RANGE = 70,
	TRAP_RADIUS = 5,
	TRAP_WEIGHT = 400,
	FLEE_NEAR = 20,
	FLEE_SEEN = 42,
	CHEATER_FLEE_NEAR = 32,
	CHEATER_FLEE_SEEN = 60,
	CHEATER_RADIUS = 55,
	FLEE_SEARCH = 1800,
	FLEE_TOP = 25,
	HIDDEN_BONUS = 40,
	COIN_SEARCH = 3000,
	SAFE_COIN = 26,

	GUN_SAFE = 30,

	SHOOT_RANGE = 75,
	SHOOT_MIN = 14,
	CORNERED = 22,
	HUNT_MIN = 18,
	HUNT_MAX = 55,
	HUNT_SEARCH = 2500,

	STAB_RANGE = 6,
	THROW_MIN = 14,
	THROW_MAX = 95,
	THROW_FAR = 45,
	CHASE_THROW = 1.6,
	FLEEING_SPEED = 6,
	SHOOTER_RADIUS = 30,
	SHOOTER_WEIGHT = 50,
	SHOOTER_SIGHT = 25,
	SHOOTER_SIGHT_RANGE = 85,
	CHASE_SEARCH = 2500,
	CATCH_TIMES = table.freeze({ 0.5, 1, 1.5, 2, 3 }),
	CATCH_RADIUS = 8,
	WALK_SPEED = 16,
	KNIFE_SPEED = 96,
	OWN_KNIFE = 8,
	DODGE_TIME = 0.35,
	LEARN_EVERY = 0.5,
	ROAM_TRIES = 40,
	ROAM_MIN = 15,
	DEFAULT_KEY = "P",
	SPOTS_RANGE = 45,
})

type AutoPlaySaved = {
	asInnocent: boolean,
	asSheriff: boolean,
	asMurderer: boolean,
	coins: boolean,
	pickGun: boolean,
	hunt: boolean,
	autoShoot: boolean,
	cornered: boolean,
	dodge: boolean,
	throw: boolean,
	learn: boolean,
	part: string,
	key: string,
}

type AutoPlayThreat = {
	at: Vector3,
	eye: Vector3,
	radius: number,
	weight: number,
	sight: number,
	sightRange: number,
}

type AutoPlayRun = {
	stop: StopToken,
	job: VeyraTask,
	walker: Walker,
	mode: string,
	shownMode: string,
	goalKey: string?,
	goalAt: Vector3?,
	routeAt: number,
	route: { NavPoint }?,
	pathfinderUntil: number,
	coinTarget: BasePart?,
	shootAt: Player?,
	throwAt: Player?,
	thrownAt: number,
	knifeSpeed: number,
	shots: number,
	throws: number,
	dodges: number,
	halted: boolean,
	startedAt: number,
	seenKnives: { [Instance]: boolean },
	errors: number,
}

type AutoPlayLearn = {
	lastAt: number,
	alive: { [Player]: Vector3 },
	coins: { [BasePart]: boolean },
}

type AutoPlayHooks = {
	page: VeyraPage,
	say: (text: string, color: Color3?) -> (),
	finished: (summary: string, ok: boolean) -> (),
}

type AutoPlayState = {
	run: AutoPlayRun?,
	destroyed: boolean,
	hookProblem: string?,
	showSpots: boolean,
	showRoute: boolean,
	hooks: AutoPlayHooks?,
}

local AutoPlay = {
	log = newLogger(AutoPlayConfig.LOG_PREFIX),
	state = {
		run = nil,
		destroyed = false,
		hookProblem = nil,
		showSpots = false,
		showRoute = false,
		hooks = nil,
	} :: AutoPlayState,
	learnState = { lastAt = 0, alive = {}, coins = {} } :: AutoPlayLearn,
	settings = nil :: Settings?,
	round = nil :: Round?,
	cheaters = nil :: Cheaters?,
	aim = nil :: Aim?,
	weapons = nil :: Weapons?,
	threats = nil :: Threats?,
	nav = nil :: Nav?,
	antiIdle = nil :: AntiIdle?,
}

function AutoPlay.defaults(): AutoPlaySaved
	return {
		asInnocent = true,
		asSheriff = true,
		asMurderer = true,
		coins = true,
		pickGun = true,
		hunt = true,
		autoShoot = true,
		cornered = true,
		dodge = true,
		throw = true,
		learn = true,
		part = "Middle",
		key = AutoPlayConfig.DEFAULT_KEY,
	}
end

function AutoPlay.validate(decoded: { [any]: any }, data: any): ()
	for _, key in
		{
			"asInnocent",
			"asSheriff",
			"asMurderer",
			"coins",
			"pickGun",
			"hunt",
			"autoShoot",
			"cornered",
			"dodge",
			"throw",
			"learn",
		}
	do
		if type(decoded[key]) == "boolean" then
			data[key] = decoded[key]
		end
	end
	if type(decoded.part) == "string" and AimConfig.PARTS[decoded.part] ~= nil then
		data.part = decoded.part
	end
	if
		type(decoded.key) == "string"
		and (decoded.key == "" or AutoPlay.keyCode(decoded.key) ~= nil)
	then
		data.key = decoded.key
	end
end

function AutoPlay.saved(): AutoPlaySaved
	local settings = AutoPlay.settings
	if settings == nil then
		return AutoPlay.defaults()
	end
	return settings.data :: AutoPlaySaved
end

function AutoPlay.keyCode(name: string): Enum.KeyCode?
	local ok, key = try(function(): any
		return (Enum.KeyCode :: any)[name]
	end)
	if ok and typeof(key) == "EnumItem" then
		return key :: Enum.KeyCode
	end
	return nil
end

function AutoPlay.spaced(id: string?): string
	if id == nil then
		return "no map"
	end
	local spaced = string.gsub(id, "(%l)(%u)", "%1 %2")
	return spaced
end

function AutoPlay.noclips(player: Player): boolean
	local cheaters = AutoPlay.cheaters
	return cheaters ~= nil and cheaters:noclips(player)
end

function AutoPlay.danger(threats: { AutoPlayThreat }): NavCost
	local nav = AutoPlay.nav
	local budget = AutoPlayConfig.SIGHT_BUDGET
	return function(node: NavNode, at: Vector3): number
		local cost = 0
		for _, threat in threats do
			local distance = (at - threat.at).Magnitude
			if distance < threat.radius then
				local closeness = 1 - distance / threat.radius
				cost += threat.weight * closeness * closeness
			end
			if nav and threat.sight > 0 and distance < threat.sightRange then
				local seen = nav:seenFrom(threat.eye, node, false)
				if seen == nil then
					if budget > 0 then
						budget -= 1
						seen = nav:seenFrom(threat.eye, node, true)
					else
						seen = true
					end
				end
				if seen then
					cost += threat.sight * (1 - distance / threat.sightRange)
				end
			end
		end
		return cost
	end
end

function AutoPlay.threatOf(
	player: Player,
	radius: number,
	weight: number,
	sight: number,
	sightRange: number
): AutoPlayThreat?
	local humanoid, root = Round.body(player)
	if humanoid == nil or root == nil then
		return nil
	end
	return {
		at = Nav.feetOf(humanoid, root),
		eye = root.Position + Vector3.new(0, 1.5, 0),
		radius = radius,
		weight = weight,
		sight = sight,
		sightRange = sightRange,
	}
end

function AutoPlay.trapThreats(threats: { AutoPlayThreat }): ()
	local round = AutoPlay.round
	if round == nil then
		return
	end
	for _, trap in round:traps() do
		table.insert(threats, {
			at = trap.Position,
			eye = trap.Position,
			radius = AutoPlayConfig.TRAP_RADIUS,
			weight = AutoPlayConfig.TRAP_WEIGHT,
			sight = 0,
			sightRange = 0,
		})
	end
end

function AutoPlay.follow(run: AutoPlayRun, route: { NavPoint }, key: string, goal: Vector3): ()
	local nav = AutoPlay.nav
	run.goalKey = key
	run.goalAt = goal
	run.routeAt = os.clock()
	run.route = route
	run.halted = false
	run.walker:follow(route, function(index: number)
		if nav == nil or index < 2 then
			return
		end
		local a, b = route[index - 1].node, route[index].node
		if a and b then
			nav:walked(a, b, true)
		end
	end, function(index: number, cutting: boolean)
		if nav and index >= 2 and not cutting then
			local a, b = route[index - 1].node, route[index].node
			if a and b then
				nav:walked(a, b, false)
			end
		end
		run.goalKey = nil
		run.pathfinderUntil = os.clock() + AutoPlayConfig.PATHFINDER_AFTER_STUCK
	end)
end

function AutoPlay.goTo(
	run: AutoPlayRun,
	feet: Vector3,
	target: Vector3,
	danger: NavCost?,
	key: string,
	mode: string,
	keepFor: number?
): ()
	run.mode = mode
	local walker = run.walker
	local goalAt = run.goalAt
	if
		run.goalKey == key
		and goalAt
		and (goalAt - target).Magnitude < 3
		and walker.walking
		and os.clock() - run.routeAt < (keepFor or AutoPlayConfig.REPLAN_EVERY)
	then
		return
	end
	local nav = AutoPlay.nav
	local found: { NavPoint }? = nil
	if nav then
		if os.clock() < run.pathfinderUntil then
			found = nav:pathfind(feet, target)
				or nav:path(feet, target, danger, AutoPlayConfig.YIELD_EVERY)
		else
			found = nav:path(feet, target, danger, AutoPlayConfig.YIELD_EVERY)
				or nav:pathfind(feet, target)
		end
	end
	local route: { NavPoint } = found or { { at = target, jump = false, node = nil, ladder = nil } }
	local last = route[#route]
	if (last.at - target).Magnitude > 2 then
		table.insert(route, { at = target, jump = false, node = nil, ladder = nil })
	end
	AutoPlay.follow(run, route, key, target)
end

function AutoPlay.idle(run: AutoPlayRun, mode: string): ()
	run.mode = mode
	run.shootAt = nil
	run.throwAt = nil
	run.goalKey = nil
	if not run.halted then
		run.halted = true
		run.walker:halt()
	end
end

function AutoPlay.flee(run: AutoPlayRun, feet: Vector3, murderer: Player, danger: NavCost): ()
	run.mode = "Running from the murderer"
	if
		run.goalKey == "flee"
		and run.walker.walking
		and os.clock() - run.routeAt < AutoPlayConfig.FLEE_REPLAN
	then
		return
	end
	local nav = AutoPlay.nav
	local theirHumanoid, theirRoot = Round.body(murderer)
	if nav == nil or theirHumanoid == nil or theirRoot == nil then
		return
	end
	local theirFeet = Nav.feetOf(theirHumanoid, theirRoot)
	local mine = nav:nodeAt(feet)
	local theirs = nav:nearestNode(theirFeet, 12, 6)
	local route: { NavPoint }? = nil
	if mine and theirs then
		local hisSearch = nav:search(
			theirs,
			nil,
			AutoPlayConfig.FLEE_SEARCH,
			nil,
			nil,
			AutoPlayConfig.YIELD_EVERY
		)
		local mySearch = nav:search(
			mine,
			danger,
			AutoPlayConfig.FLEE_SEARCH,
			nil,
			nil,
			AutoPlayConfig.YIELD_EVERY
		)
		local scored: { { id: number, score: number } } = {}
		for _, id in mySearch.order do
			local myLength = mySearch.length[id]
			local hisLength = hisSearch.length[id] or (myLength + 150)
			if hisLength <= myLength + 4 then
				continue
			end

			local risk = mySearch.cost[id] - myLength
			table.insert(scored, { id = id, score = hisLength - 0.5 * myLength - 0.1 * risk })
		end
		table.sort(scored, function(a, b): boolean
			return a.score > b.score
		end)
		local eye = theirRoot.Position + Vector3.new(0, 1.5, 0)
		local best: NavNode? = nil
		local bestScore = -math.huge
		for index = 1, math.min(#scored, AutoPlayConfig.FLEE_TOP) do
			local entry = scored[index]
			local node = nav.nodes[entry.id]
			local score = entry.score
			if nav:seenFrom(eye, node, true) == false then
				score += AutoPlayConfig.HIDDEN_BONUS
			end
			if score > bestScore then
				best = node
				bestScore = score
			end
		end
		if best then
			route = nav:routeTo(mySearch, best)
		end
	end
	if route == nil then

		local away = feet - theirFeet
		away = Vector3.new(away.X, 0, away.Z)
		if away.Magnitude < 1e-3 then
			away = Vector3.new(1, 0, 0)
		end
		local goal = feet + away.Unit * 30
		route = nav:pathfind(feet, goal)
			or { { at = goal, jump = false, node = nil, ladder = nil } }
	end
	if route then
		AutoPlay.follow(run, route, "flee", route[#route].at)
	end
end

function AutoPlay.roam(
	run: AutoPlayRun,
	feet: Vector3,
	murderer: Player?,
	danger: NavCost?,
	mode: string
): ()
	run.mode = mode
	if run.goalKey == "roam" and run.walker.walking then
		return
	end
	local nav = AutoPlay.nav
	if nav == nil or #nav.nodes == 0 then
		AutoPlay.idle(run, mode)
		return
	end
	local theirAt: Vector3? = nil
	if murderer then
		local _, theirRoot = Round.body(murderer)
		theirAt = if theirRoot then theirRoot.Position else nil
	end
	local random = Random.new()
	local best: Vector3? = nil
	local bestScore = -math.huge
	for _ = 1, AutoPlayConfig.ROAM_TRIES do
		local node = nav.nodes[random:NextInteger(1, #nav.nodes)]
		local at = nav:worldOf(node)
		local distance = (at - feet).Magnitude
		if distance < AutoPlayConfig.ROAM_MIN then
			continue
		end
		local score = -distance * 0.3
		if bit32.band(node.flags, NavConfig.COIN) ~= 0 then
			score += 20
		end
		if bit32.band(node.flags, NavConfig.SEEN) ~= 0 then
			score += 10
		end
		if theirAt then
			local away = (at - theirAt).Magnitude
			score += math.min(away, 120) * 0.8
			if away < 30 then
				score -= 100
			end
		end
		if score > bestScore then
			best = at
			bestScore = score
		end
	end
	if best == nil then
		AutoPlay.idle(run, mode)
		return
	end
	AutoPlay.goTo(run, feet, best, danger, "roam", mode, math.huge)
end

function AutoPlay.wantedCoins(murderer: Player?): { BasePart }
	local round = AutoPlay.round
	local found: { BasePart } = {}
	if round == nil then
		return found
	end
	local theirAt: Vector3? = nil
	if murderer then
		local _, theirRoot = Round.body(murderer)
		theirAt = if theirRoot then theirRoot.Position else nil
	end
	local traps = round:traps()
	for _, coin in round:coins() do
		if round:bagFull(coin.kind) then
			continue
		end
		local at = coin.part.Position
		if theirAt and (at - theirAt).Magnitude < AutoPlayConfig.SAFE_COIN then
			continue
		end
		local trapped = false
		for _, trap in traps do
			if (trap.Position - at).Magnitude < AutoPlayConfig.TRAP_RADIUS then
				trapped = true
				break
			end
		end
		if not trapped then
			table.insert(found, coin.part)
		end
	end
	return found
end

function AutoPlay.bestCoin(
	run: AutoPlayRun,
	feet: Vector3,
	coins: { BasePart },
	danger: NavCost
): BasePart?
	local nav = AutoPlay.nav
	local current = run.coinTarget
	if current and run.walker.walking and run.goalKey == "coin" and table.find(coins, current) then
		return current
	end
	local best: BasePart? = nil
	local start = if nav then nav:nodeAt(feet) else nil
	if nav and start then
		local targets: { [number]: BasePart } = {}
		local any = false
		for _, coin in coins do
			local node = nav:nodeAt(coin.Position - Vector3.new(0, 1.5, 0))
			if node then
				targets[node.id] = coin
				any = true
			end
		end
		if any then

			local reached: NavNode? = nil
			nav:search(start, danger, AutoPlayConfig.COIN_SEARCH, function(node: NavNode): boolean
				if targets[node.id] then
					reached = node
					return true
				end
				return false
			end, nil, AutoPlayConfig.YIELD_EVERY)
			if reached then
				best = targets[reached.id]
			end
		end
	end
	if best == nil then
		local bestDistance = math.huge
		for _, coin in coins do
			local distance = (coin.Position - feet).Magnitude
			if distance < bestDistance then
				best = coin
				bestDistance = distance
			end
		end
	end
	run.coinTarget = best
	return best
end

function AutoPlay.mustFlee(murderer: Player, root: BasePart): boolean
	local _, theirRoot = Round.body(murderer)
	if theirRoot == nil then
		return false
	end
	local cheating = AutoPlay.noclips(murderer)
	local near = if cheating then AutoPlayConfig.CHEATER_FLEE_NEAR else AutoPlayConfig.FLEE_NEAR
	local seenRange = if cheating
		then AutoPlayConfig.CHEATER_FLEE_SEEN
		else AutoPlayConfig.FLEE_SEEN
	local distance = (theirRoot.Position - root.Position).Magnitude
	if distance < near then
		return true
	end
	return distance < seenRange and (cheating or Threats.seenBy(murderer, root))
end

function AutoPlay.gunSafe(gun: BasePart, feet: Vector3, murderer: Player?): boolean
	if murderer == nil then
		return true
	end
	local _, theirRoot = Round.body(murderer)
	if theirRoot == nil then
		return true
	end
	local his = (gun.Position - theirRoot.Position).Magnitude
	local mine = (gun.Position - feet).Magnitude
	return his > AutoPlayConfig.GUN_SAFE and mine < his + 10
end

function AutoPlay.murdererThreats(murderer: Player?): { AutoPlayThreat }
	local threats: { AutoPlayThreat } = {}
	if murderer then
		local cheating = AutoPlay.noclips(murderer)
		local threat = AutoPlay.threatOf(
			murderer,
			if cheating then AutoPlayConfig.CHEATER_RADIUS else AutoPlayConfig.MURDERER_RADIUS,
			AutoPlayConfig.MURDERER_WEIGHT,
			AutoPlayConfig.SIGHT_WEIGHT,
			AutoPlayConfig.SIGHT_RANGE
		)
		if threat then
			table.insert(threats, threat)
		end
	end
	AutoPlay.trapThreats(threats)
	return threats
end

function AutoPlay.innocent(run: AutoPlayRun, humanoid: Humanoid, root: BasePart): ()
	local round = AutoPlay.round
	if round == nil then
		return
	end
	local saved = AutoPlay.saved()
	local feet = Nav.feetOf(humanoid, root)
	local murderer = round:murderer()
	run.throwAt = nil
	local danger = AutoPlay.danger(AutoPlay.murdererThreats(murderer))
	if murderer and AutoPlay.mustFlee(murderer, root) then
		AutoPlay.flee(run, feet, murderer, danger)
		return
	end
	local coins = if saved.coins then AutoPlay.wantedCoins(murderer) else {}
	local bagFull = round:bagsFull()
	local gun = round:droppedGun()
	if
		saved.pickGun
		and gun
		and (bagFull or #coins == 0)
		and AutoPlay.gunSafe(gun, feet, murderer)
	then
		AutoPlay.goTo(run, feet, gun.Position, danger, "gun", "Picking up the gun")
		return
	end
	if #coins > 0 and not bagFull then
		local coin = AutoPlay.bestCoin(run, feet, coins, danger)
		if coin then
			AutoPlay.goTo(run, feet, coin.Position, danger, "coin", "Collecting coins")
			return
		end
	end
	AutoPlay.roam(
		run,
		feet,
		murderer,
		danger,
		if bagFull
			then "Bag full - keeping away from the murderer"
			else "Keeping away from the murderer"
	)
end

function AutoPlay.shotPoint(target: Player): Vector3?
	local aim = AutoPlay.aim
	local origin = Weapons.gunOrigin()
	local character = target.Character
	if aim == nil or origin == nil or character == nil then
		return nil
	end
	aim.lead = 1
	return aim:bestShot(
		origin,
		character,
		AutoPlay.saved().part,
		true,
		Aim.shotDelay(),
		true,
		AutoPlayConfig.SHOOT_RANGE
	)
end

function AutoPlay.shoot(run: AutoPlayRun, target: Player): ()
	run.shootAt = target
	local kind = Weapons.held()
	if kind ~= "Gun" then
		Weapons.equip("Gun", run.stop)
		return
	end
	if AutoPlay.state.hookProblem ~= nil then
		return
	end
	if not Weapons.gunReady() then
		return
	end
	if Weapons.shoot() then
		run.shots += 1
	end
end

function AutoPlay.hunt(run: AutoPlayRun, feet: Vector3, murderer: Player): ()
	local nav = AutoPlay.nav
	local theirHumanoid, theirRoot = Round.body(murderer)
	if nav == nil or theirHumanoid == nil or theirRoot == nil then
		return
	end
	run.mode = "Hunting the murderer"
	if
		run.goalKey == "hunt"
		and run.walker.walking
		and os.clock() - run.routeAt < AutoPlayConfig.CHASE_REPLAN * 2
	then
		return
	end
	local theirAt = theirRoot.Position
	local eye = theirAt + Vector3.new(0, 1.5, 0)
	local threat =
		AutoPlay.threatOf(murderer, AutoPlayConfig.HUNT_MIN, AutoPlayConfig.MURDERER_WEIGHT, 0, 0)
	local danger = AutoPlay.danger(if threat then { threat } else {})
	local start = nav:nodeAt(feet)
	if start then
		local spot: NavNode? = nil
		local casts = AutoPlayConfig.SIGHT_BUDGET
		local search = nav:search(
			start,
			danger,
			AutoPlayConfig.HUNT_SEARCH,
			function(node: NavNode): boolean
				local at = nav:worldOf(node)
				local distance = (at - theirAt).Magnitude
				if distance < AutoPlayConfig.HUNT_MIN or distance > AutoPlayConfig.HUNT_MAX then
					return false
				end
				local seen = nav:seenFrom(eye, node, casts > 0)
				if seen == nil then
					return false
				end
				casts -= 1
				if seen then
					spot = node
					return true
				end
				return false
			end,
			nil,
			AutoPlayConfig.YIELD_EVERY
		)
		if spot then
			local route = nav:routeTo(search, spot)
			if route then
				AutoPlay.follow(run, route, "hunt", route[#route].at)
				return
			end
		end
	end

	AutoPlay.goTo(
		run,
		feet,
		Nav.feetOf(theirHumanoid, theirRoot),
		danger,
		"hunt",
		"Hunting the murderer",
		AutoPlayConfig.CHASE_REPLAN * 2
	)
end

function AutoPlay.shooter(run: AutoPlayRun, humanoid: Humanoid, root: BasePart, role: string): ()
	local round = AutoPlay.round
	if round == nil then
		return
	end
	local saved = AutoPlay.saved()
	local feet = Nav.feetOf(humanoid, root)
	local murderer = round:murderer()
	if murderer == nil then
		run.shootAt = nil
		AutoPlay.innocent(run, humanoid, root)
		return
	end
	local _, theirRoot = Round.body(murderer)
	if theirRoot == nil then
		run.shootAt = nil
		AutoPlay.innocent(run, humanoid, root)
		return
	end
	local coins = if saved.coins then AutoPlay.wantedCoins(murderer) else {}
	local hunting = saved.hunt and (role == "Hero" or round:bagsFull() or #coins == 0)
	local distance = (theirRoot.Position - root.Position).Magnitude
	local inLine = AutoPlay.shotPoint(murderer) ~= nil
	local fire = inLine
		and (saved.autoShoot or hunting or (saved.cornered and distance < AutoPlayConfig.CORNERED))
	if fire then
		AutoPlay.shoot(run, murderer)
	else
		run.shootAt = nil
	end
	if not hunting then

		AutoPlay.innocent(run, humanoid, root)
		if run.shootAt then
			run.mode = "Shooting the murderer"
		end
		return
	end
	if distance < AutoPlayConfig.SHOOT_MIN then
		local threat = AutoPlay.threatOf(
			murderer,
			AutoPlayConfig.MURDERER_RADIUS,
			AutoPlayConfig.MURDERER_WEIGHT,
			0,
			0
		)
		AutoPlay.flee(run, feet, murderer, AutoPlay.danger(if threat then { threat } else {}))
		run.mode = "Backing off from the murderer"
		return
	end
	if inLine then
		run.mode = "Shooting the murderer"
		run.goalKey = nil
		run.walker:halt()
		return
	end
	AutoPlay.hunt(run, feet, murderer)
end

function AutoPlay.maybeThrow(
	run: AutoPlayRun,
	root: BasePart,
	victims: { Player },
	shooters: { Player }
): ()
	local round = AutoPlay.round
	local aim = AutoPlay.aim
	local nav = AutoPlay.nav
	local weapons = AutoPlay.weapons
	local saved = AutoPlay.saved()
	if
		round == nil
		or aim == nil
		or weapons == nil
		or not saved.throw
		or AutoPlay.state.hookProblem ~= nil
	then
		return
	end
	local kind, tool = Weapons.held()
	if kind ~= "Knife" or tool == nil then
		return
	end
	local charge = Weapons.chargeTime(tool)
	if os.clock() - run.thrownAt < charge * 2 + 0.2 then
		return
	end
	local handle = tool:FindFirstChild("Handle")
	if handle == nil or not handle:IsA("BasePart") then
		return
	end
	local origin = handle.Position
	local candidates: { { player: Player, urgent: boolean } } = {}
	for _, shooter in shooters do
		if round:holding(shooter, "Gun") and Threats.seenBy(shooter, root) then
			table.insert(candidates, { player = shooter, urgent = true })
		end
	end
	for _, victim in victims do
		table.insert(candidates, { player = victim, urgent = AutoPlay.noclips(victim) })
	end
	local feet = root.Position
	for _, candidate in candidates do
		local character = candidate.player.Character
		local _, theirRoot = Round.body(candidate.player)
		if character == nil or theirRoot == nil then
			continue
		end
		local line = (theirRoot.Position - origin).Magnitude
		if line < AutoPlayConfig.THROW_MIN or line > AutoPlayConfig.THROW_MAX then
			continue
		end
		aim.lead = 1
		local meet =
			aim:intercept(origin, run.knifeSpeed, character, saved.part, Aim.shotDelay() + charge)
		if meet == nil or not Aim.clear(origin, meet, character) then
			continue
		end
		local worth = candidate.urgent
		if not worth then

			local velocity = aim:velocity(character)
			local away = (theirRoot.Position - feet)
			away = Vector3.new(away.X, 0, away.Z)
			if away.Magnitude > 1e-3 and velocity:Dot(away.Unit) > AutoPlayConfig.FLEEING_SPEED then
				worth = true
			end
		end
		if not worth and nav then

			local route = nav:path(
				feet - Vector3.new(0, 3, 0),
				theirRoot.Position - Vector3.new(0, 3, 0),
				nil
			)
			if route == nil then
				worth = line > AutoPlayConfig.THROW_FAR
			else
				local length = 0
				for index = 2, #route do
					length += (route[index].at - route[index - 1].at).Magnitude
				end
				worth = length > line * AutoPlayConfig.CHASE_THROW
			end
		end
		if worth then
			run.throwAt = candidate.player
			if weapons:throw() then
				run.thrownAt = os.clock()
				run.throws += 1
				AutoPlay.log.info(`throwing at {candidate.player.Name} ({math.floor(line)} studs)`)
			end
			return
		end
	end
end

function AutoPlay.catchSpot(player: Player, feet: Vector3): NavNode?
	local nav = AutoPlay.nav
	local aim = AutoPlay.aim
	local _, theirRoot = Round.body(player)
	local character = player.Character
	if nav == nil or aim == nil or theirRoot == nil or character == nil then
		return nil
	end
	local velocity = aim:velocity(character)
	local flat = Vector3.new(velocity.X, 0, velocity.Z)
	for _, ahead in AutoPlayConfig.CATCH_TIMES do
		local point = theirRoot.Position + flat * ahead
		local node = nav:nearestNode(point, AutoPlayConfig.CATCH_RADIUS, 12)
		if node then
			local walk = (nav:worldOf(node) - feet).Magnitude / AutoPlayConfig.WALK_SPEED
			if walk <= ahead + 0.5 then
				return node
			end
		end
	end
	return nav:nearestNode(theirRoot.Position, 12, 12)
end

function AutoPlay.murderer(run: AutoPlayRun, humanoid: Humanoid, root: BasePart): ()
	local round = AutoPlay.round
	local nav = AutoPlay.nav
	if round == nil then
		return
	end
	run.shootAt = nil
	if Weapons.held() ~= "Knife" then
		Weapons.equip("Knife", run.stop)
	end

	local victims: { Player } = {}
	local shooters: { Player } = {}
	for _, player in Players:GetPlayers() do
		if player == LocalPlayer or not round:inRound(player) then
			continue
		end
		local role = round:role(player)
		if role == "Sheriff" or role == "Hero" or round:toolOf(player, "Gun") ~= nil then
			table.insert(shooters, player)
		else
			table.insert(victims, player)
		end
	end
	local pool: { Player } = if #victims > 0 then victims else shooters
	if #pool == 0 then
		AutoPlay.idle(run, "Everyone is down")
		return
	end

	local threats: { AutoPlayThreat } = {}
	if pool ~= shooters then
		for _, shooter in shooters do
			local out = round:holding(shooter, "Gun")
			local threat = AutoPlay.threatOf(
				shooter,
				AutoPlayConfig.SHOOTER_RADIUS,
				if out then AutoPlayConfig.SHOOTER_WEIGHT else AutoPlayConfig.SHOOTER_WEIGHT / 2,
				if out then AutoPlayConfig.SHOOTER_SIGHT else AutoPlayConfig.SHOOTER_SIGHT / 4,
				AutoPlayConfig.SHOOTER_SIGHT_RANGE
			)
			if threat then
				table.insert(threats, threat)
			end
		end
	end
	local danger = AutoPlay.danger(threats)
	AutoPlay.maybeThrow(run, root, pool, shooters)

	local feet = Nav.feetOf(humanoid, root)
	local target: Player? = nil
	local targetNode: NavNode? = nil
	local start = if nav then nav:nodeAt(feet) else nil
	if nav and start then
		local targets: { [number]: Player } = {}
		local any = false
		for _, player in pool do
			local theirHumanoid, theirRoot = Round.body(player)
			if theirHumanoid == nil or theirRoot == nil then
				continue
			end
			local node: NavNode? = nil
			if AutoPlay.noclips(player) then
				node = AutoPlay.catchSpot(player, feet)
			else
				node = nav:nodeAt(Nav.feetOf(theirHumanoid, theirRoot))
					or nav:nearestNode(Nav.feetOf(theirHumanoid, theirRoot), 10, 8)
			end
			if node then
				targets[node.id] = player
				any = true
			end
		end
		if any then
			local reached: NavNode? = nil
			nav:search(start, danger, AutoPlayConfig.CHASE_SEARCH, function(node: NavNode): boolean
				if targets[node.id] then
					reached = node
					return true
				end
				return false
			end, nil, AutoPlayConfig.YIELD_EVERY)
			if reached then
				target = targets[reached.id]
				targetNode = reached
			end
		end
	end
	if target == nil then
		local bestDistance = math.huge
		for _, player in pool do
			local _, theirRoot = Round.body(player)
			if theirRoot then
				local distance = (theirRoot.Position - root.Position).Magnitude
				if distance < bestDistance then
					target = player
					bestDistance = distance
				end
			end
		end
	end
	if target == nil then
		AutoPlay.idle(run, "Looking for players")
		return
	end
	local theirHumanoid, theirRoot = Round.body(target)
	if theirHumanoid == nil or theirRoot == nil then
		return
	end
	if nav and targetNode and AutoPlay.noclips(target) then

		AutoPlay.goTo(
			run,
			feet,
			nav:worldOf(targetNode),
			danger,
			`catch:{target.UserId}`,
			`Cutting off {target.DisplayName}`,
			AutoPlayConfig.CHASE_REPLAN
		)
		return
	end

	local aim = AutoPlay.aim
	local ahead = if aim and target.Character
		then aim:predict(target.Character, "Middle", 0.4)
		else nil
	local goal = (ahead or theirRoot.Position)
		- Vector3.new(0, theirHumanoid.HipHeight + theirRoot.Size.Y / 2, 0)
	AutoPlay.goTo(
		run,
		feet,
		goal,
		danger,
		`victim:{target.UserId}`,
		`Going after {target.DisplayName}`,
		AutoPlayConfig.CHASE_REPLAN
	)
end

function AutoPlay.frame(run: AutoPlayRun): ()
	local round = AutoPlay.round
	local threats = AutoPlay.threats
	local weapons = AutoPlay.weapons
	local walker = run.walker
	if round == nil or threats == nil or weapons == nil then
		return
	end
	local humanoid, root = Walker.body()
	if humanoid == nil or root == nil or not round:inRound(LocalPlayer) then
		walker:lean(nil)
		return
	end
	local saved = AutoPlay.saved()
	local role = round:role(LocalPlayer)

	for _, thrown in round:knivesInFlight() do
		if not run.seenKnives[thrown.object] then
			run.seenKnives[thrown.object] = true
			if (thrown.origin - root.Position).Magnitude <= AutoPlayConfig.OWN_KNIFE then
				run.knifeSpeed = thrown.speed
			end
		end
	end
	for object in run.seenKnives do
		if object.Parent == nil then
			run.seenKnives[object] = nil
		end
	end
	if role == "Murderer" then
		if not saved.asMurderer then
			walker:lean(nil)
			return
		end
		local reach: { BasePart } = {}
		for _, player in Players:GetPlayers() do
			if player ~= LocalPlayer and round:alive(player) then
				local _, theirRoot = Round.body(player)
				if
					theirRoot
					and (theirRoot.Position - root.Position).Magnitude
						<= AutoPlayConfig.STAB_RANGE
				then
					table.insert(reach, theirRoot)
				end
			end
		end
		weapons:strike(reach)
		local lean: Vector3? = nil
		if saved.dodge then
			local shooter = threats:gunOnYou(root)
			if shooter then
				local _, shooterRoot = Round.body(shooter)
				if shooterRoot then
					lean = threats:strafe(root, shooterRoot.Position)
				end
			end
		end
		walker:lean(lean)
		return
	end
	local shooterRole = role == "Sheriff" or role == "Hero" or Weapons.mine("Gun") ~= nil
	local playing = if shooterRole then saved.asSheriff else saved.asInnocent
	if not playing or not saved.dodge then
		walker:lean(nil)
		return
	end
	local dodge = threats:dodge(root, root.AssemblyLinearVelocity)
	local direction = if dodge then dodge.direction else nil
	if dodge and direction then
		if dodge.reason == "knife" then
			if not walker:dodging() then
				walker:dodge(direction, dodge.jump, AutoPlayConfig.DODGE_TIME)
				run.dodges += 1
			end
			return
		end
		walker:lean(direction)
		return
	end
	walker:lean(nil)
end

function AutoPlay.think(run: AutoPlayRun): ()
	local round = AutoPlay.round
	if round == nil then
		return
	end
	local saved = AutoPlay.saved()
	local humanoid, root = Walker.body()
	if humanoid == nil or root == nil or not round:inRound(LocalPlayer) then
		local waiting = if round.map and not round.ended
			then "Waiting - you are out this round"
			else "Waiting for the next round"
		AutoPlay.idle(run, waiting)
		return
	end
	local role = round:role(LocalPlayer)
	if role == "Murderer" then
		if saved.asMurderer then
			AutoPlay.murderer(run, humanoid, root)
		else
			AutoPlay.idle(run, "Murderer - playing it yourself")
		end
		return
	end
	if role == "Sheriff" or role == "Hero" or Weapons.mine("Gun") ~= nil then
		if saved.asSheriff then
			AutoPlay.shooter(
				run,
				humanoid,
				root,
				if role == "Innocent" or role == "" then "Hero" else role
			)
		else
			AutoPlay.idle(run, "Sheriff - playing it yourself")
		end
		return
	end
	if saved.asInnocent then
		AutoPlay.innocent(run, humanoid, root)
	else
		AutoPlay.idle(run, "Innocent - playing it yourself")
	end
end

function AutoPlay.detail(): string
	local round = AutoPlay.round
	local nav = AutoPlay.nav
	if round == nil or nav == nil or round.map == nil or round.ended then
		return "In the lobby"
	end
	local bags: { string } = {}
	for kind, bag in round.bags do
		if bag.max then
			table.insert(bags, `{AutoPlay.spaced(kind)} {bag.count}/{bag.max}`)
		end
	end
	local learned = `{AutoPlay.spaced(round.mapId)} - {plural(#nav.nodes, "spot")} known`
	if #bags > 0 then
		return `{learned} - {table.concat(bags, ", ")}`
	end
	return learned
end

function AutoPlay.loop(run: AutoPlayRun): string
	while not run.stop.stopped do
		local ok, err = tryTraced(AutoPlay.think, run)
		if not ok then
			run.errors += 1
			if run.errors <= 5 then
				AutoPlay.log.warn(`a decision failed: {err}`)
			end
		end
		if run.mode ~= run.shownMode then
			run.shownMode = run.mode
			run.job:set({ phase = run.mode })
			local hooks = AutoPlay.state.hooks
			if hooks then
				if AutoPlay.state.hookProblem ~= nil then
					hooks.say(
						`{run.mode} - no shooting or throwing (rejoin to fix)`,
						Ui.palette.warn
					)
				else
					hooks.say(run.mode, nil)
				end
			end
		end
		run.job:set({ detail = AutoPlay.detail() })
		pause(AutoPlayConfig.THINK_EVERY, run.stop)
	end
	local seconds = math.floor(os.clock() - run.startedAt)
	local time = if seconds >= 60 then `{seconds // 60}m {seconds % 60}s` else `{seconds}s`
	local dodges = plural(run.dodges, "dodge")
	local shots = plural(run.shots, "shot")
	local throws = plural(run.throws, "throw")
	return `Played {time}: {dodges}, {shots}, {throws}`
end

function AutoPlay.aimer(kind: string): CFrame?
	local run = AutoPlay.state.run
	local aim = AutoPlay.aim
	if run == nil or aim == nil then
		return nil
	end
	if kind == "Gun" then
		local target = run.shootAt
		local point = if target then AutoPlay.shotPoint(target) else nil
		return if point then CFrame.new(point) else nil
	end
	if kind == "Knife" then
		local target = run.throwAt
		local character = if target then target.Character else nil
		local _, tool = Weapons.held()
		local handle = if tool then tool:FindFirstChild("Handle") else nil
		if character == nil or handle == nil or not handle:IsA("BasePart") then
			return nil
		end
		local saved = AutoPlay.saved()
		aim.lead = 1
		local meet =
			aim:intercept(handle.Position, run.knifeSpeed, character, saved.part, Aim.shotDelay())
		if meet and Aim.clear(handle.Position, meet, character) then
			return CFrame.new(meet)
		end
		local _, now = Aim.partOf(character, saved.part)
		return if now then CFrame.new(now) else nil
	end
	return nil
end

function AutoPlay.start(hooks: AutoPlayHooks): string?
	local state = AutoPlay.state
	local weapons = AutoPlay.weapons
	if state.destroyed then
		return "This page was replaced - use the new one"
	end
	if state.run ~= nil then
		return "Already playing - press Stop first"
	end
	if weapons == nil then
		return "Still starting - try again in a moment"
	end
	local token, holder = Jobs.claim(AutoPlayConfig.PAGE)
	if token == nil then
		return `Busy: {holder} is running - press its Stop first`
	end
	local hooked, problem = weapons:install()
	state.hookProblem = if hooked then nil else (problem or "missing")
	if hooked == nil then
		AutoPlay.log.warn(
			`could not take over aiming ({problem}): it plays without shooting or throwing`
		)
	end
	local stop: StopToken = { stopped = false }
	local job = hooks.page:task(AutoPlayConfig.PAGE, {
		total = 0,
		onStop = function()
			stop.stopped = true
		end,
	})
	local walker = newWalker()
	local run: AutoPlayRun = {
		stop = stop,
		job = job,
		walker = walker,
		mode = "Starting",
		shownMode = "",
		goalKey = nil,
		goalAt = nil,
		routeAt = 0,
		route = nil,
		pathfinderUntil = 0,
		coinTarget = nil,
		shootAt = nil,
		throwAt = nil,
		thrownAt = 0,
		knifeSpeed = AutoPlayConfig.KNIFE_SPEED,
		shots = 0,
		throws = 0,
		dodges = 0,
		halted = false,
		startedAt = os.clock(),
		seenKnives = {},
		errors = 0,
	}
	state.run = run
	state.hooks = hooks
	Weapons.setAimer(AutoPlayConfig.PAGE, AutoPlayConfig.PRIORITY, AutoPlay.aimer)
	local antiIdle = AutoPlay.antiIdle
	if antiIdle then
		antiIdle:start()
	end
	walker:start()
	local frame = RunService.Heartbeat:Connect(function()
		local ok, err = tryTraced(AutoPlay.frame, run)
		if not ok then
			warnOnce("autoplay.frame", `{AutoPlayConfig.LOG_PREFIX} {err}`)
		end
	end)
	task.spawn(function()
		Jobs.adopt(token, coroutine.running())
		local ok, result = tryTraced(AutoPlay.loop, run)
		frame:Disconnect()
		walker:Destroy()
		Weapons.clearAimer(AutoPlayConfig.PAGE, AutoPlay.aimer)
		if antiIdle then
			antiIdle:stop()
		end
		Jobs.release(token)
		local summary = if ok then tostring(result) else "Stopped by an error - see F9"
		if not ok then
			AutoPlay.log.warn(`run failed: {result}`)
		end
		job:finish(summary, ok)
		if state.run == run then
			state.run = nil
		end
		hooks.finished(summary, ok)
	end)
	return nil
end

function AutoPlay.stop(): boolean
	local run = AutoPlay.state.run
	if run == nil then
		return false
	end
	run.stop.stopped = true
	return true
end

function AutoPlay.learnStep(): ()
	local round = AutoPlay.round
	local nav = AutoPlay.nav
	if round == nil or nav == nil then
		return
	end
	local saved = AutoPlay.saved()
	nav.learn = saved.learn
	local map = if round.ended then nil else round.map
	nav:setMap(map, if map then round.mapId else nil)
	local learn = AutoPlay.learnState
	local now = os.clock()
	if now - learn.lastAt < AutoPlayConfig.LEARN_EVERY then
		return
	end
	learn.lastAt = now
	if map == nil or not saved.learn then
		table.clear(learn.alive)
		table.clear(learn.coins)
		return
	end

	local humanoid, root = Walker.body()
	if humanoid and root and humanoid.FloorMaterial ~= Enum.Material.Air then
		nav:noteSelf(Nav.feetOf(humanoid, root))
	end
	for _, coin in round:coins() do
		if not learn.coins[coin.part] then
			learn.coins[coin.part] = true
			nav:noteCoin(coin.part.Position)
		end
	end
	for part in learn.coins do
		if part.Parent == nil then
			learn.coins[part] = nil
		end
	end

	for _, player in Players:GetPlayers() do
		local _, theirRoot = Round.body(player)
		if round:dead(player) then
			local last = learn.alive[player]
			if last then
				learn.alive[player] = nil
				nav:noteDeath(last)
			end
		elseif theirRoot and round:inRound(player) then
			learn.alive[player] = theirRoot.Position
		end
	end
	for player in learn.alive do
		if player.Parent == nil then
			learn.alive[player] = nil
		end
	end
end

function AutoPlay.paint(draw: OverlayDraw): ()
	local state = AutoPlay.state
	local nav = AutoPlay.nav
	if state.destroyed or nav == nil then
		return
	end
	local root = rootPart()
	if state.showSpots and root then
		local range = AutoPlayConfig.SPOTS_RANGE
		for _, node in nav.nodes do
			local at = nav:worldOf(node)
			if (at - root.Position).Magnitude > range then
				continue
			end
			local screen, visible = Aim.toScreen(at)
			if visible then
				local proven = bit32.band(node.flags, NavConfig.SEEN) ~= 0
				local ladder = bit32.band(node.flags, NavConfig.LADDER_END) ~= 0
				local color = if ladder
					then Ui.palette.warn
					elseif proven then Ui.palette.good
					else Ui.palette.subtext
				draw:rect(
					screen.X - 2,
					screen.Y - 2,
					4,
					4,
					color,
					if node.deaths > 0 then 1 else 0.7
				)
			end
		end
	end
	local run = state.run
	local route = if run then run.route else nil
	if state.showRoute and run and route and run.walker.walking then
		for index = math.max(run.walker.index - 1, 1), #route - 1 do
			local a, aOn = Aim.toScreen(route[index].at)
			local b, bOn = Aim.toScreen(route[index + 1].at)
			if aOn and bOn then
				local color = if route[index + 1].ladder
					then Ui.palette.bad
					else Ui.palette.warn
				draw:line(a.X, a.Y, b.X, b.Y, color, 0.9, 2)
			end
		end
	end
end

function AutoPlay.build(host: CornyHost): VeyraPage
	local palette = Ui.palette

	local page = Ui.page(host, AutoPlayConfig.PAGE)
	local state = AutoPlay.state
	state.destroyed = false
	local settings = newSettings(
		Game.files,
		AutoPlayConfig.SAVE_FILE,
		AutoPlay.defaults(),
		AutoPlay.validate,
		AutoPlay.log
	)
	settings:load()
	AutoPlay.settings = settings
	local saved = settings.data :: AutoPlaySaved
	if not ExecutorFunctions.has("firetouchinterest") then
		saved.asMurderer = false
	end
	local round = newRound(AutoPlay.log)
	local cheaters = newCheaters(round)
	local aim = newAim()
	local weapons = newWeapons(AutoPlay.log)
	local threats = newThreats(round, aim)
	local nav = newNav(Game.files, AutoPlay.log)
	local antiIdle = newAntiIdle()
	AutoPlay.round = round
	AutoPlay.cheaters = cheaters
	AutoPlay.aim = aim
	AutoPlay.weapons = weapons
	AutoPlay.threats = threats
	AutoPlay.nav = nav
	AutoPlay.antiIdle = antiIdle
	AutoPlay.learnState = { lastAt = 0, alive = {}, coins = {} }
	nav.learn = saved.learn

	nav.trust = function(player: Player): boolean
		return player == LocalPlayer or not cheaters:flagged(player)
	end
	for _, step in
		{
			function()
				round:start()
			end,
			function()
				cheaters:start()
			end,
			function()
				aim:start()
			end,
			function()
				threats:start()
			end,
			function()
				nav:start()
			end,
			function()
				weapons:start()
			end,
		}
	do
		local ok, problem = try(step)
		if not ok then
			AutoPlay.log.warn(`could not start a part of the page: {problem}`)
		end
	end

	local section = Ui.section(page, "Controls")

	local runButton = section:button("Start Auto Play", nil, {
		color = palette.good,
		description = "Plays every round as the roles picked below.",
		key = if saved.key ~= "" then AutoPlay.keyCode(saved.key) else nil,
		onKey = function(key: Enum.KeyCode?)
			saved.key = if key then key.Name else ""
			settings:save()
		end,
	})
	local statusLabel = section:label("Ready.")

	local function refresh(): ()
		local running = state.run ~= nil
		runButton:setText(if running then "Stop Auto Play" else "Start Auto Play")
		runButton:setColor(if running then palette.bad else palette.good)
	end
	local hooks: AutoPlayHooks = {
		page = page,
		say = function(text: string, color: Color3?): ()
			Ui.set(statusLabel, text, color or palette.subtext)
		end,
		finished = function(summary: string, finishedOk: boolean): ()
			page:status(AutoPlayConfig.STATUS_ID, nil)
			if state.destroyed then
				return
			end
			Ui.set(statusLabel, summary, if finishedOk then palette.good else palette.bad)
			refresh()
		end,
	}
	local function startRun(): ()
		page:status(AutoPlayConfig.STATUS_ID, "Auto Play on", palette.good)
		local reason = AutoPlay.start(hooks)
		if reason then
			page:status(AutoPlayConfig.STATUS_ID, nil)
			Ui.flash(runButton)
			Ui.set(statusLabel, reason, palette.warn)
			return
		end
		refresh()
	end
	Ui.onChange(runButton, function(): ()
		if state.run == nil then
			startRun()
		elseif AutoPlay.stop() then
			Ui.set(statusLabel, "Stopping...", palette.subtext)
		end
	end)

	local function toggle(text: string, key: string, description: string?): VeyraControl
		return section:toggle(text, (saved :: any)[key] == true, function(on: boolean)
			(saved :: any)[key] = on
			settings:save()
		end, { description = description })
	end
	section = Ui.section(page, "Roles")
	Ui.missingNote(section, { "hookfunction", "filtergc" }, "Auto Play won't shoot or throw.")
	toggle("Innocent", "asInnocent")
	toggle("Sheriff and hero", "asSheriff")
	section:toggle("Murderer", saved.asMurderer, function(on: boolean)
		saved.asMurderer = on
		settings:save()
	end, { requires = "firetouchinterest" })

	section = Ui.section(page, "Innocent and Sheriff")
	toggle("Collect coins", "coins")
	toggle("Pick up the dropped gun", "pickGun", "Picks it up once your coin bag is full.")
	toggle("Shoot whenever he is in sight", "autoShoot")
	toggle("Hunt the murderer", "hunt", "Goes after him once your coin bag is full. A hero goes at once.")
	toggle("Shoot back when close", "cornered")
	toggle("Dodge thrown knives", "dodge")

	section = Ui.section(page, "Murderer")
	toggle("Throw the knife", "throw", "Throws at runners, cheaters and players out of reach.")
	local partChoices: { { text: string, value: string } } = {}
	for _, choice in AimConfig.PART_CHOICES do
		table.insert(partChoices, { text = choice[2], value = choice[1] })
	end
	section:dropdown("Aim at", partChoices, saved.part, function(value: any)
		saved.part = tostring(value)
		settings:save()
	end)

	section = Ui.section(page, "Maps")
	toggle("Learn maps", "learn")
	local mapLabel = section:label("No map yet")

	local lastLabel = 0
	page:track(RunService.Heartbeat:Connect(function()
		local okLearn, err = tryTraced(AutoPlay.learnStep)
		if not okLearn then
			warnOnce("autoplay.learn", `{AutoPlayConfig.LOG_PREFIX} {err}`)
		end
		local now = os.clock()
		if now - lastLabel >= 1 then
			lastLabel = now
			if nav.mapId and round.map and not round.ended then
				local ladders = if nav.ladders > 0 then `, {plural(nav.ladders, "ladder")}` else ""
				Ui.set(
					mapLabel,
					`{AutoPlay.spaced(nav.mapId)}: {plural(#nav.nodes, "spot")} known{ladders}, `
						.. `{plural(nav.rounds, "round")} played`,
					palette.subtext
				)
			else
				Ui.set(mapLabel, "In the lobby", palette.subtext)
			end
		end
	end))
	page:track(Ui.overlay(page, AutoPlay.paint, { animate = true }))

	page:onDestroy(function(): ()
		state.destroyed = true
		AutoPlay.stop()
		page:status(AutoPlayConfig.STATUS_ID, nil)
		settings:flush()
		nav:Destroy()
		threats:Destroy()
		weapons:Destroy()
		aim:Destroy()
		cheaters:Destroy()
		round:Destroy()
		antiIdle:Destroy()
		if AutoPlay.round == round then
			AutoPlay.round = nil
			AutoPlay.cheaters = nil
			AutoPlay.nav = nil
			AutoPlay.threats = nil
			AutoPlay.aim = nil
			AutoPlay.weapons = nil
			AutoPlay.antiIdle = nil
		end
	end)

	refresh()
	return page
end

function AutoPlay.describe(): string
	local state = AutoPlay.state
	local round = AutoPlay.round
	local nav = AutoPlay.nav
	local threats = AutoPlay.threats
	local cheaters = AutoPlay.cheaters
	local run = state.run
	local lines: { string } = {}
	table.insert(lines, `running: {run ~= nil}, hook problem: {state.hookProblem or "none"}`)
	if run then
		local walker = run.walker
		table.insert(
			lines,
			`mode: {run.mode}, goal: {run.goalKey or "none"}, walking: {walker.walking} `
				.. `(point {walker.index} of {#walker.points}), climbing: {walker.climbing}, jumps: {walker.jumps}, `
				.. `side steps: {walker.unsticks}, pathfinder first: {os.clock() < run.pathfinderUntil}`
		)
		table.insert(
			lines,
			`dodges: {run.dodges}, shots: {run.shots}, throws: {run.throws}, knife speed: {run.knifeSpeed}, `
				.. `reload learned: {format2(Weapons.reloadTime())} s, errors: {run.errors}`
		)
	end
	if round then
		table.insert(
			lines,
			`my role: {round:role(LocalPlayer)}, in round: {round:inRound(LocalPlayer)}, bags full: {round:bagsFull()}`
		)
		local murderer = round:murderer()
		table.insert(lines, `murderer: {if murderer then murderer.Name else "none"}`)
	end
	if cheaters then
		local names: { string } = {}
		for _, player in cheaters:list() do
			table.insert(names, `{player.Name} ({table.concat(cheaters:reasons(player), ", ")})`)
		end
		table.insert(lines, `cheaters: {if #names > 0 then table.concat(names, "; ") else "none"}`)
	end
	if threats then
		local charge = threats.charge
		table.insert(
			lines,
			`charge: {if charge then charge.thrower.Name else "none"}, dodges seen: {threats.dodges}`
		)
	end
	if nav then
		local proven = 0
		local links = 0
		for _, node in nav.nodes do
			if bit32.band(node.flags, NavConfig.SEEN) ~= 0 then
				proven += 1
			end
			for _ in node.links do
				links += 1
			end
		end
		table.insert(
			lines,
			`map: {nav.mapId or "none"}, spots: {#nav.nodes} ({proven} stood on), steps: {links}, `
				.. `ladders: {nav.ladders}, probed: {nav.probes}, rounds: {nav.rounds}, learn: {nav.learn}`
		)
	end
	return table.concat(lines, "\n")
end

function AutoPlay.buildTests(page: VeyraPage): ()
	local state = AutoPlay.state
	local tests = Ui.section(Ui.section(page):submenu("Test"))
	tests:toggle("Show learned spots near you", false, function(on: boolean)
		state.showSpots = on
	end)
	tests:toggle("Show the route", false, function(on: boolean)
		state.showRoute = on
	end)
	tests:button("Save the map now", function(): ()
		local nav = AutoPlay.nav
		if nav then
			nav.dirty = true
			nav:save()
		end
	end)
	tests:button("Print state to F9", function(): ()
		AutoPlay.log.info("\n" .. AutoPlay.describe())
	end)
	tests:button("Dump state to a file", function(): ()
		local ok, err = Game.files:write(AutoPlayConfig.DEBUG_FILE, AutoPlay.describe() .. "\n")
		if ok then
			AutoPlay.log.info(
				`wrote {Game.files:path(AutoPlayConfig.DEBUG_FILE)} in Volt's workspace`
			)
		else
			AutoPlay.log.warn(`could not write {err}`)
		end
	end)
end

local function BootstrapRun(): ()
	type CornyFeatureBuilder = {
		name: string,
		page: string,
		prefix: string,
		folder: string?,
		sections: boolean?,
		needs: { string },

		unavailable: ((host: CornyHost, name: string, missing: { string }) -> ())?,
		build: (host: CornyHost) -> any,
		buildTests: ((page: any) -> ())?,
	}

	type CornyMenuPage = VeyraPage
	type CornyMenuTaskOptions = VeyraTaskOptions
	type CornyMenuTask = VeyraTask
	local builders: { CornyFeatureBuilder } = {
		{ name = "AutoPlay", page = "Auto Play", prefix = "[AutoPlay]", needs = {  }, build = AutoPlay.build, buildTests = AutoPlay.buildTests },
	}

	type BootstrapUsageError = { where: string, message: string, count: number }
	type BootstrapUsageReady = { ms: number?, pages: number, loaded: number }
	local BootstrapUsage = {
		config = table.freeze({
			VERSION = 2,
			KEY = "CornyUsage",
			SESSION_KEY = "CornySession",
			PATH = "/api/v1/events",
			RUN_GAP = 2,
			MESSAGE_MAX = 200,
			KINDS = 10,
			BEAT = 900,
			BEAT_MIN = 60,
			BEAT_MAX = 86400,

			PACE_MARGIN = 15,
			FLUSH_AFTER = 60,
			TOKEN_PATTERN = "^[%w%-_%.]+$",
			TOKEN_MAX = 4096,
		}),
		on = false,
		stopped = false,
		token = "",
		site = "",
		beat = 900,
		started = nil :: number?,
		lastSent = nil :: number?,
		withServer = true,
		features = {} :: { [string]: string },
		prefixes = {} :: { [string]: string },
		runs = {} :: { [string]: number },
		lastRun = {} :: { [string]: number },
		errors = {} :: { [string]: BootstrapUsageError },
		order = {} :: { BootstrapUsageError },
		expect = {} :: { [string]: boolean },
		readyData = nil :: BootstrapUsageReady?,
		names = {} :: { [string]: boolean },
		ids = {} :: { [string]: boolean },
		live = 0,
		connections = {} :: { RBXScriptConnection },
		beatThread = nil :: thread?,
		handle = nil :: { version: number, stop: () -> () }?,

		api = nil :: (() -> (string, string))?,
	}

	function BootstrapUsage.safely(step: (...any) -> ...any, ...: any): ()
		local ok, problem = try(step, ...)
		if not ok then
			log(`the usage reporter skipped a step: {problem}`)
		end
	end

	function BootstrapUsage.start(builders: { CornyFeatureBuilder }): ()
		local config = BootstrapUsage.config
		local genv = getgenv()
		local old = genv[config.KEY]
		if type(old) == "table" and type(old.stop) == "function" then
			local stopped, problem = try(old.stop)
			if not stopped then
				log(`the earlier usage reporter did not stop cleanly: {problem}`)
			end
		end
		genv[config.KEY] = nil
		local session = genv[config.SESSION_KEY]
		genv[config.SESSION_KEY] = nil
		if
			type(session) ~= "table"
			or type(session.token) ~= "string"
			or #session.token > config.TOKEN_MAX
			or not string.match(session.token, config.TOKEN_PATTERN)
			or type(session.site) ~= "string"
			or not string.match(session.site, "^https://[%w%-%.]+$")
			or session.game ~= GameConfig.KEY
		then
			return
		end
		BootstrapUsage.on = true
		BootstrapUsage.token = session.token
		BootstrapUsage.site = session.site
		local api = function(): (string, string)
			return BootstrapUsage.token, BootstrapUsage.site
		end
		BootstrapUsage.api = api
		CornyHost.apiSession = api
		local beat = if type(session.beat) == "number" and session.beat == session.beat
			then session.beat
			else config.BEAT
		BootstrapUsage.beat = math.clamp(beat, config.BEAT_MIN, config.BEAT_MAX)
		BootstrapUsage.started = if type(session.started) == "number" then session.started else nil
		for _, builder in builders do
			BootstrapUsage.features[builder.page] = builder.name
			BootstrapUsage.prefixes[builder.prefix] = builder.name
		end
		local handle = {
			version = config.VERSION,
			stop = function(): ()
				BootstrapUsage.stop("unload")
			end,
		}
		BootstrapUsage.handle = handle
		genv[config.KEY] = handle
		for _, player in Players:GetPlayers() do
			BootstrapUsage.remember(player)
		end
		table.insert(
			BootstrapUsage.connections,
			Players.PlayerAdded:Connect(function(player: Player): ()
				BootstrapUsage.safely(BootstrapUsage.remember, player)
			end)
		)
		local logService = game:GetService("LogService")
		table.insert(
			BootstrapUsage.connections,
			logService.MessageOut:Connect(function(text: string, kind: Enum.MessageType): ()

				local heard, problem = try(BootstrapUsage.heard, text, kind)
				if not heard then
					log(`the usage reporter stopped reading the console: {problem}`)
					BootstrapUsage.stop(nil)
				end
			end)
		)
		table.insert(
			BootstrapUsage.connections,
			LocalPlayer.OnTeleport:Connect(function(state: Enum.TeleportState): ()
				if state == Enum.TeleportState.Started then
					BootstrapUsage.send("teleport")
				end
			end)
		)
	end

	function BootstrapUsage.remember(player: Player): ()
		for _, name in { player.Name, player.DisplayName } do
			if name ~= "" then
				BootstrapUsage.names[name] = true
			end
		end
		BootstrapUsage.ids[tostring(player.UserId)] = true
	end

	function BootstrapUsage.wrapJobs(jobs: any): ()
		if not BootstrapUsage.on then
			return
		end
		local claim = jobs.claim
		if type(claim) ~= "function" then
			return
		end
		local wrapped, problem = try(function(): ()
			jobs.claim = function(name: any, ...: any): ...any
				local token, holder = claim(name, ...)
				local feature = if type(name) == "string" then BootstrapUsage.features[name] else nil
				if token ~= nil and feature ~= nil then
					BootstrapUsage.count(feature)
				end
				return token, holder
			end
		end)
		if not wrapped then
			log(`jobs are not counted: {problem}`)
		end
	end

	function BootstrapUsage.page(builder: CornyFeatureBuilder, page: CornyMenuPage): ()
		if not BootstrapUsage.on or BootstrapUsage.stopped then
			return
		end
		local name = builder.name
		local original = page.task
		local wrapped, problem = try(function(): ()
			page.task = function(
				self: CornyMenuPage,
				title: string,
				opts: CornyMenuTaskOptions?
			): CornyMenuTask
				BootstrapUsage.count(name)
				return original(self, title, opts)
			end
		end)
		if not wrapped then
			log(`runs of the {name} page are not counted: {problem}`)
		end
		BootstrapUsage.live += 1
		page:onDestroy(function(): ()
			if BootstrapUsage.prefixes[builder.prefix] == name then
				BootstrapUsage.prefixes[builder.prefix] = nil
			end
			BootstrapUsage.live -= 1
			if BootstrapUsage.live <= 0 then
				BootstrapUsage.stop("unload")
			end
		end)
	end

	function BootstrapUsage.failed(name: string, message: string): ()
		if not BootstrapUsage.on then
			return
		end
		local line = string.match(`{CoreConfig.LOG_PREFIX} {message}`, "^[^\n]*") or ""
		BootstrapUsage.expect[line] = true
		BootstrapUsage.note(name, message)
	end

	function BootstrapUsage.ready(loaded: number, total: number): ()
		if not BootstrapUsage.on or BootstrapUsage.stopped then
			return
		end
		local started = BootstrapUsage.started
		BootstrapUsage.readyData = {
			ms = if started then math.max(0, math.floor((os.clock() - started) * 1000 + 0.5)) else nil,
			pages = total,
			loaded = loaded,
		}
		BootstrapUsage.send("ready")
		if loaded == 0 then
			BootstrapUsage.stop(nil)
		end
	end

	function BootstrapUsage.waiting(): boolean
		return BootstrapUsage.readyData ~= nil
			or next(BootstrapUsage.runs) ~= nil
			or #BootstrapUsage.order > 0
	end

	function BootstrapUsage.schedule(): ()
		if not BootstrapUsage.on or BootstrapUsage.stopped then
			return
		end
		local config = BootstrapUsage.config
		local old = BootstrapUsage.beatThread
		BootstrapUsage.beatThread = nil
		if old ~= nil and old ~= coroutine.running() then
			pcall(task.cancel, old)
		end
		local now = os.clock()
		local last = BootstrapUsage.lastSent or now
		local wait = math.max(1, last + BootstrapUsage.beat - now)
		if BootstrapUsage.waiting() then
			local paced = last + BootstrapUsage.beat / 2 + config.PACE_MARGIN - now
			wait = math.max(paced, config.FLUSH_AFTER)
		end

		local reporter: any = BootstrapUsage
		BootstrapUsage.beatThread = task.delay(wait, function(): ()
			BootstrapUsage.beatThread = nil
			if not BootstrapUsage.stopped then
				reporter.send("beat")
			end
		end)
	end

	function BootstrapUsage.count(feature: string): ()
		if BootstrapUsage.stopped then
			return
		end
		local now = os.clock()
		local last = BootstrapUsage.lastRun[feature]
		if last ~= nil and now - last < BootstrapUsage.config.RUN_GAP then
			return
		end
		local early = not BootstrapUsage.waiting()
		BootstrapUsage.lastRun[feature] = now
		BootstrapUsage.runs[feature] = (BootstrapUsage.runs[feature] or 0) + 1
		if early then
			BootstrapUsage.schedule()
		end
	end

	function BootstrapUsage.heard(text: string, kind: Enum.MessageType): ()
		if BootstrapUsage.stopped then
			return
		end
		local line = string.match(text, "^[^\n]*") or ""
		if kind == Enum.MessageType.MessageWarning then
			local prefix, rest = string.match(line, "^(%[[%w_]+%])%s*(.*)$")
			if prefix == nil or rest == nil then
				return
			end
			local where = if prefix == CoreConfig.LOG_PREFIX
				then "Corny"
				else BootstrapUsage.prefixes[prefix]
			if where == nil then
				return
			end
			if BootstrapUsage.expect[line] then
				BootstrapUsage.expect[line] = nil
				return
			end
			BootstrapUsage.note(where, rest)
		elseif kind == Enum.MessageType.MessageError then
			local ours = string.match(line, "^Corny:%d+:")
				or string.match(line, '^%[string "Corny"%]:%d+:')
			if ours then
				BootstrapUsage.note("Corny", line)
			end
		end
	end

	function BootstrapUsage.scrub(text: string): string
		local out = string.match(text, "^[^\n]*") or ""
		for _, player in Players:GetPlayers() do
			BootstrapUsage.remember(player)
		end
		local names: { string } = {}
		for name in BootstrapUsage.names do
			table.insert(names, name)
		end
		table.sort(names, function(a: string, b: string): boolean
			return #a > #b
		end)
		for _, name in names do
			local escaped = string.gsub(name, "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
			if string.match(name, "^[%w_]+$") then
				out = string.gsub(out, `%f[%w_]{escaped}%f[^%w_]`, "<player>")
			else
				out = string.gsub(out, escaped, "<player>")
			end
		end
		for id in BootstrapUsage.ids do
			local escaped = string.gsub(id, "%-", "%%-")
			out = string.gsub(out, `%f[%d]{escaped}%f[%D]`, "#")
		end
		out = string.gsub(out, "(%a:[\\/][Uu][Ss][Ee][Rr][Ss][\\/])[^\\/%s]+", "%1<user>")
		out = string.gsub(out, "%d%d%d%d%d%d+", "#")
		out = string.gsub(out, "%c", " ")
		out = string.gsub(out, "[\128-\255]", "?")
		out = string.match(out, "^%s*(.-)%s*$") or ""
		return string.sub(out, 1, BootstrapUsage.config.MESSAGE_MAX)
	end

	function BootstrapUsage.note(where: string, text: string): ()
		local message = BootstrapUsage.scrub(text)
		if message == "" then
			return
		end
		BootstrapUsage.addError(where, message, 1)
	end

	function BootstrapUsage.addError(where: string, message: string, count: number): ()
		local key = `{where}\n{message}`
		local known = BootstrapUsage.errors[key]
		if known ~= nil then
			known.count += count
			return
		end
		if #BootstrapUsage.order >= BootstrapUsage.config.KINDS then
			return
		end
		local early = not BootstrapUsage.waiting()
		local entry: BootstrapUsageError = { where = where, message = message, count = count }
		BootstrapUsage.errors[key] = entry
		table.insert(BootstrapUsage.order, entry)
		if early then
			BootstrapUsage.schedule()
		end
	end

	function BootstrapUsage.send(reason: string): ()
		if not BootstrapUsage.on then
			return
		end
		local batch: { [string]: any } = { session = BootstrapUsage.token, reason = reason }
		if reason ~= "ready" and BootstrapUsage.withServer then
			local counted, players = try(function(): number
				return #Players:GetPlayers()
			end)
			if counted and type(players) == "number" then
				batch.server = { players = players }
			end
		end
		local ready = BootstrapUsage.readyData
		if ready ~= nil then
			batch.ready = ready
			BootstrapUsage.readyData = nil
		end
		if next(BootstrapUsage.runs) ~= nil then
			batch.runs = BootstrapUsage.runs
			BootstrapUsage.runs = {}
		end
		if #BootstrapUsage.order > 0 then
			local list: { BootstrapUsageError } = {}
			for _, entry in BootstrapUsage.order do
				table.insert(
					list,
					{ where = entry.where, message = entry.message, count = entry.count }
				)
			end
			batch.errors = list
			BootstrapUsage.order = {}
			BootstrapUsage.errors = {}
		end
		BootstrapUsage.lastSent = os.clock()
		BootstrapUsage.schedule()
		local reporter: any = BootstrapUsage
		task.spawn(reporter.post, batch)
	end

	function BootstrapUsage.restore(batch: { [string]: any }): ()
		if BootstrapUsage.stopped then
			return
		end
		if type(batch.ready) == "table" and BootstrapUsage.readyData == nil then
			BootstrapUsage.readyData = batch.ready
		end
		if type(batch.runs) == "table" then
			for feature, count in batch.runs do
				BootstrapUsage.runs[feature] = (BootstrapUsage.runs[feature] or 0) + count
			end
		end
		if type(batch.errors) == "table" then
			for _, entry in batch.errors do
				BootstrapUsage.addError(entry.where, entry.message, entry.count)
			end
		end
		BootstrapUsage.schedule()
	end

	function BootstrapUsage.post(batch: { [string]: any }): ()
		local config = BootstrapUsage.config

		local identity: any = setthreadidentity
		if type(identity) == "function" then
			pcall(identity, 8)
		end
		if type(request) ~= "function" then
			log(`usage report not sent ({batch.reason}): this executor has no request function`)
			return
		end
		local encoded, body = try(HttpService.JSONEncode, HttpService, batch)
		if not encoded then
			log(`usage report not sent ({batch.reason}): {body}`)
			return
		end
		local ok, response = try(function(): any
			return request({
				Url = `{BootstrapUsage.site}{config.PATH}`,
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = body,
			})
		end)
		if type(identity) == "function" then
			pcall(identity, 8)
		end
		if not ok or type(response) ~= "table" then
			log(`usage report not sent ({batch.reason}), kept for the next one: {response}`)
			BootstrapUsage.restore(batch)
			return
		end
		local status = tonumber(response.StatusCode) or 0
		local text = if type(response.Body) == "string" then response.Body else ""
		local decoded, reply = try(HttpService.JSONDecode, HttpService, text)
		if decoded and type(reply) == "table" and reply.ok == true then
			local beat = reply.beat
			if type(beat) == "number" and beat == beat then
				BootstrapUsage.beat = math.clamp(beat, config.BEAT_MIN, config.BEAT_MAX)
			end
			local fresh = reply.session
			if
				type(fresh) == "string"
				and #fresh <= config.TOKEN_MAX
				and string.match(fresh, config.TOKEN_PATTERN)
			then
				BootstrapUsage.token = fresh
			end
			return
		end
		if status == 401 then
			log(`usage reports stopped: the session is no longer valid (HTTP 401)`)

			local api = BootstrapUsage.api
			if api ~= nil and rawequal(CornyHost.apiSession, api) then
				CornyHost.apiSession = nil
			end
			BootstrapUsage.stop(nil)
			return
		end
		if status == 400 and batch.server ~= nil and BootstrapUsage.withServer then
			log(`usage report refused with the server's size: sending without it from now on`)
			BootstrapUsage.withServer = false
			BootstrapUsage.restore(batch)
			return
		end
		if status == 400 then
			log(`usage report not taken ({batch.reason}): HTTP 400`)
			return
		end
		log(`usage report not taken ({batch.reason}), kept for the next one: HTTP {status}`)
		BootstrapUsage.restore(batch)
	end

	function BootstrapUsage.stop(reason: string?): ()
		if BootstrapUsage.stopped then
			return
		end
		if BootstrapUsage.on and reason ~= nil then
			BootstrapUsage.send(reason)
		end
		BootstrapUsage.stopped = true
		for _, connection in BootstrapUsage.connections do
			connection:Disconnect()
		end
		table.clear(BootstrapUsage.connections)
		local beat = BootstrapUsage.beatThread
		BootstrapUsage.beatThread = nil
		if beat ~= nil and beat ~= coroutine.running() then
			pcall(task.cancel, beat)
		end
		local genv = getgenv()
		local handle = BootstrapUsage.handle
		if handle ~= nil and rawequal(genv[BootstrapUsage.config.KEY], handle) then
			genv[BootstrapUsage.config.KEY] = nil
		end
	end
	local genv = getgenv()

	for _, key in { "CornyScript", "CornyV2" } do
		local previous = genv[key]
		if type(previous) == "table" and type(previous.destroy) == "function" then
			local ok, err = try(previous.destroy)
			if not ok then
				logWarn(`{key} did not unload cleanly: {err}`)
			end
		end
	end
	local dev = genv.CornyDev == true

	local older: any = genv.CornyMenu
	if type(older) == "table" and older.aleur ~= true and type(older.menu) == "table" and not older.menu.destroyed then
		local oldMenu: any = older.menu
		local unloaded, problem = pcall(function(): any
			return oldMenu:Destroy()
		end)
		if not unloaded then
			warn(`[CornyMenu] could not unload the older menu (two may show): {problem}`)
		end
	end

	local handed: any = genv.CornySession
	if type(handed) ~= "table" or handed.game ~= GameConfig.KEY then
		handed = nil
	end
	local version = if handed ~= nil and type(handed.version) == "string" then handed.version else ""
	if string.match(version, "^%d+%.%d+%.%d+$") then
		version = `v{version}`
	end
	local subtitle = if version ~= "" then `{GameConfig.NAME} Beta {version}` else `{GameConfig.NAME} Beta`

	local host = CornyHost.get({
		title = "Corny",
		subtitle = subtitle,
		folder = Game.files:path("veyra"),
	})
	local window = host.window
	window:setTitle("Corny", subtitle)
	local profile: any = if handed ~= nil then handed.profile else nil
	if type(profile) == "table" and type(profile.name) == "string" and profile.name ~= "" then
		local shown, problem = try(function(): ()
			window:setProfile({
				name = profile.name,
				picture = if type(profile.picture) == "string" then profile.picture else nil,
				endsAt = if type(profile.endsAt) == "number" then profile.endsAt else nil,
			})
		end)
		if not shown then
			logWarn(`the profile could not be shown: {problem}`)
		end
	elseif handed == nil then
		window:setProfile(nil)
	end

	local menu = {
		destroyed = host:isDestroyed(),
		open = function(_self: any): ()
			window:open()
		end,
		close = function(_self: any): ()
			window:close()
		end,
		toggle = function(_self: any): ()
			window:toggle()
		end,
		isOpen = function(_self: any): boolean
			return window:isOpen()
		end,
		getKeys = function(_self: any, action: string): { string }
			if action ~= "toggle" then
				return {}
			end
			local key = window:getKey()
			return if key ~= nil then { key.Name } else {}
		end,
		notify = function(_self: any, text: string, opts: any): ()
			Ui.notify(window, text, opts)
		end,
		Destroy = function(_self: any): ()
			host:Destroy()
		end,
	}
	local entry = { version = 10, menu = menu, aleur = true }
	genv.CornyMenu = entry
	window:onDestroy(function(): ()
		menu.destroyed = true
		if rawequal(genv.CornyMenu, entry) then
			genv.CornyMenu = nil
		end
		Game.files:flush()
	end)
	BootstrapUsage.safely(BootstrapUsage.start, builders)
	BootstrapUsage.safely(BootstrapUsage.wrapJobs, Jobs)

	local inFolders: { [string]: CornyHost } = {}
	local loaded = 0
	local off = 0
	local lacking: { string } = {}
	for _, builder in builders do
		local missing = ExecutorFunctions.missing(builder.needs)
		local ok, result = tryTraced(function(): any
			local target = host
			local folderName = builder.folder
			if folderName then
				local given = inFolders[folderName]
				if not given then
					given = host:within(folderName, builder.sections == true)
					inFolders[folderName] = given
				end
				target = given :: CornyHost
			end
			if #missing > 0 then
				local showOff = builder.unavailable
				if showOff then
					showOff(target, builder.page, missing)
				else
					Ui.unavailable(target, builder.page, builder.sections == true, missing)
				end
				return nil
			end
			local page = builder.build(target)
			local buildTests = builder.buildTests
			if dev and buildTests then
				buildTests(page)
			end
			return page
		end)
		if #missing > 0 then
			off += 1
			for _, need in missing do
				if not table.find(lacking, need) then
					table.insert(lacking, need)
				end
			end
			if not ok then
				logWarn(`the note on the {builder.name} page did not show: {result}`)
			end
		elseif ok then
			loaded += 1
			BootstrapUsage.safely(BootstrapUsage.page, builder, result)
		else
			local problem = `the {builder.name} page did not load: {result}`
			BootstrapUsage.safely(BootstrapUsage.failed, builder.name, problem)
			logWarn(problem)
		end
	end

	if dev then
		local built, problem = tryTraced(function(): VeyraPage
			return Storage.build(host, Game.files)
		end)
		if not built then
			logWarn(`the Storage page did not load: {problem}`)
		end
	end
	local keys = menu:getKeys("toggle")
	local openWith = if #keys > 0 then table.concat(keys, " or ") else "a click on the Corny panel"
	if off > 0 then
		local names = table.concat(lacking, ", ")
		logWarn(`{plural(off, "feature")} off: this executor has no {names}`)
		Ui.notify(window, `Your executor is missing: {names}. Each feature that needs one says so on its page.`, {
			title = `{plural(off, "feature")} can't run here`,
			color = Ui.palette.warn,
			duration = 10,
		})
	end
	log(`loaded {loaded}/{#builders - off} pages - open the menu with {openWith}`)
	BootstrapUsage.safely(BootstrapUsage.ready, loaded, #builders - off)
end
BootstrapRun()
