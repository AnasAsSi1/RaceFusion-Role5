# Role 5 final report — Neon Chaos

**Anas Assi · Group 9 · Advanced Level Design & Development**
RaceFusion · Godot 4.7.2 · GDScript · Windows x86-64

## Contribution

Anas Assi designed and integrated the fourth solo circuit, Neon Chaos. Its central chicane, alternating barriers and short race clock reward clean exits and careful use of nitro. The car starts on the lower straight facing left. Purple and red rails distinguish the two edges of the road.

The level uses the Role 1 interface, theme and navigation and the Role 2 driving, AI movement, collision, timing and record systems. Level-specific work includes the curve, artwork, editable barriers, generated rails and gates, Extreme configuration, opponent tuning, HUD adjustments, localization and test scene. The track stays out of multiplayer configuration.

| Fixed solo race | Laps | Clock |
| --- | ---: | ---: |
| Easy · Neon District | 1 | Unlimited |
| Medium · Port After Dark | 3 | 60 s |
| Hard · Midnight Ridge | 3 | 60 s |
| Extreme · Neon Chaos | 5 | 55 s |

## Launch and demonstrate

1. In Godot 4.7.2 Project Manager choose **Import** and select the Role 5 folder's [project.godot](../project.godot). Open the project and let imports finish. Press **F5** to run the main scene. F6 runs only the open scene.
2. Select **Start Racing → Level 04 / Extreme**. Show the card, review map, five laps, 55-second limit and personal records. Select **Start Race**.
3. Wait for the three-second countdown. Hold **Up** to accelerate and follow the arrows left from the checkered line. Use **Left** and **Right** to steer. Release acceleration and hold **Down** to brake or reverse. Hold **Space** with acceleration for nitro on the straight. Release Space to recharge.
4. Point out the timer, position, lap count, speed, nitro and two minimap markers. Approach a barrier to demonstrate blocking. Follow the full circuit in order. Crossing the line alone earns no lap.
5. Press **Esc** to pause. Show the frozen clock, then **Resume Race**. Choose **Restart Race** and confirm to reset both cars, laps, nitro and the countdown. **Leave Race** returns to the selected difficulty.
6. Finish five valid laps before the computer and before time expires for **You Win**. A stationary player normally sees **You Lose** when the computer completes lap five. If neither finishes by 55 seconds the result is **Time Expired**. Use the automated test below for a repeatable timeout.
7. Use **Race Again** to replay or **Change Difficulty** to review the saved result. For Arabic, return to the main menu, open **Settings**, select Arabic and apply the change. Repeat the selection and race. Press **F8** to stop an editor run.

## Architecture and file ownership

Paths below are relative to the project root.

| New file | Responsibility |
| --- | --- |
| `scenes/race/tracks/neon_chaos.tscn` | World, Route, TrackBoundaries, Gates and ten individual barrier instances |
| `scenes/race/tracks/neon_chaos_route.tres` | Closed Curve2D, approximately 2,906.35 units per lap |
| `scripts/race/neon_chaos.gd` | Editor and runtime drawing, scenery, curbs, arrows, start line, boundary segments and gate transforms |
| `scenes/race/tracks/neon_barrier.tscn` | Reusable StaticBody2D with circular collider and neon graphics |
| `assets/tracks/neon_chaos.svg` | Original card and results artwork |
| `scenes/qa/neon_chaos_qa.tscn`, `scripts/qa/neon_chaos_qa.gd` | Automated menu, physics, timing, results, regression and visual checks |

The two new scripts have Godot `.gd.uid` sidecars. The SVG has an `.import` descriptor. These identify source resources. Imported textures, logs, test saves and screenshots stay under ignored `.godot/`.

| Shared integration files | Change |
| --- | --- |
| `scripts/data/difficulty_presets.gd`, `scripts/data/track_catalog.gd`, `scripts/data/race_configuration.gd` | Register `extreme` and `neon_chaos`, enforce the solo circuit preset and exclude it from multiplayer |
| `scenes/main/difficulty_selection.tscn`, `scripts/screens/difficulty_selection.gd` | Fourth card, responsive sizing, Start Race signal path and translated record values |
| `scenes/main/race_preview.tscn`, `scripts/race/preview_route.gd` | Register the world and route for racing, card, review and HUD |
| `scripts/race/race_preview.gd`, `scripts/race/mock_race_provider.gd` | Extreme acceleration and lane selection, 10.25 s nominal AI lap pace, white opponent paint, speed range, gate direction and clock |
| `scripts/hud/gameplay_hud.gd`, `scripts/screens/race_results.gd` | Extreme context and spacing, Arabic position, lap order and best-lap labels |
| `assets/localization/ui.csv`, `assets/localization/ui.ar.translation` | English source keys and imported Arabic translations |
| `README.md`, `docs/ROLE_5_FINAL_REPORT.md`, `docs/ROLE_5_REQUIREMENTS_CHECKLIST.md` | Attribution, run instructions, evidence and limitations |

