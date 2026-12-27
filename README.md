[h1]PLib (Pix Library)[/h1]

PLib is a shared Lua library for Project Zomboid Build 42 mods. It provides common utilities, UI helpers, logging, notifications, serialization helpers, and a timed-action recording/reconstruction system. MacroBuilder depends on PLib for its action engine.

[h2]Modules[/h2]

[h3]Shared utilities[/h3]

[list]
[*]PLib.lua: library initialization and public namespace.
[*]PDefine.lua: shared constants and definitions.
[*]PLogger.lua: leveled logging interface.
[*]PNotify.lua: in-game notifications.
[*]PData.lua: Lua data encoding/decoding helpers.
[*]PUtils.lua and PUtils/: general helpers for closures, tables, items, containers, and sprites.
[*]PColor.lua / PColors.lua: color utilities and predefined colors.
[*]PStd.lua: shared standard helpers.
[/list]

[h3]UI helpers[/h3]

Located in client/ui/:

[list]
[*]PCollapsableWindow: collapsible window base/helper.
[*]PScrollingListBox: scrolling list helper.
[*]PReorderableScrollingListBox: reorderable scrolling list.
[*]PGetInputWindow: input dialog helper.
[*]PFakeButton: button helper.
[/list]

[h3]Timed-action system[/h3]

[h2]Timed-action support model[/h2]

PLib separates three different concerns:

[olist]
[*][b]Capture and reconstruction support[/b]: an entry in PTimedActionId describes how a vanilla timed action is reconstructed, including its base class, argument list, optional batching configuration, and optional CanExecute predicates.
[*][b]Display formatting[/b]: PActionDisplay maps action types to readable names and tooltips. If no specialized formatter exists, the display falls back to the action name/type and a technical type tooltip. This fallback does not make the action unsupported.
[*][b]Batching[/b]: an action can be grouped only when its registry entry defines Batch and the candidate is compatible with the existing batch.
[/olist]

[h3]Special actions[/h3]

PSpecialAction defines two MacroBuilder control actions:

[list]
[*]Wait: pauses for a positive integer number of in-game minutes.
[*]Repeat: repeats the preceding supported action a positive number of times.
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

PData.lua provides the library's Lua data encoding/decoding functions. The current macro import/export format is Lua-based rather than a non-executable interchange format. Treat imported files as trusted input; pcall catches errors but is not a sandbox for untrusted Lua source.

[h2]Logging and diagnostics[/h2]

Use PLib.L instead of direct print() calls in library code:

[code]
PLib.L:debug("Detailed diagnostic information")
PLib.L:info("Informational message")
PLib.L:warn("Recoverable problem")
PLib.L:error("Operation failed")
[/code]

Keep debug messages useful and avoid logging every frame or every routine action argument in normal operation.

[h2]Project layout[/h2]

[code]
PLib/
└── Contents/mods/PLib/42/
    ├── mod.info
    └── media/lua/
        ├── shared/
        │   ├── PLib.lua
        │   ├── PDefine.lua
        │   ├── PLogger.lua
        │   ├── PNotify.lua
        │   ├── PData.lua
        │   └── PUtils.lua
        └── client/
            ├── PHook.lua
            ├── PAction/
            │   ├── PAction.lua
            │   ├── PActionBatch.lua
            │   ├── PActionQueue.lua
            │   ├── PActionRecorder.lua
            │   ├── PActionDisplay.lua
            │   ├── TimedActionId.lua
            │   ├── TimedActionArg.lua
            │   ├── TimedActionFunction.lua
            │   └── TimedActionPredicate/
            └── ui/
[/code]

[h2]Compatibility and scope[/h2]

PLib targets the Build 42 Lua environment represented by the classes and APIs available at runtime. Timed-action constructors and fields can change between game updates. When updating PLib for a new game build, review the vanilla timed-action implementations rather than assuming that a previous constructor signature remains valid.

[h2]Note on AI usage[/h2]

[quote]this part is not writen by AI, so you see how i suck at writing thing :)[/quote]

Everything was made by me, except for:

[list]
[*]shared/PNotify
[*]shared/PData
[*]client/ui/PReorderableScrollingListBox, PReorderableScrollingListBox:render()
> this part is not that optimised, i'm thinking of removing it
[*]shared/PStd.lua
[*]Some translation
[*]this file
[/list]

What AI made, i test it heavily and tweaks it a bit to turn his work to my convinience

Workshop ID: 3836995563
Mod ID: PixLib
