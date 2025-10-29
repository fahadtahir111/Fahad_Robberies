## Fahad Advanced Robberies

An advanced, configurable robberies resource for ESX Legacy using ox_lib. Includes multiple robbery locations (labs, banks, jewellery, shops), configurable police requirements, on-screen timers, cooldowns, item requirements, rewards, and police alert blips.

### Features
- **Multiple locations**: Humane Labs, KFC Lab, Main Bank, Aircraft, Hospital Lab, Military Lab, Jewellery, and several Shop robberies
- **Config-driven**: Edit locations, timers, cooldowns, blips, required items, rewards in `config.lua`
- **Police gating**: Minimum online police required per location
- **Item requirements**: e.g. `pendrive`, `safecracker`
- **Progress UI**: ox_lib progress bar and text UI prompts
- **Timer overlay**: Optional on-screen timer during robberies
- **Cooldown system**: Per-location cooldown after completion
- **Police alerts**: Temporary blips and notifications for police jobs
- **Locales**: Basic `en` locale included, easily extendable

---

### Requirements
- ESX Legacy (`es_extended`)
- `ox_lib`
- `mysql-async`
- A money account named `black_money` (default in ESX)
- Items defined in your inventory system for any required items used in `config.lua` (e.g. `pendrive`, `safecracker`)

Ensure the above dependencies are started before this resource.

---

### Installation
1. Place this folder in `resources/[standalone]/Fahad_Robberies`
2. Add the resource to your server config after its dependencies, for example:

   ```
   ensure mysql-async
   ensure ox_lib
   ensure es_extended
   ensure Fahad_Robberies
   ```

3. Make sure your items (e.g. `pendrive`, `safecracker`) exist in your items database/config.
4. Verify your `black_money` account exists (standard ESX).

---

### Configuration
All settings are in `config.lua`.

- **General**
  - `Config.PoliceJobs`: Array of job names treated as police (e.g. `{'police','sheriff'}`)
  - `Config.EnableBlip`: Show static map blips for robbery locations
  - `Config.Debug`: Extra logging server/client-side

- **Locations (Config.Banks[<key>])**
  - `label`: Display name
  - `coords`: `vector3(x,y,z)` where the interaction occurs
  - `radius`: Interaction radius
  - `minPolice`: Minimum online police required
  - `showTimer`: Whether to show on-screen timer
  - `timerDuration`: Milliseconds for robbery duration
  - `cooldown`: Minutes before the location can be robbed again
  - `blip`: `{sprite, color, scale}` map blip settings
  - `requiredItem`: `{name, amount}` item consumed on start (optional)
  - `reward.items`: List of reward entries; default uses `black_money` with min/max amounts
  - `animations`: `start` and `process` animation dictionaries
  - `progress`: ox_lib progress bar configuration

- **Notifications (Config.Notify)**
  - Messages for success/fail/cancel/no_cops/no_item/cooldown/started/alarm

- **Police Alert (Config.PoliceAlert)**
  - Cooldown and blip settings for temporary police alert blips when a robbery starts

You can add, remove, or rename locations by editing `Config.Banks` entries. Ensure unique keys for each entry.

---

### Usage
- Approach any configured location. If eligible, you will see a text prompt from ox_lib: `[E] Rob <Location>`.
- Press `E` to start. The script will check:
  - Online police count against `minPolice`
  - Required item presence (`requiredItem`) and consume it if configured
- A progress bar and optional timer overlay will show. Leaving the area cancels the robbery.
- On completion, rewards are granted and cooldown is set for that location.

Police players (jobs in `Config.PoliceJobs`) receive an alert notification and a temporary blip at the robbery location.

---

### Events and Callbacks
- Client triggers:
  - `robbery:start` (server event) — Initiates server-side processing and police alerts
  - `robbery:alertPolice` (server event) — Requests police alerts for the location
  - `robbery:complete` (server event) — Completes and pays out rewards
  - `robbery:removePoliceBlips` (server event) — Clears temporary police blips
- Server callbacks:
  - `robbery:checkRequirements` — Validates police count and required items
  - `robbery:isPolice` — Determines if a player’s job is considered police

These are used internally by the resource; you typically won’t need to call them manually.

---

### Locales
- Default English strings are in `locales/en.lua`.
- Add other locales by creating additional files in `locales/` and using the same pattern. Language selection respects the convar `esx:locale`.

---

### File Structure
```
Fahad_Robberies/
  ├─ client/
  │  └─ client.lua
  ├─ server/
  │  └─ server.lua
  ├─ locales/
  │  └─ en.lua
  ├─ config.lua
  ├─ fxmanifest.lua
  ├─ LICENSE
  └─ README.md
```

---

### Notes
- Ensure resource start order in `server.cfg` so dependencies are available before this resource.
- Amounts for rewards are large by default; tune them to your economy.
- If you change job names or add custom police jobs, update `Config.PoliceJobs`.

---

### Credits
- Original concept inspiration from community ESX robbery resources
- Edited and authored by `fahad`

See `LICENSE` for licensing terms.

DalarnaRP.se

Credit goes to Github @ TanguyOrtegat for using his original plugin.

This is an edit of esx_holdupbank. This plugin requires a drill to be able to rob the bank. https://github.com/Vanheden/esx_borrmaskin

Upload it to resources/[esx] folder.
Add esx_holdupbank to server.cfg
