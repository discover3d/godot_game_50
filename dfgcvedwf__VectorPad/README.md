# VectorPad — Interactive Vector2 Pad for Godot 4 Inspector

[![Releases](https://img.shields.io/badge/Release-Download-blue?logo=github)](https://github.com/dfgcvedwf/VectorPad/releases)

A compact Godot 4 inspector plugin that renders any Vector2 field as an interactive 2D pad with a grid. Hover, drag, and enter values directly in the inspector. Use it to tune offsets, positions, velocities, UVs, and any Vector2 property with direct visual feedback.

- Platform: Godot 4.x
- Type: Editor plugin (addons)
- Language: GDScript
- License: MIT

Table of contents
- Features
- Screenshots
- Installation
- Using the pad
- API & plugin hooks
- Customization
- Controls and shortcuts
- Examples
- Troubleshooting
- Contributing
- License
- Acknowledgements

Features
- Replace Vector2 fields with a compact 2D pad inside the inspector.
- Grid render with configurable spacing and opacity.
- Click and drag to change X and Y values.
- Keyboard input and numeric fields for precise values.
- Snap to grid, clamp ranges, and symmetric mode.
- Live preview in the 2D viewport when a property links to a Node2D or Control.
- Small footprint and minimal dependencies.

Screenshots
![VectorPad in the Godot inspector](https://raw.githubusercontent.com/godotengine/godot/master/doc/images/icon.svg)  
(Screenshot shows a Vector2 pad inside the inspector. The pad displays a grid, crosshair, and numeric input. Replace this with your project screenshot.)

Installation

1. Download the release file from the releases page.  
   Download and execute the file at: https://github.com/dfgcvedwf/VectorPad/releases

2. Unpack the archive if it is an archive (zip or tar.gz). The package contains an addons/VectorPad folder.

3. Move the addons/VectorPad folder into your project root so that the path looks like:
   project_root/addons/VectorPad/

4. Open your project in Godot 4. In the Editor, go to Project > Project Settings > Plugins. Enable the VectorPad plugin.

5. If the release file is an installer script, run the script as described in the release notes. If it installs into the engine editor, restart Godot after install.

If you use a template project or share the plugin across multiple projects, you can store the plugin in the engine editor folder or install it per-project under addons.

Using the pad

- Attach the plugin and open any scene.
- Select a node with a Vector2 property in the inspector (examples: position, offset, custom Vector2 export).
- The inspector shows the VectorPad widget in place of the default numeric fields.
- Click inside the pad to set the vector by pointing.
- Drag the crosshair to change values interactively.
- Use the numeric fields at the bottom of the pad to type exact values.
- Toggle snap or enter a snap value to move in steps.
- Toggle clamp and enter min and max ranges for X and Y.

API & plugin hooks

VectorPad registers as an EditorProperty for Vector2. It exposes a small API for project scripts or other plugins that need to control its behavior.

Key classes and signals
- EditorPlugin: registers the property editor.
- EditorPropertyVectorPad: the actual UI control.
- Signals:
  - value_changed(Vector2 value) — emitted when the pad updates the value.
  - drag_started() — emitted when a drag begins.
  - drag_ended() — emitted when a drag ends.

Public methods on the editor property (usable from other editor scripts)
- set_snap(float snap_value): set grid snap in world units.
- set_grid_spacing(float spacing): set the grid spacing for the pad.
- set_grid_opacity(float opacity): set the grid opacity (0.0 - 1.0).
- set_clamp(Rect2 rect): clamp positions to a rect (x, y, width, height).
- set_symmetric(bool on): enable symmetric mode where origin centers in the pad.

Example: listen for changes from an editor script
- Attach an EditorScript in your project.
- Query the inspector for the property editor instance and connect the value_changed signal.
- Use the new Vector2 to update a preview node or log values.

Customization

Config options live inside the plugin folder and in the EditorPlugin settings once loaded. You can override defaults with a global config file in addons/VectorPad/config.cfg or set properties per-node using metadata.

Appearance
- Grid color and thickness are configurable.
- Crosshair style uses theme colors by default. You can supply a custom theme for tighter UI matching.
- Size: the pad adapts to the inspector column width. You can set a fixed size via the plugin config.

Behavior
- Snap: set per-pad snap or global snap in config.
- Clamp: set per-pad clamp via metadata on exported properties.
- Sensitivity: set drag sensitivity for fine control.

To add pad behavior for custom types
- The plugin registers for plain Vector2 fields. If you have a custom Resource that hides fields, export the Vector2 field and use metadata to force the EditorProperty.
- Add a small glue script that sets metadata on the exported variable:
  export(Vector2) var target = Vector2(0,0) setget _set_target
  func _set_target(v):
    target = v
    set_meta("editor/vectorpad", true)

Controls and shortcuts

Mouse
- Left-click inside pad: set X,Y to clicked point.
- Left-drag: move crosshair and update values.
- Right-click: center pad (resets to origin).
- Middle-click: begin panning the pad (if enabled).

Keyboard
- Arrow keys: nudge X or Y by one step (based on snap).
- Shift + Arrow: nudge by 10x step.
- Enter: focus numeric input.
- Esc: cancel drag and revert to last saved value.

Touch
- Single-finger drag: move the crosshair.
- Two-finger pinch: zoom pad (if zoom is enabled in config).

Examples

Example 1 — Position tuning for Node2D
- Export a Vector2 in a script controlling a Node2D.
- Use the pad to place the node visually while watching the 2D viewport.
- Snap on to keep the node on a grid.

Example 2 — UV offset for a shader
- Export Vector2 for a shader parameter.
- Tune U and V offset using the pad to match texture coordinates.

Example 3 — Procedural placement
- For a tool script that spawns instances, expose offset as a Vector2.
- Use the pad during edit time to preview spawn offsets.

Troubleshooting

- The plugin does not appear in the inspector
  - Confirm the VectorPad plugin is enabled in Project > Project Settings > Plugins.
  - Confirm your property is a Vector2 export. If it is buried inside a Resource, expose it with export(Vector2).
  - Restart the editor after install if you installed the plugin while Godot ran.

- The pad shows incorrect values
  - Check for clamping metadata or a tool script editing the value.
  - Confirm the pad config does not force a different scale or offset.

- Release file will not run or install
  - Refer to the release notes for the release file type. If the release includes an installer script, run the script per the instructions included in the release asset.
  - After running the installer, restart Godot.

Download and releases
Download and execute the file at: https://github.com/dfgcvedwf/VectorPad/releases  
Check the release notes for platform-specific instructions and installer details.

Contributing

- Fork the repository and create a feature branch.
- Keep changes small and focused.
- Add tests for logic where appropriate.
- Run the editor in tool mode to test editor scripts.
- Open a pull request with a clear description and steps to test.

Guidelines
- Use GDScript style consistent with Godot docs.
- Avoid breaking changes to the registered EditorProperty API.
- Document public methods on EditorPropertyVectorPad.

License

This project uses the MIT license. See LICENSE.md in the repo for the full text.

Acknowledgements

- Godot Engine for the editor API and extensible inspector.
- Community contributors who test editor plugins and report issues.

Changelog

See the Releases page for a full changelog and binary assets: https://github.com/dfgcvedwf/VectorPad/releases

Links
- Project releases: https://github.com/dfgcvedwf/VectorPad/releases
- Godot docs: https://docs.godotengine.org/en/stable/
- Editor plugins guide: https://docs.godotengine.org/en/stable/tutorials/plugins/editor/index.html

Happy editing and precise vector control.