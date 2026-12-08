# Emit native text components, or provide the same components to the overlay.
# Rewind 48 px after each slot, then restore the remaining advance after its mouse badge.
$$(output) [\
    {"text":"\u$(slot_1)","font":"hpww:$(slot_1_font)","shadow_color":0}, {"translate":"space.-48","font":"minecraft:default","extra":[{"text":"\uE041","font":"hpww:custom_glyphs","shadow_color":0},{"translate":"space.36"}]}, {"text":"\uEA0A","font":"hpww:custom_glyphs","shadow_color":0}, \
    {"text":"\u$(slot_2)","font":"hpww:$(slot_2_font)","shadow_color":0}, {"translate":"space.-48","font":"minecraft:default","extra":[{"text":"\uE040","font":"hpww:custom_glyphs","shadow_color":0},{"translate":"space.35"}]}, {"text":"\uEA0A","font":"hpww:custom_glyphs","shadow_color":0}, \
    {"text":"\u$(slot_3)","font":"hpww:$(slot_3_font)","shadow_color":0}, {"translate":"space.-48","font":"minecraft:default","extra":[{"text":"\uE042","font":"hpww:custom_glyphs","shadow_color":0},{"translate":"space.35"}]}, {"text":"\uEA0A","font":"hpww:custom_glyphs","shadow_color":0}, \
    {"text":"\u$(slot_4)","font":"hpww:$(slot_4_font)","shadow_color":0}, {"translate":"space.-48","font":"minecraft:default","extra":[{"text":"\uE043","font":"hpww:custom_glyphs","shadow_color":0},{"translate":"space.35"}]}, \
    {"text":"\uE03$(selected_page_number)","font":"hpww:custom_glyphs","shadow_color":0}, {"translate":"space.-45","font":"minecraft:default"}, {"text":"\uE01$(protego_value)","shadow_color":0,"font":"hpww:custom_glyphs"}]
