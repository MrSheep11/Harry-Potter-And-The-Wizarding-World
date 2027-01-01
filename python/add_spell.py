#!/usr/bin/env python3
"""Create a bindable HPWW starter spell from a name and one icon image."""

from __future__ import annotations

import argparse
import colorsys
import io
import json
import math
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
from typing import Iterable
import zipfile

try:
    from PIL import Image, ImageDraw
    PIL_IMPORT_ERROR = None
except ImportError as exc:  # pragma: no cover - handled with a useful runtime error
    Image = None
    ImageDraw = None
    PIL_IMPORT_ERROR = exc


SCRIPT_PATH = Path(__file__).resolve()
PROJECT_ROOT = next(
    (
        parent for parent in SCRIPT_PATH.parents
        if (parent / "HPWW Data Pack" / "pack.mcmeta").is_file()
        and (parent / "HPWW Resource Pack" / "pack.mcmeta").is_file()
    ),
    SCRIPT_PATH.parent.parent,
)
DEFAULT_DATA_PACK = PROJECT_ROOT / "HPWW Data Pack"
DEFAULT_RESOURCE_PACK = PROJECT_ROOT / "HPWW Resource Pack"
PROFILE_RESOURCE_ZIP = (
    Path.home() / "AppData/Roaming/ModrinthApp/profiles/Datapack Modpack 1.21.6"
    / "resourcepacks/HPWW Resource Pack - 26.3.zip"
)

SPELLS_ROOT = Path("data/hpww/function/main/spells/function")
COOLDOWN_ROOT = SPELLS_ROOT / "api/spell_cooldown"

DEFINITIONS_FILE = COOLDOWN_ROOT / "spell_definitions.mcfunction"
REGISTRY_FILE = COOLDOWN_ROOT / "tick/registry.mcfunction"
PLAYER_TICK_FILE = COOLDOWN_ROOT / "tick/player.mcfunction"
PROBE_FILE = COOLDOWN_ROOT / "tick/probe.mcfunction"
FORCE_REFRESH_FILE = COOLDOWN_ROOT / "icons/force_refresh_all_icons.mcfunction"
CAST_ENTRY_FILE = COOLDOWN_ROOT / "begin_cast.mcfunction"
TOGGLE_STATE_FILE = COOLDOWN_ROOT / "icons/is_selected.mcfunction"
SPELL_TYPES = ("trail", "toggle")

FONT_ROOT = Path("assets/hpww/font")
TEXTURE_ROOT = Path("assets/hpww/textures/spell_wheel")
DRAWER_TEXTURE_ROOT = Path("assets/hpww/textures/blueprint/field_guide/drawer")
DRAWER_MODEL_PATH = "field_guide/drawer"
DRAWER_REGISTER = "function hpww:main/field_guide/api/spell_wheel/register_spell "
DRAWER_CALL = re.compile(
    rf'^{re.escape(DRAWER_REGISTER)}\{{\s*spell\s*:\s*"([a-z][a-z0-9_]*)"'
    r'\s*,\s*page\s*:\s*(\d+)\s*,\s*slot\s*:\s*(\d+)\s*\}$'
)

ICON_CANVAS = (34, 36)
ICON_BOX = (4, 4, 30, 30)
ICON_PIXELS = 26
FONT_ASCENT = 25
FONT_HEIGHT = 46


class GeneratorError(RuntimeError):
    pass


def validate_name(raw_name: str) -> str:
    name = raw_name.strip().lower()
    if not re.fullmatch(r"[a-z][a-z0-9_]*", name):
        raise GeneratorError(
            "Spell name must start with a letter and contain only lowercase "
            "letters, numbers, or underscores (example: stupefy)."
        )
    return name


def display_name_for(name: str) -> str:
    return " ".join(part.capitalize() for part in name.split("_"))


def require_pillow() -> None:
    global Image, ImageDraw, PIL_IMPORT_ERROR

    if Image is not None:
        return

    # Retry here so a generator window opened before Pillow was installed can
    # recover without relying on the failed import cached at process startup.
    try:
        from PIL import Image as pillow_image
        from PIL import ImageDraw as pillow_image_draw
    except ImportError as exc:
        PIL_IMPORT_ERROR = exc
        raise GeneratorError(
            "Pillow could not be imported by this Python interpreter.\n\n"
            f"Python: {sys.executable}\n"
            f"Import error: {PIL_IMPORT_ERROR}\n\n"
            f'Install it for this exact interpreter with:\n"{sys.executable}" -m pip install Pillow'
        ) from exc

    Image = pillow_image
    ImageDraw = pillow_image_draw
    PIL_IMPORT_ERROR = None


