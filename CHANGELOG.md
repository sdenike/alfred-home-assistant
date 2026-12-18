# Changelog

Changes in this fork of [dulangaj/alfred-home-assistant](https://github.com/dulangaj/alfred-home-assistant). The original has no version history; 1.0.0 below is its state when forked.

## 1.2.1 (2026-12-18), fork

### Changed
- Typing in the search field no longer waits for the script: each keystroke's search runs in the background.
- While typing, device states read from Home Assistant in the last 20 seconds are reused instead of being fetched again. The 15-second refresh and every command still read fresh states.
- Whole-home search starts at two letters. A single letter only filters the view on screen.

## 1.2.0 (2026-12-11), fork

### Added
- Typing in the panel searches the whole home from any view (Pinned, a floor or a room), not just what is on screen. Results are the main controls of every room, pinned devices and devices with no room, plus matching room cards.
- Kind words find devices whose names don't contain them: `heater`, `ac` or `thermostat` find climate devices, `plug` or `outlet` switches, `lamp` lights, `blinds` covers, `tv` or `speaker` media players.
- A title bar shows the search and how many devices and rooms matched; "Nothing matches" points to ⌘E for sensors and settings.

### Changed
- The panel's own filter matches each tile's name, room, entity ID and kind, not only its name, so it agrees with the search results.
- <kbd>↩</kbd> while searching toggles the selected device, or opens the selected room card when no device is selected.
- Opening a view (keyword, the menu or a room card) clears the search field.
- Search results put name matches before room-only matches and unavailable devices last, and show at most 12 devices.
- Settings such as "Child lock" or "Disable LED" stay out of search results, as they do in room views.
- `.gitignore` also excludes `.env`, `*.hdr` and `*.token` files.

## 1.1.0 (2026-12-11), fork

### Added
- Floor and room views, picked from a menu at the top of the panel or by keyword argument (`home office`, `home basement`).
- Room view: the room's main devices, summary cards (temperature, humidity, motion, doors and windows, leaks), and Lights on / Lights off for the room.
- Floor view: one card per room with a status line, a light toggle and a link into the room; Lights on / Lights off for the floor.
- The panel remembers the last view.
- Floor view keyboard control: arrow keys move between room cards and <kbd>↩</kbd> opens the selected room.
- Configure Workflow › Ignore readings: pattern for equipment sensors left out of room temperature and humidity.
- `tools/build.sh` to package the workflow.

### Changed
- Reads use `POST /api/template` for just the entities on screen instead of `GET /api/states` for every entity (1.4 MB and about 2 s down to a few KB and about 20 ms on a 3,000-entity home).
- The device picker searches in the script across every entity, matching name, room and ID. Upstream filtered only the first 500 entities, so many devices could not be found.
- Picker rows show the device's room.
- Caches moved from the shared temporary folder to Alfred's workflow cache folder, written with owner-only permissions.
- Bundle ID is now `io.denike.alfredui.home`, so the fork can be installed next to the original.
- Right-click menu reads "Pin or unpin", since tiles now also appear in room views.

### Security
- Entity IDs, scopes, room IDs, numbers and option values from the panel are validated before use; option values must be ones the entity offers.
- `curl` ignores `~/.curlrc` and is limited to `http`/`https`; the address is checked before any request.
- Toggle is sent only to domains that support it.
- Area-wide light commands target the room's listed lights, not `area_id`, so LEDs and screens on other devices are left alone.

## 1.0.0, original

The upstream workflow: a single panel of pinned devices opened with `home`, ⌘E to search and pin entities, tiles with the controls each device supports, sensor reading cards, and the last saved states when Home Assistant is offline.
