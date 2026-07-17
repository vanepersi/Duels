# Duels (Genesiverse Club)

Paper **26.1.2+** build of [Duels Optimised](https://modrinth.com/plugin/duels-optimised) (Realizedd Duels fork) for the Genesiverse Club server.

## Why this exists

The Club `plugins/Duels/` data folder is **Realizedd Duels** format (`arenas.json`, `kits.json`, `lang.yml`, `users/`).  
Someone previously uploaded **Dartanman Duels 4.0.6** as `Duels-3.6.4.jar`. That plugin:

1. Does not match the Realizedd data format
2. Shades an old NBT-API and **disables itself** on Paper 26.1.2 (`NBT-API wasn't initialized properly`)

This repo replaces that with Duels Optimised **7.5-paper26**, compiled against Paper API 26.1.2.

## Build

Requires Java **25** (`/opt/homebrew/opt/openjdk@25`).

```bash
export JAVA_HOME=/opt/homebrew/opt/openjdk@25
export PATH="$JAVA_HOME/bin:$PATH"
./gradlew clean build
```

Output: `out/Duels-Optimised-7.5-paper26.jar` (also copied to `dist/Duels-7.5-paper26.jar`).

## Deploy (Club / FileZilla tunnel)

FileZilla site **Genesi / Club** → `127.0.0.1:2022`.

```bash
./scripts/deploy-club.sh
# or with config restore:
./scripts/deploy-club.sh dist/Duels-7.5-paper26.jar --restore-config
```

Install as `plugins/Duels-7.5-paper26.jar`. Keep the `plugins/Duels/` folder. Restart the server (or reload carefully).

## Arenas / maps

Multiverse still lists worlds such as `2v2_map-1` and `2v2_map-2`, but those world folders were **not** present on Club at deploy time, and `arenas.json` / `kits.json` were empty.

After the plugin loads cleanly:

1. Ensure duel map worlds exist and are loaded (Multiverse / FAWE)
2. `/duels create <name>` → set positions → enable
3. `/duels kit create <name>` (or kit editor)
4. Optionally `/duels queue create …`

Player stats in `plugins/Duels/users/` were preserved.

## Commands

Registered at runtime from `commands.yml` (defaults): `/duel`, `/queue`, `/spectate`, `/duels`, `/kit`, `/party`.

## Upstream

Based on [dumbo-the-developer/Duels](https://github.com/dumbo-the-developer/Duels) (GPL-3.0).
