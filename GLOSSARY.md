# dots

Dotfiles for macOS and Linux (Omarchy / Arch first), installed one opt-in bundle at a time by the `dots` command.

## Language

### Bundles

**Bundle**:
One app's or concern's self-contained unit: its packages, config files, and setup, installed or removed as a whole.
_Avoid_: package, module, plugin, stow package

**Bundle file**:
The `bundle.sh` that declares a bundle: what it installs, on which OS, what it needs, and its hooks.
_Avoid_: manifest, recipe

**Hook**:
A step a bundle runs itself: after it is installed (`on_install`) or before it is removed (`on_remove`).
_Avoid_: script, callback, post-install

**Dependency**:
Another bundle that must be installed first.
_Avoid_: requirement, prerequisite

**Conflict**:
Another bundle that can't be installed alongside this one.

**Profile**:
A named list of bundles for one kind of machine, installed together with `dots install @<name>`.
_Avoid_: preset, group, set

**Bundle aliases**:
The shell aliases and functions a bundle brings for its own tool; they exist only while the bundle is installed.
_Avoid_: parked aliases, global aliases

### Config files

**OS layer**:
A folder of config files inside a bundle that applies on every OS (`home`) or only on one (`home.arch`, `home.macos`).
_Avoid_: platform folder, variant

**Home tree**:
The OS layers that land in the user's home folder.

**System tree**:
The OS layers that land outside the home folder (`system`, `system.arch`, `system.macos`), installed with admin rights.
_Avoid_: root files, etc files

**Link**:
A symlink from where an app expects a config file to the file in the repo; the repo copy is the live config.
_Avoid_: copy, install, deploy

**Fold**:
Linking a whole folder with one link instead of linking each file inside it.
_Avoid_: collapse, merge

**No-fold path**:
A folder that is never folded, because the app writes its own files into it.

**Replace path**:
An existing real folder that gets backed up and replaced by one link to the bundle's folder.

**Backup**:
Whatever a link displaced, moved aside so nothing is lost.

### Look

**Themed template**:
A config file with colour placeholders that Omarchy fills from its current theme, so the app follows theme switches.
_Avoid_: theme file, skin
