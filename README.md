# Lucky Block

A lucky block mod for Cataclysm: Bright Nights using LUA (and an example addon mod). This is intended to be a copy of the minecraft lucky block mod, but with cataclysm flavor of course.
Each lucky block can be inspected to check it's luck index before opening. This skews the result either in your favor or towards your death. You can always just open them without checking, though.

<img width="1914" height="1080" alt="image" src="https://github.com/user-attachments/assets/cbf66d7f-7fc5-4b1d-aea2-fef676c9befa" />

---

## Effects

<details>
<summary>**SPOILER: EFFECTS**</summary>
  
- Fruit Ninja
  
- Man's Best Friend

- Chud Horde

- Nothing!

- Shoggoth Spawn

- Drug Stash

- Healing Light

- Evolved Mutant Spawn

- Man's Best Friend (Cat Version)

- Chickenbot Spawn

- Power Armor Gift

- Hotdog Rain

- Portal

- Bondage Suit

- Clown Suit

- Furry Suit

- Money Rain

- Slot Machine & ATM

- Dancing Pole

- Nether Attention

- Bee Swarm

- Body Pillow

- Fungal Juggernaut Spawn

- Triffid Queen Spawn

- Horse Friend

- Haulerbot Friend

- Mininuke Hack Spawn

- Blinkie Rain

- Beartrap Rain

- Budget Insuls

- Zombie Horde

- Skeleton Horde

- Blind (1 Hour)

- Hallucination (1 Hour)

- Rock Vomit

- Anvil Rain

- Fire Burst

- Firefighter Gear

- Table Rain

- Feral Maid Horde

</details>

---

## Addons

To create additional effects:
Start by making a copy of the "lucky_block_addon" folder, and rename it to whatever you'd like. This will serve as the base for your custom addon. 
Be sure to update the modinfo.json so that the name, identifier, and description match your new addon.

In main.lua, locate the example "modded" entry. Copy this block and adjust the values for the luck bias and weight to define how your effect interacts with the overall luck index system. The bias tilts the outcome toward good or bad events, while the weight determines how frequently this effect shows up compared to others.
Once that’s set, edit the action function to implement the actual result of your new effect. This is where you can get creative: spawn enemies, generate loot, trigger weather events, or even warp the player into strange situations.

Save your changes, enable the addon, and test it in-game to make sure it behaves as expected (you can hot-reload lua using debug menu > C to test effect changes).
