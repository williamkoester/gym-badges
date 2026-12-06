# Gym Badges (datapack + resource pack, Minecraft 1.21.1)

- `datapack/Gym Badges/` goes on the **server**: `<world>/datapacks/`, then run `/reload`.
- `resourcepack/Gym Badges/` holds the **art**. Players get it automatically if you set it as the
  server resource pack (see below). Otherwise each player puts it in their `resourcepacks` folder.

## Giving a badge
```
/function gymbadges:give {badge:"jungle", player:"Steve"}
/function gymbadges:give {badge:"jungle", player:"@p"}
```
The badge says "Awarded to Steve" in its tooltip. Admins can also spawn one with `/loot give @s loot gymbadges:badge/jungle`.

## Gym leaders giving badges (no op needed)
1. An admin makes someone a leader (run it again with another gym to give them several):
   `/function gymbadges:make_leader {player:"Alex", gym:"jungle"}`
2. After a challenger wins, the leader stands within 5 blocks of them and types `/trigger givebadge`.
   This shows a clickable list of the leader's gyms. Click one to give that badge to the nearest other player.
3. Shortcut: `/trigger givebadge set <gym number>` gives that badge right away (Jungle Gym = 3).
   Plain `/trigger givebadge` counts as gym 1, which no gym uses right now, so it just shows the menu.

To remove a leader: `/function gymbadges:remove_leader {player:"Alex", gym:"jungle"}`
(This also removes their leader status. If they still lead another gym, run make_leader for it again.)

## Adding a new badge (example: "stone")
1. **Art:** draw a 16x16 PNG and save it as
   `resourcepack/Gym Badges/assets/gymbadges/textures/item/badge/stone.png`
2. **Model:** copy `assets/gymbadges/models/item/badge/jungle.json` to `stone.json` and change `jungle` to `stone` inside it.
3. **Hook it up:** in `assets/minecraft/models/item/disc_fragment_5.json`, add a line with the **next unused number**:
   `{ "predicate": { "custom_model_data": 1004 }, "model": "gymbadges:item/badge/stone" }`
   Keep the list sorted by number, smallest first.
4. **Badge info:** copy `datapack/.../loot_table/badge/jungle.json` to `stone.json`. Change
   `custom_model_data` to the same number (1004), plus the name, color and description. (The Gym Leader line fills itself in with whoever gives the badge.)
5. **Let its leader give it:** give the gym the next number (4). Copy an existing line in `function/pick.mcfunction` and another in `function/menu.mcfunction`, then change the name and number in both.
6. Run `/reload` on the server and send everyone the updated resource pack.

Valid colors: black, dark_blue, dark_green, dark_aqua, dark_red, dark_purple, gold, gray, dark_gray,
blue, green, aqua, red, light_purple, yellow, white, or a hex code like "#ff8800".
Want the badge to shimmer? Add `"minecraft:enchantment_glint_override": true` to its `components`.

## Server resource pack (so nobody downloads anything)
1. Run `make-zips.ps1`. It creates `dist/GymBadges-resourcepack.zip` and prints its SHA-1.
2. Upload the zip somewhere with a **direct download link** (for example, a GitHub release asset).
3. In `server.properties`:
   ```
   resource-pack=<direct link to the zip>
   resource-pack-sha1=<the printed sha1>
   require-resource-pack=false
   ```
4. After you change the art, re-upload the zip and update the sha1. Otherwise players keep the old cached copy.

Note: each badge is a re-skinned *Disc Fragment*. Nine identical badges could be crafted into a music
disc, so don't do that :)
