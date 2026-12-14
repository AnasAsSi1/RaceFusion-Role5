# Role 5 requirements checklist

**Anas Assi · Advanced Level Design & Development · Neon Chaos**

The [final report](ROLE_5_FINAL_REPORT.md) gives launch steps, test commands, exact file paths and results. The [Godot test scene](../scenes/qa/neon_chaos_qa.tscn) runs the [verification script](../scripts/qa/neon_chaos_qa.gd).

## Configuration and circuit

- [x] **Level 04 / Extreme** uses difficulty `extreme` and track `neon_chaos`. Verified in [presets](../scripts/data/difficulty_presets.gd) and [track catalog](../scripts/data/track_catalog.gd).
- [x] **Solo player vs computer** starts two cars and stays outside multiplayer selection. Verified in [configuration](../scripts/data/race_configuration.gd) and [race setup](../scripts/race/race_preview.gd).
- [x] **Five laps in 55 seconds** is five seconds shorter than Hard. Launch checks verified all four presets and the timeout result.
- [x] **Closed 2D circuit** has a central chicane, corners, starting grid, checkered line, directional arrows and purple/red rails. Verified by [curve](../scenes/race/tracks/neon_chaos_route.tres), [drawing code](../scripts/race/neon_chaos.gd), rendered HUD and full races.
- [x] **Exactly ten physical obstacles** appear as editable instances in the [track scene](../scenes/race/tracks/neon_chaos.tscn). Each [barrier](../scenes/race/tracks/neon_barrier.tscn) registered in the physics world and blocked a swept car body.
- [x] **Editable geometry** uses a Path2D and a tool script to rebuild boundaries and gate positions. Obstacle transforms remain independently editable.
- [x] **Inner and outer boundaries** blocked test movement. Reverse and incomplete crossings earned no lap.
- [x] **Computer tuning and feasibility** were checked through five-lap computer wins and player wins with all three models. Automated player times ranged from 42.15 to 42.45 seconds.

## Interface and race lifecycle

- [x] **Fourth card** shows artwork, description, difficulty, name, laps, time, preview and selection state. It uses the existing scene theme, Orbitron and selection animation. Bounds checks passed at 1280 and 1920 logical widths.
- [x] **Start Racing → Extreme → Start Race** worked through the menu and button signals. The card, review and minimap matched the authored route.
- [x] **Live HUD** displayed speed, remaining time, laps 1 through 5, position, mode, nitro and minimap. Verified by [HUD code](../scripts/hud/gameplay_hud.gd), telemetry checks and captures.
- [x] **Race outcomes** produced You Win, You Lose and Time Expired. The [provider](../scripts/race/mock_race_provider.gd) stopped the clock at 55 seconds for timeout and returned no winner.
- [x] **Pause and restart** froze elapsed time and recreated the race through the confirmation dialog. Race Again restored the countdown, clock and empty lap state.
- [x] **Results and navigation** returned to Extreme through Change Difficulty. The graphical run returned to the main menu.
- [x] **Personal records** reloaded from disk with a best time, best lap, one additional win and two additional losses per test run.
- [x] **English and Arabic** selection, HUD, pause and timeout results were captured and reviewed. The corrected Arabic completed-lap fraction displayed 0 / 5. Branded names stay in Latin script.

## Verification and handover

- [x] Godot 4.7.2 imported the project and started the main scene. A resource scan checked all 89 GDScripts. See the report for the initial import failure and successful repeats.
- [x] All 36 gameplay checks passed for each vehicle, totaling 108 passes. Graphical review covered eight captures.
- [x] Easy, Medium and Hard retained their authored previews, race settings, driving response and return navigation. Their scenes and vehicle files have no changes.
- [x] [README](../README.md) credits Anas Assi and retains the original team credits. The final report describes ownership, testing, launch and demonstration.
- [x] Test profiles, screenshots, logs and imported caches stay in ignored `.godot/`. Source resource descriptors remain with their assets.

## Limits of the evidence

Human playtesting is still useful for judging difficulty. Full original-level races, audio fidelity and cross-platform rendering were not tested. The existing English Hard description in the Arabic view was left unchanged.