def find_python_with_pillow() -> Path | None:
    candidates: list[Path] = []

    for command_name in ("python", "python3"):
        resolved = shutil.which(command_name)
        if resolved:
            candidates.append(Path(resolved))

    if os.name == "nt" and shutil.which("py"):
        try:
            launcher_result = subprocess.run(
                ["py", "-0p"],
                check=False,
                capture_output=True,
                text=True,
                timeout=10,
            )
        except (OSError, subprocess.TimeoutExpired):
            launcher_result = None

        if launcher_result:
            for line in launcher_result.stdout.splitlines():
                match = re.search(
                    r"([A-Za-z]:\\.*\\python(?:\d+(?:\.\d+)*)?\.exe)\s*$",
                    line,
                    flags=re.IGNORECASE,
                )
                if match:
                    candidates.append(Path(match.group(1)))

    current = Path(sys.executable).resolve()
    checked: set[str] = set()
    for candidate in candidates:
        try:
            candidate = candidate.resolve()
        except OSError:
            continue
        candidate_key = os.path.normcase(str(candidate))
        if candidate == current or candidate_key in checked or not candidate.is_file():
            continue
        checked.add(candidate_key)

        try:
            result = subprocess.run(
                [
                    str(candidate),
                    "-c",
                    "from PIL import Image, ImageDraw; import tkinter",
                ],
                check=False,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=15,
            )
        except (OSError, subprocess.TimeoutExpired):
            continue
        if result.returncode == 0:
            return candidate
    return None


def relaunch_with_pillow(argv: list[str]) -> int | None:
    if Image is not None:
        return None

    alternate_python = find_python_with_pillow()
    if alternate_python is None:
        return None

    try:
        return subprocess.call([str(alternate_python), str(SCRIPT_PATH), *argv])
    except OSError:
        return None


