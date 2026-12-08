# Spell Cooldown API

Run these functions as the player who owns the cooldown. The existing macro paths and parameters are unchanged.

```mcfunction
function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"lumos",time:5}
function hpww:main/spells/function/api/spell_cooldown/read_cooldown {spell:"lumos"}
function hpww:main/spells/function/api/spell_cooldown/pause_cooldown {spell:"lumos",global:false,pause_mode:2.5}
function hpww:main/spells/function/api/spell_cooldown/pause_cooldown {spell:"",global:true,pause_mode:"constant"}
function hpww:main/spells/function/api/spell_cooldown/unpause_cooldown {spell:"",global:true}
function hpww:main/spells/function/api/spell_cooldown/cooldown_operation {spell:"lumos",operation:"subtraction",value:2}
function hpww:main/spells/function/api/spell_cooldown/stop_cooldown {spell:"lumos",trigger_function:"none"}
```

- Seconds and adjustment values round up. A read returns the remaining seconds rounded up and also writes them to the player's `cooldown_api` score. Ready spells return `0`.
- `global:true` affects only the calling player. An individual pause and a global pause can overlap. Clearing one does not clear the other.
- `stop_cooldown` accepts `"none"` or a function ID. A stop callback runs as and at the player, after the spell is cleared.
- `icons/set_selected {spell:"lumos",selected:true}` holds the selected icon until cleared. `icons/flash_selected {spell:"levioso",ticks:20}` shows the selected icon for one second without extending gameplay cooldown. The visible fill starts at frame 1 when the flash ends. A cooldown with fewer than 26 visible ticks can skip intermediate frames.
- To add a spell, give it keys and a font in `spell_definitions.mcfunction` and call the API. Nothing has to be registered in the live tick loop.

Each online player has one clock. The API resolves deadlines on demand, including for spells on hidden pages or with the wheel closed. Cooldowns stay frozen while the player is offline. Wheel bindings are cached separately: the current page resolves its visible glyphs and schedules the next frame without writing into PDB. Old PDB cooldowns are imported once per player on first use after the update, accounting for the online ticks that have already elapsed.
