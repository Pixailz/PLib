[h1]PLib (Pix Library)[/h1]

PLib is a shared Lua library for Project Zomboid Build 42 mods. [b]It adds nothing to the game by itself[/b]: subscribe to it only if a mod you use, such as MacroBuilder, requires it.

The rest of this page is for modders. PLib provides UI helpers, a color theme, notifications, logging, serialization, and a system to record timed actions and run them again later.

[h2]Modules[/h2]

[h3]Shared utilities[/h3]

Located in shared/:

[list]
[*]PLib.lua: library initialization and public namespace.
[*]PDefine.lua: shared constants (sizes, colors, interaction distances).
[*]PLogger.lua: leveled logging interface.
[*]PData.lua: Lua data encoding/decoding helpers.
[*]PUtils.lua and PUtils/: general helpers for closures, tables, strings, items, containers, and sprites.
[*]PColor.lua / PColors.lua: color utilities and predefined colors.
[*]PTheme.lua: accent color and window opacity.
[/list]

[h3]UI helpers[/h3]

Located in client/ui/, except PNotify which is in client/:

[list]
[*]PNotify: notifications above the player, shown on top of the other windows.
[*]PCollapsableWindow: window base, with resetLayout() and support for the game's ISLayoutManager to remember its position and size.
[*]PPanel: panel with a border and a transparent background.
[*]PScrollingListBox: scrolling list helper.
[*]PReorderableScrollingListBox: list that can be reordered with the mouse.
[*]PGetInputWindow: input dialog that checks what the player typed.
[*]PFakeButton: text that looks like a button but does nothing.
[/list]

[h3]Timed-action system[/h3]

Located in client/PAction/:

[list]
[*]PActionRecorder, PAction, PActionBatch: record actions, save them, and group them.
[*]PActionQueue: runs a list of actions.
[*]PActionDisplay: names and tooltips of the actions.
[*]PSpecialAction: Wait, Repeat, and PathFind.
[*]TimedActionId, TimedActionArg, TimedActionPredicate: supported actions, their arguments, and their checks.
[/list]

[h3]Theme[/h3]

PDefine.PrimaryColor1 to PrimaryColor4 and PDefine.BackgroundColor are shared tables. Use them directly, without copying them, and your windows follow the theme as soon as it changes.

[code]
PTheme.apply(index)       -- position of the theme in PTheme.List
PTheme.setOpacity(70)     -- from 0 to 100
[/code]

The theme is shared by every mod that uses PLib. Add new themes at the end of PTheme.List, with their UI_PLib_Theme<id> translation: MacroBuilder saves the position in the list, not the name.

[h3]Asking for a value[/h3]

[code]
PGetInputWindow.openInputWindow(title, callback, default, inputType, arg1, arg2)
[/code]

inputType can be "string" (arg1 and arg2 are the min and max length), "number" or "integer" (min and max value), "location" (x,y,z), or your own function that returns the value, or nil and a message. If the value is not valid, the message is shown and the window stays open. PGetInputWindow.check(input, inputType, arg1, arg2) does the same check without a window.

[h2]Timed-action support model[/h2]

PLib separates three different concerns:

[olist]
[*][b]Capture and reconstruction support[/b]: an entry in PTimedActionId describes how a vanilla timed action is reconstructed, including its base class, argument list, optional batching configuration, and optional CanExecute predicates.
[*][b]Display formatting[/b]: PActionDisplay maps action types to readable names and tooltips. If no specialized formatter exists, the display falls back to the action name/type and a technical type tooltip. This fallback does not make the action unsupported.
[*][b]Batching[/b]: an action can be grouped only when its registry entry defines Batch and the candidate is compatible with the existing batch.
[/olist]

[h3]Special actions[/h3]

PSpecialAction defines three control actions:

[list]
[*]Wait: pauses for 1 to 525600 in-game minutes.
[*]Repeat: runs the preceding action 1 to 10000 times in total.
[*]PathFind: walks to an x,y,z position, even if it is not loaded yet.
[/list]

These are not vanilla ISBaseTimedAction classes and are stored with Kind = "Special".

[h2]Adding support for a timed action[/h2]

A typical integration requires the following work:

[olist]
[*]Identify the vanilla timed-action class and inspect its constructor and fields.
[*]Add an entry to PTimedActionId with Name, BaseObject, and the ordered NewArg list.
[*]Implement serializers/deserializers for every argument that cannot safely be reused as a primitive value. Place reusable argument handlers in TimedActionArg/.
[*]Add CanExecute predicates for conditions that must be checked before rebuilding the action. Predicates return the condition result and an explanatory message according to the conventions used by existing predicates.
[*]Add a PActionDisplay formatter when the generic action name is not sufficiently descriptive.
[*]Test capture, serialization, save/load, deserialization, predicate rejection, and execution in game.
[*]Test edge cases where referenced items, containers, vehicles, or world objects have moved, changed, or disappeared.
[/olist]

Do not add an action to the execution registry merely because a formatter can display it. Conversely, do not treat the absence of a formatter as a lack of execution support.

[h2]Serialization notes[/h2]

PAction serializes the arguments described by NewArg using PTimedActionArg. During replay, PLib resolves those values for the current player and calls the registered base action constructor.

Some game objects cannot be safely persisted as direct runtime references. The argument handlers therefore store identifying data such as item full types/IDs, container descriptions, coordinates, vehicle/part information, or object metadata, then resolve the corresponding live object during reconstruction.

PData.lua provides the library's Lua data encoding/decoding functions. The format is a Lua table, but PData.decode reads it as data and never runs it: it only accepts tables, strings, numbers and booleans, and for anything else it logs the error and returns nil. It does not check what the data means: validate it before using it.

[h2]Logging and diagnostics[/h2]

Use PLib.L instead of direct print() calls in library code:

[code]
PLib.L:debug("Detailed diagnostic information")
PLib.L:info("Informational message")
PLib.L:warn("Recoverable problem")
PLib.L:error("Operation failed")
[/code]

Keep debug messages useful and avoid logging every frame or every routine action argument in normal operation.

[h2]Compatibility and scope[/h2]

PLib targets the Build 42 Lua environment represented by the classes and APIs available at runtime. Timed-action constructors and fields can change between game updates. When updating PLib for a new game build, review the vanilla timed-action implementations rather than assuming that a previous constructor signature remains valid.

[h2]Note on AI usage[/h2]

[quote]this part is not writen by AI, so you see how i suck at writing thing :)[/quote]

Everything was made by me, except for:

[list]
[*]client/PNotify
[*]shared/PData
[*]shared/PTheme
[*]client/ui/PReorderableScrollingListBox, PReorderableScrollingListBox:render()
> this part is not that optimised, i'm thinking of removing it
[*]client/ui/PPanel
[*]client/ui/PCollapsableWindow, PCollapsableWindow:resetLayout() and PCollapsableWindow:RestoreLayout(name, layout)
[*]client/ui/PGetInputWindow, the input checks
[*]client/PAction/PSpecialAction, the input and creation of each special action
[*]Some translation
[*]this file
[/list]

What AI made, i test it heavily and tweaks it a bit to turn his work to my convinience
