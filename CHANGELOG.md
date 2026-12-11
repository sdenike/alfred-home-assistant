# Changelog

## 1.2.0 (2026-12-11), fork

### Added
- Typing in the panel searches the whole home, not just the current view: matching devices from every room and matching room cards, with kind words (`heater`, `ac`, `plug`, `lamp`) as synonyms. Return toggles the selected result; opening a view clears the search.

## 1.1.0 (2026-12-11), fork

### Added
- Floor and room views, picked from a menu at the top of the panel or by keyword argument (`home office`, `home basement`).
- Room view: the room's main devices, summary cards (temperature, humidity, motion, doors and windows, leaks), and Lights on / Lights off for the room.
- Floor view: one card per room with a status line, a light toggle and a link into the room; Lights on / Lights off for the floor.
- The panel remembers the last view.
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
