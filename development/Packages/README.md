# Building Dracon Familiar packages

Run all commands from `development\Packages`.

## Skins

```powershell
deppth2 hadespack-3d -s .\ModsNikkelMHadesBiomesSnakeFamiliar_source -t ModsNikkelMHadesBiomesSnakeFamiliar.pkg
```

The package is named after the familiar ID so the game's native package loader can find it.
Copy the built Skins `.pkg` to `data\Content\Packages`.

## Art and Crossroads

The `_source` suffix keeps input and generated atlas folder names distinct - build the 1080p packages first:

```powershell
deppth2 hadespack -c BC7 -s .\NikkelM-Dracon_FamiliarArt_source -t NikkelM-Dracon_FamiliarArt
deppth2 hadespack -c BC7 -s .\NikkelM-Dracon_FamiliarCrossroads_source -t NikkelM-Dracon_FamiliarCrossroads
```

Copy each package's `.pkg` and `.pkg_manifest` to `data\Content\Packages\1080p` before building 720p - both use the same output filenames.
Don't copy the generated atlas folders for either tier.

For 720p, reuse the same `_source` folders with `--lowres`:

```powershell
deppth2 hadespack -c BC7 -s .\NikkelM-Dracon_FamiliarArt_source -t NikkelM-Dracon_FamiliarArt --lowres
deppth2 hadespack -c BC7 -s .\NikkelM-Dracon_FamiliarCrossroads_source -t NikkelM-Dracon_FamiliarCrossroads --lowres
```

Copy each package's `.pkg` and `.pkg_manifest` to `data\Content\Packages\720p`.