def read_text(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8-sig")
    except FileNotFoundError as exc:
        raise GeneratorError(f"Required pack file is missing: {path}") from exc


def newline_for(text: str) -> str:
    return "\r\n" if "\r\n" in text else "\n"


def append_unique_line(text: str, line: str) -> str:
    if any(existing.strip() == line for existing in text.splitlines()):
        return text
    nl = newline_for(text)
    return text.rstrip() + nl + line + nl


def replace_line(text: str, old_line: str, new_line: str) -> str:
    nl = newline_for(text)
    lines = text.splitlines()
    try:
        index = lines.index(old_line)
    except ValueError as exc:
        raise GeneratorError(f"Could not find the expected line:\n{old_line}") from exc
    lines[index] = new_line
    return nl.join(lines) + (nl if text.endswith(("\n", "\r")) else "")


def spell_definition(
    name: str, display_name: str, spell_type: str = "trail", *, chat_color: str = "white"
) -> str:
    cooldown_keys = ",".join(f'D_{index}:"C{100 + index}"' for index in range(1, 27))
    toggle = (
        f',toggle:{{deactivate:"hpww:main/spells/function/{name}/function/deactivate"}}'
        if spell_type == "toggle"
        else ""
    )
    return (
        f'data modify storage hpww:gobal_spell_data {name} set value '
        f'{{Spell:"{name}",chat_color:{json.dumps(chat_color)},display_name:{json.dumps(display_name)},'
        f'icon_font:"{name}",'
        f'Current_Key:"A100",Keys:{{Active:"A100",Selected:"B100",'
        f'Cooldown:{{{cooldown_keys}}}}}{toggle}}}'
    )


def update_definitions(
    text: str, name: str, display_name: str, force: bool, spell_type: str = "trail",
    *, chat_color: str = "white",
) -> str:
    definition = spell_definition(name, display_name, spell_type, chat_color=chat_color)
    definition_pattern = re.compile(
        rf"(?m)^data modify storage hpww:gobal_spell_data {re.escape(name)} set value .*$"
    )
    existing_definition = definition_pattern.search(text)

    if existing_definition:
        if not force:
            raise GeneratorError(
                f'Spell "{name}" is already registered. Use --force only if you want to rebuild it.'
            )
        # Preserve any hand-edited chat settings on a rebuild.
        old_chat_fields = re.findall(
            r"""(?:[{,])\s*(chat_color\s*:\s*(?:"[^"]*"|'[^']*'|[a-z_]+)"""
            r'|chat_radius\s*:\s*\d+|chat_silent\s*:\s*(?:[01][bB]|true|false))(?=\s*[,}])',
            existing_definition.group(),
        )
        if old_chat_fields:
            custom_chat = ",".join(old_chat_fields) + ","
            if any(field.split(":", 1)[0].strip() == "chat_color" for field in old_chat_fields):
                definition = definition.replace(f'chat_color:{json.dumps(chat_color)},', "", 1)
            definition = definition.replace("display_name:", custom_chat + "display_name:", 1)
        text = definition_pattern.sub(lambda _: definition, text, count=1)

    registry_pattern = re.compile(
        r"(?m)^data modify storage hpww:gobal_spell_data cooldown_registry set value (\[[^\r\n]*\])\s*$"
    )
    registry_match = registry_pattern.search(text)
    if not registry_match:
        raise GeneratorError("Could not find cooldown_registry in spell_definitions.mcfunction.")

    try:
        registry = json.loads(registry_match.group(1))
    except json.JSONDecodeError as exc:
        raise GeneratorError("cooldown_registry is not a valid string list.") from exc

    if name not in registry:
        registry.append(name)
    registry_line = (
        "data modify storage hpww:gobal_spell_data cooldown_registry set value "
        + json.dumps(registry, separators=(",", ":"))
    )

    if not existing_definition:
        nl = newline_for(text)
        insertion = f"#{display_name}{nl}{definition}{nl}{nl}"
        text = text[: registry_match.start()] + insertion + text[registry_match.start() :]

    updated_match = registry_pattern.search(text)
    if not updated_match:
        raise GeneratorError("Lost cooldown_registry while updating spell definitions.")
    return text[: updated_match.start()] + registry_line + text[updated_match.end() :]


def update_player_tick(text: str, name: str) -> str:
    clause = f"unless data storage pdb:main in.cooldowns.{name}"
    if clause in text:
        return text

    target_suffix = "run scoreboard players set @s cooldown_api_active 0"
    lines = text.splitlines()
    matches = [index for index, line in enumerate(lines) if target_suffix in line]
    if len(matches) != 1:
        raise GeneratorError(
            "Expected exactly one cooldown idle check in tick/player.mcfunction."
        )

    index = matches[0]
    lines[index] = lines[index].replace(target_suffix, f"{clause} {target_suffix}", 1)
    nl = newline_for(text)
    return nl.join(lines) + (nl if text.endswith(("\n", "\r")) else "")


def modify_shared_files(
    data_pack: Path, name: str, display_name: str, force: bool, spell_type: str = "trail",
    *, chat_color: str = "white",
) -> dict[Path, bytes]:
    definitions_path = data_pack / DEFINITIONS_FILE
    registry_path = data_pack / REGISTRY_FILE
    player_path = data_pack / PLAYER_TICK_FILE
    probe_path = data_pack / PROBE_FILE
    refresh_path = data_pack / FORCE_REFRESH_FILE

    updates: dict[Path, bytes] = {}
    definitions = update_definitions(
        read_text(definitions_path), name, display_name, force, spell_type, chat_color=chat_color
    )
    updates[definitions_path] = definitions.encode("utf-8")

    registry_line = (
        f"execute if data storage pdb:main in.cooldowns.{name} run function "
        f'hpww:main/spells/function/api/spell_cooldown/tick/spell {{spell:"{name}"}}'
    )
    updates[registry_path] = append_unique_line(
        read_text(registry_path), registry_line
    ).encode("utf-8")

    probe_line = (
        f"execute if data storage pdb:main out.cooldowns.{name} run scoreboard players "
        "set @s cooldown_api_active 1"
    )
    updates[probe_path] = append_unique_line(read_text(probe_path), probe_line).encode(
        "utf-8"
    )

    refresh_line = (
        "function hpww:main/spells/function/api/spell_cooldown/icons/"
        f'force_refresh_spell {{spell:"{name}"}}'
    )
    updates[refresh_path] = append_unique_line(
        read_text(refresh_path), refresh_line
    ).encode("utf-8")

    updates[player_path] = update_player_tick(read_text(player_path), name).encode(
        "utf-8"
    )
    return updates


def drawer_placement(
    definitions: str, name: str, page: int | None, slot: int | None
) -> tuple[str, bool]:
    if (page is None) != (slot is None):
        raise GeneratorError("Enter both a drawer page and a drawer slot.")
    if page is not None and (not 1 <= page <= 10 or not 1 <= slot <= 8):
        raise GeneratorError("Drawer page must be 1-10 and drawer slot must be 1-8.")
    lines = definitions.splitlines()
    found = False
    kept = []
    for line in lines:
        match = DRAWER_CALL.fullmatch(line.strip())
        if match:
            spell, existing_page, existing_slot = match.groups()
            if spell == name:
                found = True
                if page is not None:
                    continue
            elif (page, slot) == (int(existing_page), int(existing_slot)):
                raise GeneratorError(
                    f'Drawer page {page}, slot {slot} is already assigned to "{spell}".'
                )
        kept.append(line)
    if page is None:
        return definitions, found
    if "data modify storage hpww:field_guide drawer set value {}" not in kept:
        raise GeneratorError("This datapack does not have the Field Guide drawer registry.")
    kept.append(f'{DRAWER_REGISTER}{{spell:"{name}",page:{page},slot:{slot}}}')
    nl = newline_for(definitions)
    return nl.join(kept) + nl, True


def json_bytes(value: object) -> bytes:
    return (json.dumps(value, indent=2) + "\n").encode("utf-8")


def drawer_models(
    resource_pack: Path, name: str, textures: dict[str, str]
) -> dict[Path, bytes]:
    model_root = f"{DRAWER_MODEL_PATH}/{name}"
    outputs = {}
    cases = []
    geometries = {
        **{f"slot_{slot}_{state}": (f"d_slot_{slot}", state)
           for slot in range(1, 9) for state in ("active", "selected", "locked")},
        **{f"wheel_{slot}": (f"w_slot_{slot}", "active") for slot in range(1, 5)},
    }
    for variant, (parent, state) in geometries.items():
        model = f"{model_root}/{variant}"
        outputs[resource_pack / f"assets/hpww/models/{model}.json"] = json_bytes({
            "parent": f"aj:blueprint/fg_spell_wheel/{parent}",
            "textures": {"0": textures[state], "particle": textures[state]},
        })
        cases.append({
            "when": variant,
            "model": {"type": "minecraft:model", "model": f"hpww:{model}"},
        })
    outputs[resource_pack / f"assets/hpww/items/{model_root}.json"] = json_bytes({
        "model": {
            "type": "minecraft:select", "property": "minecraft:custom_model_data",
            "index": 0, "cases": cases, "fallback": {"type": "minecraft:empty"},
        }
    })
    return outputs


def drawer_assets(
    resource_pack: Path, name: str, active: "Image.Image", selected: "Image.Image"
) -> dict[Path, bytes]:
    active_tile = active.crop((1, 1, 33, 33))
    selected_tile = selected.crop((1, 1, 33, 33))
    locked_tile = active_tile.convert("L").point(lambda channel: channel // 2).convert("RGBA")
    locked_tile.putalpha(active_tile.getchannel("A"))
    tiles = {"active": active_tile, "selected": selected_tile, "locked": locked_tile}
    textures = {state: f"hpww:blueprint/{DRAWER_MODEL_PATH}/{name}/{state}" for state in tiles}
    outputs = drawer_models(resource_pack, name, textures)
    for state, tile in tiles.items():
        outputs[resource_pack / DRAWER_TEXTURE_ROOT / name / f"{state}.png"] = image_bytes(tile)
    return outputs


def image_bytes(image: "Image.Image") -> bytes:
    output = io.BytesIO()
    image.save(output, format="PNG")
    return output.getvalue()


def accent_rgb(image: "Image.Image") -> tuple[int, int, int]:
    crop = image.crop(ICON_BOX).convert("RGBA")
    candidates: list[tuple[float, tuple[int, int, int]]] = []
    for y in range(crop.height):
        for x in range(crop.width):
            red, green, blue, alpha = crop.getpixel((x, y))
            if alpha < 64:
                continue
            hue, saturation, value = colorsys.rgb_to_hsv(
                red / 255, green / 255, blue / 255
            )
            del hue
            score = saturation * 1.8 + value * 0.35
            if value > 0.18:
                candidates.append((score, (red, green, blue)))

    if not candidates:
        return (151, 112, 220)

    candidates.sort(reverse=True)
    selected = [rgb for _, rgb in candidates[: max(1, len(candidates) // 5)]]
    return tuple(round(sum(pixel[channel] for pixel in selected) / len(selected)) for channel in range(3))


def fit_icon_to_canvas(source: "Image.Image", resource_pack: Path) -> "Image.Image":
    source = source.convert("RGBA")
    if source.size == ICON_CANVAS:
        return source.copy()

    template_path = resource_pack / TEXTURE_ROOT / "lumos/lumos_active.png"
    if template_path.exists():
        canvas = Image.open(template_path).convert("RGBA")
    else:
        canvas = Image.new("RGBA", ICON_CANVAS, (51, 51, 65, 255))

    preview = source.copy()
    preview.thumbnail((ICON_PIXELS, ICON_PIXELS), Image.Resampling.LANCZOS)
    preview_accent = accent_rgb(
        source.resize(ICON_CANVAS, Image.Resampling.LANCZOS)
    )

    draw = ImageDraw.Draw(canvas)
    draw.rectangle((4, 4, 29, 29), fill=(15, 18, 23, 255))
    border = tuple(max(32, round(channel * 0.62)) for channel in preview_accent)
    draw.rectangle((3, 3, 30, 30), outline=(*border, 255))

    left = 4 + (ICON_PIXELS - preview.width) // 2
    top = 4 + (ICON_PIXELS - preview.height) // 2
    canvas.alpha_composite(preview, (left, top))
    return canvas


def make_selected_icon(active: "Image.Image", resource_pack: Path) -> "Image.Image":
    selected = active.copy()
    template_path = resource_pack / TEXTURE_ROOT / "lumos/lumos_selected.png"
    if template_path.exists():
        template = Image.open(template_path).convert("RGBA")
        for coordinate in range(2, 32):
            selected.putpixel((coordinate, 2), template.getpixel((coordinate, 2)))
            selected.putpixel((coordinate, 31), template.getpixel((coordinate, 31)))
            selected.putpixel((2, coordinate), template.getpixel((2, coordinate)))
            selected.putpixel((31, coordinate), template.getpixel((31, coordinate)))
    else:
        ImageDraw.Draw(selected).rectangle((2, 2, 31, 31), outline=(241, 198, 91, 255))
    return selected


def make_cooldown_icons(active: "Image.Image") -> list["Image.Image"]:
    dimmed = active.copy()
    pixels = dimmed.load()
    for y in range(4, 30):
        for x in range(4, 30):
            red, green, blue, alpha = pixels[x, y]
            pixels[x, y] = (red // 2, green // 2, blue // 2, alpha)

    frames: list[Image.Image] = []
    for frame_number in range(1, 27):
        frame = dimmed.copy()
        restored_from_y = 31 - frame_number
        if restored_from_y <= 29:
            restored = active.crop((4, restored_from_y, 30, 30))
            frame.paste(restored, (4, restored_from_y))
        frames.append(frame)
    return frames


def make_font_json(name: str) -> bytes:
    providers = [
        {
            "type": "bitmap",
            "file": f"hpww:spell_wheel/{name}/{name}_active.png",
            "chars": [chr(0xA100)],
            "ascent": FONT_ASCENT,
            "height": FONT_HEIGHT,
        },
        {
            "type": "bitmap",
            "file": f"hpww:spell_wheel/{name}/{name}_selected.png",
            "chars": [chr(0xB100)],
            "ascent": FONT_ASCENT,
            "height": FONT_HEIGHT,
        },
    ]
    for frame_number in range(1, 27):
        providers.append(
            {
                "type": "bitmap",
                "file": (
                    f"hpww:spell_wheel/{name}/{name}_cooldown_{frame_number}.png"
                ),
                "chars": [chr(int(f"C{100 + frame_number}", 16))],
                "ascent": FONT_ASCENT,
                "height": FONT_HEIGHT,
            }
        )
    return (json.dumps({"providers": providers}, indent=4, ensure_ascii=True) + "\n").encode(
        "utf-8"
    )


def particle_colors(active: "Image.Image") -> tuple[str, str, str]:
    red, green, blue = accent_rgb(active)
    primary = (red / 255, green / 255, blue / 255)
    secondary = tuple(min(1.0, channel * 1.22 + 0.06) for channel in primary)

    def vector(values: Iterable[float]) -> str:
        return "[" + ",".join(f"{value:.3f}".rstrip("0").rstrip(".") for value in values) + "]"

    return vector(primary), vector(secondary), f"#{red:02x}{green:02x}{blue:02x}"


def generated_functions(
    data_pack: Path,
    name: str,
    display_name: str,
    cooldown_seconds: int,
    color_1: str,
    color_2: str,
    text_color: str,
    spell_type: str = "trail",
) -> dict[Path, bytes]:
    root = data_pack / SPELLS_ROOT / name
    function_id = f"hpww:main/spells/function/{name}"
    api = "hpww:main/spells/function/api"

    cooldown_check = f'''function {api}/spell_cooldown/begin_cast {{spell:"{name}"}}
execute if score @s cooldown_api matches 1.. at @s run return run function {function_id}/{name}_cooldown_sfx
'''
    start = f'function {api}/spell_cooldown/start_cooldown {{spell:"{name}",time:{cooldown_seconds}}}'
    cooldown_sfx = f'''function {api}/spell_cooldown/read_cooldown {{spell:"{name}"}}
tellraw @s [{{"text":"{display_name} ","color":"{text_color}"}},{{"text":"is on cooldown for ","color":"white"}},{{"score":{{"name":"@s","objective":"cooldown_api"}},"color":"green"}},{{"text":"s","color":"green"}}]
playsound block.vault.insert_item_fail master @s ~ ~ ~ 1
'''
    outputs = {root / f"{name}_cooldown_sfx.mcfunction": cooldown_sfx.encode("utf-8")}
    if spell_type == "toggle":
        selected = f'{api}/spell_cooldown/icons/set_selected'
        cast = f'''# Cast again to deactivate. A cooldown only starts when the spell turns off.
execute unless entity @s[type=minecraft:player] run return fail
execute store result score #cd.toggle cooldown_api run function {api}/spell_cooldown/icons/is_selected {{spell:"{name}"}}
execute if score #cd.toggle cooldown_api matches 1 at @s run return run function {function_id}/function/deactivate

{cooldown_check}return run execute at @s run function {function_id}/function/activate
'''
        activate = f'''function {selected} {{spell:"{name}",selected:true}}

# Add the active effect here. This runs as and at the caster.
execute at @s run playsound minecraft:entity.breeze.deflect master @s ~ ~ ~ 1 1.1
'''
        deactivate = f'''{start}
function {selected} {{spell:"{name}",selected:false}}

# Remove the active effect here. This runs as and at the caster.
execute at @s run playsound minecraft:entity.breeze.deflect master @s ~ ~ ~ 1 0.9
tellraw @s [{{"text":"{display_name} ","color":"{text_color}"}},{{"text":"deactivated | Cooldown: {cooldown_seconds}s","color":"white"}}]
'''
        outputs.update({
            root / f"{name}_function.mcfunction": cast.encode("utf-8"),
            root / "function/activate.mcfunction": activate.encode("utf-8"),
            root / "function/deactivate.mcfunction": deactivate.encode("utf-8"),
        })
        return outputs

    cast = f'''# Generated starter spell entrypoint.
{cooldown_check}
{start}
function {api}/spell_cooldown/icons/flash_selected {{spell:"{name}",ticks:20}}

function {api}/spell_trails/api/spell_trail_start {{end_function_namespace:"hpww",end_function:"main/spells/function/{name}/{name}_spell_start",color_1:{color_1},color_2:{color_2},speed:2400,life_ticks:20,color:"{name}",dynamic_light:false}}
execute at @s run playsound minecraft:entity.wind_charge.wind_burst master @a[distance=0..25] ~ ~ ~ 1 1.1
'''

    trail_end = f'''# Runs as and at the temporary marker where this spell trail ends.
function {function_id}/function/hit
kill @s
'''

    hit = '''# Add the spell's hit behavior here.
# This function runs as and at the spell trail's temporary end marker.
'''

    outputs.update({
        root / f"{name}_function.mcfunction": cast.encode("utf-8"),
        root / f"{name}_spell_start.mcfunction": trail_end.encode("utf-8"),
        root / "function/hit.mcfunction": hit.encode("utf-8"),
    })
    return outputs


def validate_roots(data_pack: Path, resource_pack: Path, image_path: Path) -> None:
    if not data_pack.is_dir() or not (data_pack / "pack.mcmeta").is_file():
        raise GeneratorError(f"Not an HPWW data pack root: {data_pack}")
    if not (data_pack / DEFINITIONS_FILE).is_file():
        raise GeneratorError(f"HPWW cooldown API was not found in: {data_pack}")
    if not (data_pack / CAST_ENTRY_FILE).is_file():
        raise GeneratorError(f"The cooldown API is missing begin_cast in: {data_pack}")
    if not resource_pack.is_dir() or not (resource_pack / "pack.mcmeta").is_file():
        raise GeneratorError(f"Not an HPWW resource pack root: {resource_pack}")
    if not image_path.is_file():
        raise GeneratorError(f"Icon image does not exist: {image_path}")


def check_conflicts(data_pack: Path, resource_pack: Path, name: str, force: bool) -> None:
    if force:
        return
    destinations = [
        data_pack / SPELLS_ROOT / name,
        resource_pack / FONT_ROOT / f"{name}.json",
        resource_pack / TEXTURE_ROOT / name,
    ]
    conflicts = []
    for path in destinations:
        if path.is_file():
            conflicts.append(str(path))
        elif path.is_dir() and any(child.is_file() for child in path.rglob("*")):
            conflicts.append(str(path))
    if conflicts:
        raise GeneratorError(
            "The spell already has generated files:\n- " + "\n- ".join(conflicts)
        )


def atomic_write(path: Path, content: bytes) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    descriptor, temporary_name = tempfile.mkstemp(prefix=f".{path.name}.", dir=path.parent)
    temporary_path = Path(temporary_name)
    try:
        with os.fdopen(descriptor, "wb") as output:
            output.write(content)
        os.replace(temporary_path, path)
    except Exception:
        temporary_path.unlink(missing_ok=True)
        raise


def commit_plan(plan: dict[Path, bytes]) -> None:
    originals: list[tuple[Path, bytes | None]] = []
    try:
        for path, content in plan.items():
            originals.append((path, path.read_bytes() if path.exists() else None))
            atomic_write(path, content)
    except Exception:
        for path, original in reversed(originals):
            if original is None:
                path.unlink(missing_ok=True)
            else:
                atomic_write(path, original)
        raise


def updated_resource_zip(
    archive: Path, resource_pack: Path, plan: dict[Path, bytes]
) -> bytes:
    assets = {
        path.relative_to(resource_pack).as_posix(): content
        for path, content in plan.items()
        if path.is_relative_to(resource_pack)
    }
    output = io.BytesIO()
    try:
        with zipfile.ZipFile(archive) as original:
            metadata = json.loads(original.read("pack.mcmeta"))
            if "pack" not in metadata:
                raise GeneratorError("The selected ZIP has no resource pack metadata.")
            with zipfile.ZipFile(output, "w", zipfile.ZIP_DEFLATED) as updated:
                for entry in original.infolist():
                    if entry.filename not in assets:
                        updated.writestr(entry, original.read(entry))
                for filename, content in assets.items():
                    updated.writestr(filename, content)
    except (zipfile.BadZipFile, KeyError, ValueError) as exc:
        raise GeneratorError(f"Invalid resource pack ZIP: {archive}") from exc
    return output.getvalue()


def build_spell(
    *,
    raw_name: str,
    image_path: Path,
    data_pack: Path,
    resource_pack: Path,
    cooldown: float,
    spell_type: str = "trail",
    drawer_page: int | None = None,
    drawer_slot: int | None = None,
    resource_zip: Path | None = None,
    force: bool = False,
    dry_run: bool = False,
) -> tuple[str, list[Path]]:
    require_pillow()
    name = validate_name(raw_name)
    if spell_type not in SPELL_TYPES:
        raise GeneratorError("Spell type must be Trail or Toggle.")
    display_name = display_name_for(name)
    cooldown_seconds = max(1, math.ceil(cooldown))
    data_pack = data_pack.resolve()
    resource_pack = resource_pack.resolve()
    image_path = image_path.resolve()

    validate_roots(data_pack, resource_pack, image_path)
    if spell_type == "toggle" and not (data_pack / TOGGLE_STATE_FILE).is_file():
        raise GeneratorError(f"Toggle spells require the updated cooldown API in: {data_pack}")
    check_conflicts(data_pack, resource_pack, name, force)

    try:
        with Image.open(image_path) as uploaded:
            active = fit_icon_to_canvas(uploaded, resource_pack)
    except OSError as exc:
        raise GeneratorError(f"Could not read icon image: {image_path}") from exc

    selected = make_selected_icon(active, resource_pack)
    cooldown_frames = make_cooldown_icons(active)
    color_1, color_2, text_color = particle_colors(active)

    plan: dict[Path, bytes] = {}
    plan.update(
        generated_functions(
            data_pack,
            name,
            display_name,
            cooldown_seconds,
            color_1,
            color_2,
            text_color,
            spell_type,
        )
    )

    texture_dir = resource_pack / TEXTURE_ROOT / name
    plan[texture_dir / f"{name}_active.png"] = image_bytes(active)
    plan[texture_dir / f"{name}_selected.png"] = image_bytes(selected)
    for index, frame in enumerate(cooldown_frames, start=1):
        plan[texture_dir / f"{name}_cooldown_{index}.png"] = image_bytes(frame)
    plan[resource_pack / FONT_ROOT / f"{name}.json"] = make_font_json(name)

    # Shared registry edits are planned last so a failed asset write cannot leave
    # the pack pointing at files that were never created.
    plan.update(
        modify_shared_files(data_pack, name, display_name, force, spell_type, chat_color=text_color)
    )
    definitions_path = data_pack / DEFINITIONS_FILE
    definitions, has_drawer = drawer_placement(
        plan[definitions_path].decode("utf-8"), name, drawer_page, drawer_slot
    )
    plan[definitions_path] = definitions.encode("utf-8")
    if has_drawer:
        plan.update(drawer_assets(resource_pack, name, active, selected))
        unlock_path = data_pack / f"data/hpww/advancement/spells/unlocked/{name}_unlocked.json"
        if not unlock_path.exists():
            plan[unlock_path] = json_bytes({"criteria": {"unlock": {"trigger": "minecraft:impossible"}}})

    if resource_zip is not None:
        archive = resource_zip.resolve()
        plan[archive] = updated_resource_zip(archive, resource_pack, plan)
    if not dry_run:
        commit_plan(plan)
    return name, list(plan)


def cli_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Add a bindable starter spell and generate its spell-wheel icons."
    )
    parser.add_argument("--name", help="Spell id, such as stupefy")
    parser.add_argument("--image", type=Path, help="Source PNG/JPG for the spell icon")
    parser.add_argument("--spell-type", type=str.lower, choices=SPELL_TYPES, default="trail",
                        help="Starter behavior: trail (default) or toggle")
    parser.add_argument(
        "--cooldown",
        type=float,
        default=3,
        help="Cooldown in seconds (default: 3; decimals round up)",
    )
    parser.add_argument("--data-pack", type=Path, default=DEFAULT_DATA_PACK)
    parser.add_argument("--resource-pack", type=Path, default=DEFAULT_RESOURCE_PACK)
    parser.add_argument("--drawer-page", type=int, help="Field Guide drawer category, 1-10")
    parser.add_argument("--drawer-slot", type=int, help="Slot within the drawer category, 1-8")
    parser.add_argument("--resource-zip", type=Path, help="Update an installed resource pack ZIP with the generated assets")
    parser.add_argument("--force", action="store_true", help="Rebuild an existing spell")
    parser.add_argument("--dry-run", action="store_true", help="Validate and list changes only")
    return parser


def launch_gui() -> int:
    try:
        import tkinter as tk
        from tkinter import filedialog, messagebox, ttk
    except ImportError:
        print("Tkinter is unavailable. Run this script with --name and --image instead.")
        return 2

    root = tk.Tk()
    root.title("HPWW Spell Generator")
    root.resizable(False, False)

    name_value = tk.StringVar()
    image_value = tk.StringVar()
    spell_type_value = tk.StringVar(value="Trail")
    drawer_page_value = tk.StringVar()
    drawer_slot_value = tk.StringVar()
    update_zip_value = tk.BooleanVar(value=PROFILE_RESOURCE_ZIP.is_file())

    frame = ttk.Frame(root, padding=18)
    frame.grid(sticky="nsew")
    ttk.Label(frame, text="Spell name").grid(row=0, column=0, sticky="w")
    name_entry = ttk.Entry(frame, textvariable=name_value, width=44)
    name_entry.grid(row=1, column=0, columnspan=2, sticky="ew", pady=(3, 12))

    ttk.Label(frame, text="Icon image").grid(row=2, column=0, sticky="w")
    image_entry = ttk.Entry(frame, textvariable=image_value, width=44)
    image_entry.grid(row=3, column=0, sticky="ew", pady=(3, 14))

    def choose_image() -> None:
        chosen = filedialog.askopenfilename(
            title="Choose spell icon",
            filetypes=[
                ("Image files", "*.png *.jpg *.jpeg *.webp"),
                ("All files", "*.*"),
            ],
        )
        if chosen:
            image_value.set(chosen)

    ttk.Button(frame, text="Browse...", command=choose_image).grid(
        row=3, column=1, padx=(8, 0), pady=(3, 14)
    )
    ttk.Label(frame, text="Spell type").grid(row=4, column=0, sticky="w")
    ttk.Combobox(frame, textvariable=spell_type_value, values=("Trail", "Toggle"),
                 state="readonly", width=16).grid(row=5, column=0, sticky="w", pady=(3, 12))
    ttk.Label(frame, text="Drawer page (optional)").grid(row=6, column=0, sticky="w")
    ttk.Label(frame, text="Drawer slot (optional)").grid(row=6, column=1, sticky="w")
    ttk.Combobox(frame, textvariable=drawer_page_value, values=("", *range(1, 11)),
                 state="readonly", width=8).grid(row=7, column=0, sticky="w", pady=(3, 12))
    ttk.Combobox(frame, textvariable=drawer_slot_value, values=("", *range(1, 9)),
                 state="readonly", width=8).grid(row=7, column=1, sticky="w", pady=(3, 12))
    if PROFILE_RESOURCE_ZIP.is_file():
        ttk.Checkbutton(frame, text="Update the Modrinth 26.3 resource pack ZIP",
                        variable=update_zip_value).grid(row=8, column=0, columnspan=2, sticky="w")

    def create_spell() -> None:
        try:
            name, paths = build_spell(
                raw_name=name_value.get(),
                image_path=Path(image_value.get()),
                data_pack=DEFAULT_DATA_PACK,
                resource_pack=DEFAULT_RESOURCE_PACK,
                cooldown=3,
                spell_type=spell_type_value.get().lower(),
                drawer_page=int(drawer_page_value.get()) if drawer_page_value.get() else None,
                drawer_slot=int(drawer_slot_value.get()) if drawer_slot_value.get() else None,
                resource_zip=PROFILE_RESOURCE_ZIP if update_zip_value.get() else None,
            )
        except (GeneratorError, OSError) as exc:
            messagebox.showerror("Could not create spell", str(exc), parent=root)
            return

        bind_command = (
            "function hpww:main/spells/function/api/bind_spell/api/bind "
            f'{{spell_name:"{name}",slot:1,page:1}}'
        )
        messagebox.showinfo(
            "Spell created",
            f"Created {name} ({spell_type_value.get()}, {len(paths)} files updated).\n\n" +
            (f"Drawer page {drawer_page_value.get()}, slot {drawer_slot_value.get()}.\n"
             "Reload the datapack and resource pack. Unlock for testing with:\n"
             f"/advancement grant @s only hpww:spells/unlocked/{name}_unlocked"
             if drawer_page_value.get() else f"Run /reload, then bind it with:\n/{bind_command}"),
            parent=root,
        )

    ttk.Button(frame, text="Create Spell", command=create_spell).grid(
        row=9, column=0, columnspan=2, sticky="ew", pady=(8, 0)
    )
    name_entry.focus_set()
    root.mainloop()
    return 0


def main(argv: list[str] | None = None) -> int:
    argv = sys.argv[1:] if argv is None else argv
    relaunched_result = relaunch_with_pillow(argv)
    if relaunched_result is not None:
        return relaunched_result

    if not argv:
        return launch_gui()

    parser = cli_parser()
    args = parser.parse_args(argv)
    if not args.name or not args.image:
        parser.error("--name and --image must be supplied together")

    try:
        name, paths = build_spell(
            raw_name=args.name,
            image_path=args.image,
            data_pack=args.data_pack,
            resource_pack=args.resource_pack,
            cooldown=args.cooldown,
            spell_type=args.spell_type,
            drawer_page=args.drawer_page,
            drawer_slot=args.drawer_slot,
            resource_zip=args.resource_zip,
            force=args.force,
            dry_run=args.dry_run,
        )
    except (GeneratorError, OSError) as exc:
        parser.exit(1, f"error: {exc}\n")

    action = "Would update" if args.dry_run else "Updated"
    print(f'{action} {len(paths)} files for spell "{name}":')
    for path in paths:
        print(f"  {path}")
    if not args.dry_run and args.drawer_page is not None:
        print(f"\nDrawer page {args.drawer_page}, slot {args.drawer_slot}.")
        print("Reload the datapack and resource pack. Unlock for testing with:")
        print(f"/advancement grant @s only hpww:spells/unlocked/{name}_unlocked")
    elif not args.dry_run:
        print("\nRun /reload, then bind it with:")
        print(
            "/function hpww:main/spells/function/api/bind_spell/api/bind "
            f'{{spell_name:"{name}",slot:1,page:1}}'
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
