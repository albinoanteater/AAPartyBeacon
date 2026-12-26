# AAPartyBeacon (WoW Forever)

A personal fork of [PartyBeacon by QapHub](https://github.com/QapHub/PartyBeacon), for me and my friends. Changes from the original:
- Turning test mode off puts friendly NPC nameplates back the way you had them.
- NPCs keep their names and titles while you're grouped; only other players' (and their pets') nameplates are hidden.
- Enemies keep their names out of combat, with a choice of names, nameplates or hidden.
- `/pb gamenames on` works with any beacon style, not just Names only.

**Coming from PartyBeacon?** Delete the old `PartyBeacon` folder first. Running both makes them fight over nameplates. Settings start fresh.

Puts a beacon and a big, bright name tag over your party members' heads so you
can pick them out of a crowd of players and NPCs.

`/pb` opens the options. `/pb test` previews it on your current target while solo.
You can also bind a toggle key under Key Bindings > AddOns.

## Options

**Names only** (`/pb names on`, or the checkbox at the top of `/pb`)
- Just a big name over party members in the colour you choose. No beacon, no health bars, and other players' nameplates are hidden.
- Your other settings are kept and come back when you turn it off.
- The game draws its own floating names itself and has no setting to colour them for party members, so this uses an invisible nameplate to carry the coloured name.

**Over their head**
- Beacon style: arrow, chevrons, gem, light pillar, raid icon (only you see it), Hunter's Mark icon, or none
- Beacon colour: different per member, class colour, custom colour, or rainbow
- Size, lift above the name, bob, glow, pulse

**Name tag**
- Big name above their head in its own colour: per member, class, custom, or rainbow
- Size and outline

**Nameplates**
- Turns friendly player nameplates and "always show nameplates" on while you're grouped, and puts your settings back when you leave or log out (WoW Forever only shows nameplates in combat unless "always show" is on).
- Hides other friendly players' nameplates (and their pets') so your party stands out. NPCs and your target are never hidden
- Can hide Blizzard's bar on party members, leaving only the beacon and name
- Can hide the game's own floating names for friendly players while you're grouped (`/pb gamenames on`). They come back when you leave group or log out
- Shows NPCs' floating names and titles instead of nameplates while you're grouped (`/pb npcnames off` to leave them alone). With this on, preview test mode on a friendly player, not an NPC
- Enemies while you're grouped (`/pb enemies names|plates|hide`): floating names with nameplates in combat (default), nameplates all the time, or hidden unless you target or fight them
- Click-through friendly plates, max nameplate range, whole raid or just your subgroup

**Shared world markers** (off by default)
- Puts real raid icons (star, circle...) on party members. The whole group sees them.
- Never takes an icon that's already on something it can see, never re-places an icon someone moved, and only clears icons it placed.

## Troubleshooting
- `/pb test` then target someone: if there's nothing to draw on, it says why in chat.
- `/pb debug` prints the client version, the nameplate settings and the last error. Errors are also saved in `WTF\Account\<account>\SavedVariables\AAPartyBeacon.lua` on `/reload` or logout.

## Limits
- Beacons and name tags are drawn on nameplates, because that's the only way an addon can attach anything to a character in the world. They show only when that person's nameplate is on screen and in range.
- **Inside dungeons and raids the game blocks addons from friendly nameplates**, so beacons and name tags can't show there. Use the shared world markers (`/pb markers instance`) for dungeons.
- The game has no way to outline or recolour a character's model, so this addon doesn't do that.

## Files
- `Core.lua`: settings, roster, nameplate settings, world markers, slash commands
- `Beacon.lua`: draws the overlays on nameplates
- `Options.lua`: the `/pb` window
- `Media/`: textures (made by `tools/make-media.js`)
- `tests/`: headless tests: `npm install fengari`, then `node tests/run.js tests/test.lua`

## Install
1. Download [AAPartyBeacon.zip](https://github.com/albinoanteater/AAPartyBeacon/releases/latest/download/AAPartyBeacon.zip) (always the latest version).
2. Extract it into `World of Warcraft\_forever_\Interface\AddOns\`, so the path ends in `AddOns\AAPartyBeacon\AAPartyBeacon.toc`.
3. Restart the game.

Don't use Code > Download ZIP: its folder is called `AAPartyBeacon-main`, and WoW won't load it under that name.

## Release
Set the new version in `AAPartyBeacon.toc` and `Core.lua`, commit, then push a matching tag such as `v1.1.0-aa.4`. GitHub Actions tests, zips and publishes it.

## License
MIT, see [LICENSE](LICENSE).