### Race flow and editing

The existing `scripts/screens/screen_router.gd` receives the selected preset, validates the settings and starts a fresh race with the garage loadout. The race scene adds a computer-controlled Phantom RX. The player's CharacterBody2D uses the existing vehicle statistics. The computer tests movement against colliders, changes lanes and can reverse to recover. Successful forward distance counts toward its laps and recovery distance is deducted.

For the player, each valid lap requires Checkpoint1, Checkpoint2, Checkpoint3 and StartFinish in order. The Extreme gate handler also checks forward velocity. The provider publishes one result and the router opens results or rebuilds the session for restart. The existing `scripts/state/race_save.gd` stores records by track ID in `user://race_records.cfg`. A timeout counts as a loss. Best race time updates on wins.

Open the track scene in the 2D editor and edit **Route → Curve**. Keep the first and last points coincident and preserve the starting tangent. The tool script derives the two boundaries, finish and quarter-distance gates. Move **Obstacles → Barrier1** through **Barrier10** separately after changing the route. Keep both grid lanes clear and rerun collision and driving checks. The course requires an average below 11 seconds per lap.

## Verification

Godot `4.7.2.stable.official.ed1daf0bf` started the main scene successfully. One early headless import exited with Windows code `-1073741819`. Two subsequent imports using fresh project-local profiles exited 0. A Godot resource scan loaded all 89 GDScripts under scripts, themes and tools and checked that each could instantiate. No script failed. The initial import exit was not reproduced.

The final fixed-step suite ran 36 checks for each car, **108 passes and zero failures**. Each process exited 0. The driver used acceleration, steering and nitro input actions through actual physics. It followed the curve with automated steering. The timeout test advanced the provider clock directly.

| Player vehicle | Five-lap victory | Computer victory with player stationary |
| --- | ---: | ---: |
| Vortex GT | 42.15 s | 53.83 s |
| Phantom RX | 42.45 s | 53.83 s |
| Inferno RS | 42.15 s | 53.83 s |

The suite checked all ten colliders individually using point queries and swept player-body motion. It also checked both rails, reverse and incomplete crossings, all five HUD lap readings, pause, two restart paths, result headings, persisted win/loss totals and difficulty restoration. Easy, Medium and Hard each passed preview matching, launch, original clock and lap settings, acceleration and return to the selected card.

The graphical run used OpenGL Compatibility and Intel UHD Graphics. Eight 1440 × 810 captures covered selection, active HUD, pause and timeout results in English and Arabic. Review led to fixes for overlapping speed and nitro labels, the race notice, Arabic lap order, position and units. The visual harness now flushes audio before quitting. The final capture run exited 0. Card bounds were also checked at logical widths of 1280 and 1920.

### Repeat the tests on Windows

Run these commands in PowerShell from the project root after importing the project. Adjust only the executable location on another PC. Use a dedicated shell so the temporary profile paths apply only to this test session.

~~~powershell
$godot = "$HOME\Downloads\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe"
$env:APPDATA = "$PWD\.godot\qa\role5"
$env:LOCALAPPDATA = $env:APPDATA
& $godot --headless --path . --import
if ($LASTEXITCODE -ne 0) { throw "Godot import failed" }
foreach ($car in 'vortex_gt', 'phantom_rx', 'inferno_rs') {
    & $godot --headless --path . --fixed-fps 60 scenes/qa/neon_chaos_qa.tscn -- $car
    if ($LASTEXITCODE -ne 0) { throw "QA failed for $car" }
}
& $godot --path . --audio-driver Dummy --fixed-fps 60 scenes/qa/neon_chaos_qa.tscn -- --capture
~~~

Each driving run should end with `QA failures 0`. The optional graphical run saves `en_*` and `ar_*` PNGs under `.godot/`. The test scene checks the save location before starting. Keep personal game profiles separate.

### Scope and limitations

Automated lap times demonstrate feasibility. Human difficulty balance, audio quality, other operating systems and full races on Levels 1–3 were outside this verification. The Arabic screen retains Latin track and vehicle names. The pre-existing Hard description still appears in English. Original track files and vehicle tuning remain unchanged.

See the [requirements checklist](ROLE_5_REQUIREMENTS_CHECKLIST.md) for traceability.
