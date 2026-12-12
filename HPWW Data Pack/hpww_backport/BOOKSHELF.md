# Bookshelf Backport

This overlay adapts the bundled Gunivers Bookshelf Hitbox, Raycast, and View modules to Minecraft 1.21.11 through 26.2. It uses the same public function tags, callback contract, and hitbox data as the base modules.

- Hitbox loot entries and predicates use the legacy schema. Block groups that include materials introduced after 1.21.11 use optional tag entries so their shapes are still available on later versions without breaking earlier ones.
- Raycast's entity-ID predicate and View's inline predicates use the legacy condition key. The `hpww_bookshelf_pre_26_2` overlay replaces only the two View look-at functions with the older player predicate and NBT tag test.

Bookshelf is copyright Gunivers and licensed under the [Mozilla Public License 2.0](https://www.mozilla.org/MPL/2.0/). The modified Bookshelf sources in both overlays are provided under the same license.
