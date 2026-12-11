# Home Assistant for Alfred

Control your Home Assistant devices from an Alfred 6 panel, by pinned favourites or by floor and room.

This is a fork of [dulangaj/alfred-home-assistant](https://github.com/dulangaj/alfred-home-assistant) that adds floors and rooms, makes refreshes much faster, and tightens input checks. See [CHANGELOG.md](CHANGELOG.md).

![Home panel](screenshot.png)

## What's different from the original

| | Original | This fork |
| --- | --- | --- |
| Views | One panel of pinned devices | Pinned, each floor and each room, from a menu or `home <room or floor>` |
| Typing in the panel | Filters the tiles on screen by name | Searches the whole home by name, room, ID and kind (`heater` finds thermostats), and shows matching rooms |
| Room and floor info | None | Room cards with lights, temperature, humidity, motion, doors and windows, leaks; Lights on / off per room and floor |
| ⌘E picker | Filters the first 500 entities by name | Searches every entity by name, room and ID, and shows each one's room |
| Reading Home Assistant | `GET /api/states` (every entity) on each refresh | `POST /api/template` for only the entities on screen |
| Caches | Shared temporary folder | Alfred's workflow cache folder, owner-only |
| Input checks | Basic | Every entity ID, room, number and option is validated; `curl` limited to `http`/`https` and ignores `~/.curlrc` |
| Bundle ID | `com.dullylabs.alfredui.home` | `io.denike.alfredui.home`, so both can be installed |

Full list in [CHANGELOG.md](CHANGELOG.md).

## Usage

| Type | Opens |
| --- | --- |
| `home` | The view you used last (Pinned, a floor or a room) |
| `home office` | The room or floor whose name matches: exact, then prefix, then any word |
| `home basement` | A floor: one card per room with lights on, temperature, humidity, motion and open doors |
| `home pinned` | Your pinned devices |

- The menu at the top right switches between Pinned, each floor and each room.
- **Search:** type in the panel to search the whole home from any view. Results are the main controls of every room (plus pinned devices and devices with no room) whose name, room or kind matches, and matching room cards. Kind words work too: `heater` or `ac` finds thermostats, `plug` finds switches, `lamp` finds lights. <kbd>↩</kbd> toggles the selected result. Opening a room or picking a view ends the search. Settings such as "Child lock" stay out; find those with <kbd>⌘</kbd><kbd>E</kbd>.
- **Room view:** the room's devices as tiles, and cards for temperature, humidity, motion, doors and windows, and leak sensors. The bar on top shows a summary and **Lights on** / **Lights off** for the whole room. **‹** goes back to the floor.
- **Floor view:** one card per room. Click the bulb to turn that room's lights on or off, and the chevron (or <kbd>↩</kbd> on a selected card) to open the room. **Lights on** / **Lights off** act on the whole floor.
- Search and pin any device or sensor with <kbd>⌘</kbd><kbd>E</kbd>; search matches name, room and entity ID.
- Each device gets the controls Home Assistant says it supports: brightness, warmth and colour bars for lights; temperature, mode and fan speed for climate; menus for effects, sources and any `select`; a bar for any `number` marked as a slider.
- <kbd>↩</kbd> turns the selected device on or off. <kbd>⌘</kbd><kbd>↑</kbd> / <kbd>⌘</kbd><kbd>↓</kbd> adjusts it.
- Right-click a tile to turn it on or off, or to pin or unpin it.
- If Home Assistant can't be reached, the panel shows the last saved states.

### What a room shows

Rooms and floors come from Home Assistant's own areas and floors. A room lists:

- **Controls:** lights, switches, fans, climate, covers, locks, media players, humidifiers, vacuums, sirens and input booleans that are the *main* entity of their device (named like the device), or have no device (groups, helpers). Settings such as "Child lock" or "Disable LED" are left out, and so are entities hidden in Home Assistant. Pin anything else.
- **Readings:** temperature and humidity (the median of the room's sensors), motion and occupancy, doors and windows, and leak sensors.

Sensors that measure equipment rather than the room (CPU, printer bed, dew point and so on) are left out of the room temperature. Change the pattern in Configure Workflow › **Ignore readings**.

The room and floor **Lights** buttons act only on the lights listed in that room, never on every entity in the area, so device LEDs and screens are not switched.

## Setup

1. In Home Assistant, click your name (bottom left) › Security › Long-lived access tokens › Create token. Name it "Alfred" and copy it.
2. In Alfred, open the workflow's Configure Workflow and paste your Home Assistant address and the token.
3. Allow Alfred on your local network if macOS asks.

The token is stored in the workflow's configuration (`prefs.plist`, which is not exported with the workflow). Revoke it from the same Security page to cut Alfred off.

## How it talks to Home Assistant

- Reads go through `POST /api/template`, which returns only the entities on screen with only the attributes the tiles use. The upstream version fetched `GET /api/states` (every entity) on every refresh; on a home with about 3,000 entities that was 1.4 MB and about 2 seconds, against a few KB and about 20 ms now.
- Floors, rooms and the search index are cached in Alfred's workflow cache folder (owner-only permissions) for a few minutes.
- Commands go through `POST /api/services/<domain>/<service>`.
- The token is handed to `curl` on standard input, so it never appears in the process list. `curl` runs with `-q` (ignores `~/.curlrc`) and only allows `http` and `https`.
- Every entity ID, room, floor and number that comes from the panel is checked before it reaches a shell, AppleScript or Home Assistant. Template values are passed as template `variables`, never pasted into template text.

## Building

```sh
tools/build.sh          # writes dist/Home.alfredworkflow
```

Double-click the file to install or update. Your configuration is kept.

## Testing without a home

Save the output of `GET /api/states` to a file and set the workflow variable `ha_mock` to its path. The panel reads that file and sends no commands. Floors and rooms are empty in this mode.
