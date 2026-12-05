# Vanilla Settings

A mod can show a menu inside the game's own Settings:

- on the GAMEPLAY, DISPLAY or AUDIO page, after the vanilla settings or after a given vanilla row,
- in place of a page's vanilla settings,
- or as a new category after AUDIO, before DISPLAY or before AUDIO.

Build an items menu as usual, then add it. Its items work like anywhere else: saved values, `onChange`, `SetItemValue` and so on.

```cpp
MenuHelper_SettingsDesc settings{ sizeof(settings) };
settings.menus = MENUHELPER_MENU_ALL;
settings.page = MENUHELPER_SETTINGS_DISPLAY;
settings.menu = menu;
api->AddToSettings(&settings);

settings.page = MENUHELPER_SETTINGS_CATEGORY;
settings.label = "MY MOD";
api->AddToSettings(&settings);
```

JSON:

```json
"settings": [
    { "page": "display", "menu": "settings" },
    { "page": "category", "label": "MY MOD", "menu": "settings" }
]
```

Papyrus (pause menu only): `MenuHelper.AddToSettings(menu, 2)` for DISPLAY, `MenuHelper.AddToSettings(menu, -1, "MY MOD")` for a category.

## Layout (API version 2)

| Field | Use |
| --- | --- |
| `after` | Pages: the items go right after the vanilla row with this text, for example `"$Music"`. Without it, or when the page has no such row, they go at the end. |
| `flags` | Pages: `MENUHELPER_SETTINGS_REPLACE` hides the page's vanilla rows. |
| `position` | Categories: `MENUHELPER_CATEGORY_LAST`, `MENUHELPER_CATEGORY_BEFORE_DISPLAY` or `MENUHELPER_CATEGORY_BEFORE_AUDIO`. |

A `MENUHELPER_ITEM_VANILLA` item shows a vanilla Gameplay or Display row where the item is, on any page or category. Its label is the row's text in `MainMenu.swf`, for example `"$Actor Fade"` or `"$HUD Opacity"`. The game keeps the row's value. Use it to move vanilla rows, for example to build a page with `REPLACE`.

```cpp
settings.page = MENUHELPER_SETTINGS_AUDIO;
settings.after = "$Music";
api->AddToSettings(&settings);
```

JSON: `"replace": true`, `"after": "$Music"`, and `"position": "last"`, `"beforeDisplay"` or `"beforeAudio"`.

## Rules

- Items go at the end of the page, or after their `after` row, in the order menus were added. Add a header item to label them.
- The menu's `onOpen` and `onClose` run when the page opens and closes.
- Vanilla DEFAULTS on the page also resets the menu's items, then calls `onReset`.
- Controls (key mapping) cannot be changed and stays the second category.
- A vanilla row shows once. A vanilla item moves it from its usual place; when two menus place the same row, the first one added wins.
- `RemoveFromSettings` takes the menu out again. `DestroyMenu` does too.
