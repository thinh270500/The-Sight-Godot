This file is a merged representation of the entire codebase, combined into a single document by Repomix.

# File Summary

## Purpose
This file contains a packed representation of the entire repository's contents.
It is designed to be easily consumable by AI systems for analysis, code review,
or other automated processes.

## File Format
The content is organized as follows:
1. This summary section
2. Repository information
3. Directory structure
4. Repository files (if enabled)
5. Multiple file entries, each consisting of:
  a. A header with the file path (## File: path/to/file)
  b. The full contents of the file in a code block

## Usage Guidelines
- This file should be treated as read-only. Any changes should be made to the
  original repository files, not this packed version.
- When processing this file, use the file path to distinguish
  between different files in the repository.
- Be aware that this file may contain sensitive information. Handle it with
  the same level of security as you would the original repository.

## Notes
- Some files may have been excluded based on .gitignore rules and Repomix's configuration
- Binary files are not included in this packed representation. Please refer to the Repository Structure section for a complete list of file paths, including binary files
- Files matching patterns in .gitignore are excluded
- Files matching default ignore patterns are excluded
- Files are sorted by Git change count (files with more changes are at the bottom)

# Directory Structure
```
.editorconfig
.gitattributes
.gitignore
addons/ziva_agent/bin/windows_x86_64/~libziva_agent.windows.release.x86_64.dll
addons/ziva_agent/bin/windows_x86_64/libziva_agent.windows.release.x86_64.dll
addons/ziva_agent/icon.svg
addons/ziva_agent/icon.svg.import
addons/ziva_agent/LICENSE.md
addons/ziva_agent/manifest.json
addons/ziva_agent/README.md
addons/ziva_agent/scripts/.gdignore
addons/ziva_agent/scripts/devlog_capture.gd
addons/ziva_agent/scripts/devlog_editor_recorder.gd
addons/ziva_agent/scripts/ziva_input_harness.gd
addons/ziva_agent/ziva_agent.gdextension
addons/ziva_agent/ziva_agent.gdextension.uid
auto_occluder.gd
auto_occluder.gd.uid
autoload/GameState.gd
autoload/GameState.gd.uid
autoload/Net.gd
autoload/Net.gd.uid
debug_hud.gd
debug_hud.gd.uid
flashlight.gd
flashlight.gd.uid
icon.svg
icon.svg.import
levels/factory/test_level.tscn
levels/factory/test_level.tscn3465130115.tmp
monsters/light_reaction.gd
monsters/light_reaction.gd.uid
monsters/stalker_v0.gd
monsters/stalker_v0.gd.uid
monsters/stalker.tscn
monsters/test_monster.tscn
monsters/threat_config.gd
monsters/threat_config.gd.uid
player/ambient_light.gd
player/ambient_light.gd.uid
player/flashlight.tscn
player/player.gd
player/player.gd.uid
player/player.tscn
player/threat_system.gd
player/threat_system.gd.uid
project.godot
test_monster.gd
test_monster.gd.uid
ui/debug_hud.tscn
```

# Files

## File: .editorconfig
````
root = true

[*]
charset = utf-8
````

## File: .gitattributes
````
# Normalize EOL for all files that Git considers text files.
* text=auto eol=lf
````

## File: .gitignore
````
# Godot 4+ specific ignores
.godot/
/android/
````

## File: addons/ziva_agent/icon.svg
````xml
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<svg
   width="16"
   height="16"
   version="1.1"
   id="svg1"
   sodipodi:docname="icon.svg"
   inkscape:version="1.4.3 (0d15f75042, 2025-12-25)"
   xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
   xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
   xmlns="http://www.w3.org/2000/svg"
   xmlns:svg="http://www.w3.org/2000/svg">
  <defs
     id="defs1" />
  <sodipodi:namedview
     id="namedview1"
     pagecolor="#ffffff"
     bordercolor="#000000"
     borderopacity="0.25"
     inkscape:showpageshadow="2"
     inkscape:pageopacity="0.0"
     inkscape:pagecheckerboard="0"
     inkscape:deskcolor="#d1d1d1"
     inkscape:zoom="32.880465"
     inkscape:cx="10.021148"
     inkscape:cy="5.9913994"
     inkscape:window-width="1707"
     inkscape:window-height="995"
     inkscape:window-x="0"
     inkscape:window-y="0"
     inkscape:window-maximized="1"
     inkscape:current-layer="svg1" />
  <path
     fill="#e0e0e0"
     d="M 1.6859564,1.4033298 H 14.314044 v 2.19889 L 4.8429782,12.39778 h 9.4710658 v 2.19889 H 1.6859564 V 12.39778 L 11.157022,3.6022198 H 1.6859564 Z"
     id="path1"
     style="stroke-width:1.07563" />
</svg>
````

## File: addons/ziva_agent/icon.svg.import
````
[remap]

importer="texture"
type="CompressedTexture2D"
uid="uid://cmo36oe20ygy4"
path="res://.godot/imported/icon.svg-092e97b879f73eb599fff18ea13f23cb.ctex"
metadata={
"vram_texture": false
}

[deps]

source_file="res://addons/ziva_agent/icon.svg"
dest_files=["res://.godot/imported/icon.svg-092e97b879f73eb599fff18ea13f23cb.ctex"]

[params]

compress/mode=0
compress/high_quality=false
compress/lossy_quality=0.7
compress/uastc_level=0
compress/rdo_quality_loss=0.0
compress/hdr_compression=1
compress/normal_map=0
compress/channel_pack=0
mipmaps/generate=false
mipmaps/limit=-1
roughness/mode=0
roughness/src_normal=""
process/channel_remap/red=0
process/channel_remap/green=1
process/channel_remap/blue=2
process/channel_remap/alpha=3
process/fix_alpha_border=true
process/premult_alpha=false
process/normal_map_invert_y=false
process/hdr_as_srgb=false
process/hdr_clamp_exposure=false
process/size_limit=0
detect_3d/compress_to=1
svg/scale=1.0
editor/scale_with_editor_scale=false
editor/convert_colors_with_editor_theme=false
````

## File: addons/ziva_agent/LICENSE.md
````markdown
# Proprietary License

Copyright (c) 2025-2026 Zivash, Inc. All rights reserved.

This asset and its contents are proprietary to Ziva. No permission is granted to copy, modify, distribute, sublicense, or use this asset except as expressly authorized by Ziva in writing.

For license questions, contact license@ziva.sh.
````

## File: addons/ziva_agent/manifest.json
````json
{
  "version": "v3.3.7",
  "godotCppVersion": "v4.2.0",
  "serverUrl": "https://ziva.sh",
  "branch": "main",
  "commit": "cb84b9f",
  "runtime": {
    "windows-x64": {
      "asset": "ziva-runtime-v3.3.7-windows-x64.tar.zst",
      "sha256": "9ae587343501d15baede796bbb186621604b63a0563f62271b2745ed1f513b13",
      "size": 189003605
    }
  }
}
````

## File: addons/ziva_agent/README.md
````markdown
# Ziva AI Agent – The S-Tier AI Coding Assistant for Godot

[![Godot 4.2+](https://img.shields.io/badge/Godot-4.2%2B-blue)](https://godotengine.org/)
[![License](https://img.shields.io/badge/license-Custom-green)](https://ziva.sh/terms)
[![Discord](https://img.shields.io/badge/Discord-join-7289da?logo=discord&logoColor=white)](https://ziva.sh/discord)
[![Website](https://img.shields.io/badge/Website-ziva.sh-success)](https://ziva.sh/)

**Ziva is not just another plugin. It is currently the single most powerful AI coding companion ever created for Godot.**

You speak. Ziva builds.  
You dream. Ziva codes it - intelligently, efficiently, effortlessly.

This is **your personal game dev assistant living inside Godot**.

### [Website - https://ziva.sh](https://ziva.sh)

## Why Ziva Wins Over Every Other Godot AI Tool

- **Insane Project Awareness** - Ziva doesn’t just read one file. It understands your **entire game** - every scene, script, resource, texture, animation, signal connection. Context game over.
- **Next-Level Scene & Code Creation** - Players, inventories, procedural dungeons, shaders, UI systems, dialogue trees, save/load, multiplayer sync - described once, built perfectly.
- **Instant Debugging Superpower** - Crashes? Weird physics? Null instances? Ziva reads the console, the stack trace, your code - then **fixes it** while explaining why it was broken.
- **Refactors Like a Senior Architect** - Turns spaghetti into clean, signal-based, ECS-ready architecture on command.
- **Privacy on Steroids** - Your game, data stored locally on your machine, your IP - never used to train anything. Ever. (Deep technical proof → [AI coding tools and code privacy](https://ziva.sh/blogs/ai-coding-tools-and-code-privacy))
- **Works with the Best Brains** - Claude, GPT, Gemini, Kimi, Grok whatever you throw at it - watch magic happen.
- **Windows • macOS • Linux** - Godot 4.2+ - zero excuses.

## Install in 30 Seconds for free!

Just One-liner installer:

**Linux / macOS (terminal)**
```bash
curl -fsSL https://ziva.sh/install.sh | bash
```

**Windows (Powershell)**
```bash
irm https://ziva.sh/install.ps1 | iex
```

## Documentation & Blog

- [Docs - Installation, prompting tips, model setup](https://ziva.sh/docs)
- [Blogs - In-depth articles on AI + Godot development, privacy architecture, Claude-powered workflows for complex plugins, and more.](https://ziva.sh/blogs)

## Community & Support

- [Discord - Tips, showcases, updates](https://ziva.sh/discord)
- [GitHub Issues - Bug reports, feature requests](https://github.com/ziva-sh/ziva-agent-plugin-godot/issues)
- [Email: hello@ziva.sh](mailto:hello@ziva.sh)


##### [Privacy Policy](https://ziva.sh/privacy) | [Terms of Service](https://ziva.sh/terms)
##### Copyright &copy; 2025-present Zivash Inc
````

## File: addons/ziva_agent/scripts/.gdignore
````

````

## File: addons/ziva_agent/scripts/devlog_capture.gd
````
extends Node
## Devlog gameplay capture. Ziva's extension adds this autoload, in memory only, to every game the
## editor launches while STATE_PATH exists; it records the run (F5, run_scene, playtests) from
## inside the game, so no OS screen-recording permission is involved. Idle when the state says
## recording is off or paused.
##
## Frames are read back asynchronously where the renderer allows it (Forward+/Mobile) and piped
## to Ziva's bundled ffmpeg, which writes 10-second segments. The Compatibility renderer has no
## async readback, so it records at 15 fps to keep the per-frame stall small.

const STATE_PATH := "user://ziva/extensions/godot-gamedev/devlog/state.json"
const SEGMENT_SECONDS := 10

var _fps := 30
var _pid := -1
var _pipe: FileAccess
var _writer: Thread
var _queue: Array[PackedByteArray] = []
var _mutex := Mutex.new()
var _sem := Semaphore.new()
var _stopping := false
var _next_ms := 0.0
var _size := Vector2i.ZERO
var _async := false

func _ready() -> void:
	# Headless runs (Ziva's run_tests and execute_script tools, CI) draw no frames to record.
	if OS.has_feature("template") or DisplayServer.get_name() == "headless" or not FileAccess.file_exists(STATE_PATH):
		queue_free()
		return
	var state = JSON.parse_string(FileAccess.get_file_as_string(STATE_PATH))
	if typeof(state) != TYPE_DICTIONARY or not state.get("enabled", false) or state.get("paused", false):
		queue_free()
		return
	var dir: String = state.get("recordings", "")
	var ffmpeg: String = state.get("ffmpeg", "")
	if dir.is_empty() or ffmpeg.is_empty():
		push_error("Ziva Devlog: recording is on but %s names no folder or no encoder; this run is not recorded." % STATE_PATH)
		queue_free()
		return
	_async = RenderingServer.get_rendering_device() != null
	_fps = 30 if _async else 15
	var out := dir.path_join("game/%d" % int(Time.get_unix_time_from_system()))
	DirAccess.make_dir_recursive_absolute(out)
	# Wait one frame so the window has its final size before the encoder is sized.
	await get_tree().process_frame
	_size = Vector2i(get_viewport().get_texture().get_size())
	if not _start_encoder(ffmpeg, out):
		queue_free()
		return
	_writer = Thread.new()
	_writer.start(_write_loop)
	RenderingServer.frame_post_draw.connect(_on_post_draw)

func _start_encoder(ffmpeg: String, out: String) -> bool:
	var args := PackedStringArray(["-hide_banner", "-loglevel", "error", "-f", "rawvideo", "-pix_fmt", "rgba",
		"-s", "%dx%d" % [_size.x, _size.y], "-framerate", str(_fps), "-i", "-", "-an",
		"-vf", "scale='min(1280,iw)':-2", "-c:v", "libopenh264", "-rc_mode", "bitrate", "-b:v", "4M",
		"-pix_fmt", "yuv420p", "-g", str(_fps * 2),
		"-f", "segment", "-segment_time", str(SEGMENT_SECONDS), "-reset_timestamps", "1", "-segment_format", "mp4",
		"-segment_format_options", "movflags=+frag_keyframe+empty_moov+default_base_moof", out.replace("%", "%%").path_join("seg_%04d.mp4")])
	# ffmpeg writes its own diagnostics next to the segments so an encoder failure is never silent.
	# Both FFmpeg filenames expand '%'; escape only the directory so seg_%04d stays a template.
	# FFREPORT also splits on ':' and treats a backslash as an escape.
	OS.set_environment("FFREPORT", "file=%s:level=24" % out.path_join("ffmpeg.log").replace("%", "%%").replace("\\", "/").replace(":", "\\:"))
	var p := OS.execute_with_pipe(ffmpeg, args)
	# Unset so the game's own child processes do not write reports here.
	OS.unset_environment("FFREPORT")
	if p.is_empty():
		push_error("Ziva Devlog: the video encoder at %s could not start, so this run is not recorded." % ffmpeg)
		return false
	_pipe = p["stdio"]
	_pid = p["pid"]
	var meta := FileAccess.open(out.path_join("meta.json"), FileAccess.WRITE)
	meta.store_string(JSON.stringify({"start_unix": Time.get_unix_time_from_system(), "fps": _fps,
		"size": [_size.x, _size.y], "segment_s": SEGMENT_SECONDS, "async_readback": _async}))
	meta.close()
	return true

func _write_loop() -> void:
	while true:
		_sem.wait()
		_mutex.lock()
		if _queue.is_empty():
			_mutex.unlock()
			if _stopping:
				return
			continue
		var buf: PackedByteArray = _queue.pop_front()
		_mutex.unlock()
		_pipe.store_buffer(buf)

func _enqueue(buf: PackedByteArray, copies: int) -> void:
	if _stopping:
		return
	if buf.size() != _size.x * _size.y * 4:
		# A resized window or an HDR 2D viewport no longer matches the encoder's RGBA8 input.
		push_error("Ziva Devlog: the game's frames changed size or format (%d bytes, expected %d); recording of this run stopped." % [buf.size(), _size.x * _size.y * 4])
		_finish.call_deferred()
		return
	_mutex.lock()
	for i in copies:
		if _queue.size() < 8:
			_queue.push_back(buf)
			_sem.post()
	_mutex.unlock()

func _on_post_draw() -> void:
	var now := Time.get_ticks_msec()
	if _next_ms == 0.0:
		_next_ms = now
	if now < _next_ms:
		return
	# One frame per elapsed tick keeps the recording in real time even if the game stalls.
	var ticks := int((now - _next_ms) / (1000.0 / _fps)) + 1
	_next_ms += ticks * (1000.0 / _fps)
	var tex := get_viewport().get_texture()
	if _async:
		RenderingServer.get_rendering_device().texture_get_data_async(RenderingServer.texture_get_rd_texture(tex.get_rid()), 0,
			_enqueue.bind(ticks))
	else:
		var img := tex.get_image()
		img.convert(Image.FORMAT_RGBA8)
		_enqueue(img.get_data(), ticks)

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_PREDELETE:
		_finish()

func _exit_tree() -> void:
	_finish()

func _finish() -> void:
	if _pipe == null or _stopping:
		return
	_stopping = true
	if RenderingServer.frame_post_draw.is_connected(_on_post_draw):
		RenderingServer.frame_post_draw.disconnect(_on_post_draw)
	_sem.post()
	_writer.wait_to_finish()
	_pipe.close()
	var deadline := Time.get_ticks_msec() + 3000
	while OS.is_process_running(_pid) and Time.get_ticks_msec() < deadline:
		OS.delay_msec(20)
````

## File: addons/ziva_agent/scripts/devlog_editor_recorder.gd
````
@tool
extends Node
## Devlog editor recorder. Ziva's editor plugin adds this node at startup; it stays idle until
## the sidecar turns recording on in STATE_PATH, which the game-dev extension's sidecar owns. While
## on, it keeps a still of the editor window whenever the editor redraws into something new (at
## most once a second).
## Game runs record themselves (devlog_capture.gd), reading the same file.

const STATE_PATH := "user://ziva/extensions/godot-gamedev/devlog/state.json"
const MAX_STILLS_PER_SECOND := 1.0
const MAX_STILL_WIDTH := 1920
# Luma levels on a 64x36 thumbnail. A caret blink moves it by 3 at most; real edits by 8 or more.
const STILL_MIN_CHANGE := 8
const STALL_FRAMES := 600

var _state_mtime := -1
var _recording := false
var _dir := ""
var _main_screen := ""
var _next_still_ms := 0
var _in_flight := 0
var _task_id := -1
var _pending_frames := 0
var _poll_accum := 0.0
var _last_thumb: Image

func attach(plugin: EditorPlugin) -> void:
	plugin.main_screen_changed.connect(func(screen: String) -> void: _main_screen = screen)
	RenderingServer.frame_post_draw.connect(_on_post_draw)
	_poll_state()

func _exit_tree() -> void:
	if RenderingServer.frame_post_draw.is_connected(_on_post_draw):
		RenderingServer.frame_post_draw.disconnect(_on_post_draw)
	_recording = false

func _process(delta: float) -> void:
	_poll_accum += delta
	if _poll_accum >= 1.0:
		_poll_accum = 0.0
		_poll_state()

func _poll_state() -> void:
	if not FileAccess.file_exists(STATE_PATH):
		_recording = false
		return
	var mtime := FileAccess.get_modified_time(STATE_PATH)
	if mtime == _state_mtime:
		return
	_state_mtime = mtime
	var parsed = JSON.parse_string(FileAccess.get_file_as_string(STATE_PATH))
	if typeof(parsed) != TYPE_DICTIONARY:
		push_error("Ziva Devlog: %s is not valid JSON; recording stays off." % STATE_PATH)
		_recording = false
		return
	var want: bool = parsed.get("enabled", false) and not parsed.get("paused", false)
	var dir: String = parsed.get("recordings", "")
	if want and dir.is_empty():
		push_error("Ziva Devlog: recording is on but %s names no folder; recording stays off." % STATE_PATH)
		want = false
	if want and (not _recording or dir != _dir):
		_start(dir)
	elif not want:
		_recording = false

func _start(dir: String) -> void:
	_recording = false
	var err := DirAccess.make_dir_recursive_absolute(dir.path_join("editor"))
	if err != OK:
		push_error("Ziva Devlog: cannot create %s (error %d); recording stays off." % [dir, err])
		return
	_dir = dir
	_last_thumb = null
	_recording = true

func _on_post_draw() -> void:
	# The Game tab shows the running game from another process as a grey box in these stills.
	if not _recording or _main_screen == "Game":
		return
	if _in_flight > 0:
		# A still that never comes back would stop editor stills with no sign, so it is reported.
		_pending_frames += 1
		if _pending_frames == STALL_FRAMES:
			push_error("Ziva Devlog: an editor still has not come back after %d drawn frames; no new editor stills until it does." % STALL_FRAMES)
		return
	var now := Time.get_ticks_msec()
	if now < _next_still_ms:
		return
	_pending_frames = 0
	_next_still_ms = now + int(1000.0 / MAX_STILLS_PER_SECOND)
	var tex := EditorInterface.get_base_control().get_viewport().get_texture()
	var size := Vector2i(tex.get_width(), tex.get_height())
	var stamp := Time.get_unix_time_from_system()
	var dir := _dir
	var rd := RenderingServer.get_rendering_device()
	_in_flight += 1
	if rd:
		rd.texture_get_data_async(RenderingServer.texture_get_rd_texture(tex.get_rid()), 0,
			_on_still_read.bind(size, stamp, dir))
	else:
		# The Compatibility renderer has no async readback; one still a second keeps the stall rare.
		var img := tex.get_image()
		img.convert(Image.FORMAT_RGBA8)
		_task_id = WorkerThreadPool.add_task(_encode.bind(img.get_data(), size, stamp, dir))

func _on_still_read(data: PackedByteArray, size: Vector2i, stamp: float, dir: String) -> void:
	_task_id = WorkerThreadPool.add_task(_encode.bind(data, size, stamp, dir))

func _encode(data: PackedByteArray, size: Vector2i, stamp: float, dir: String) -> void:
	# A runtime error ends only _save_still, so the capture slot is always freed.
	_save_still(data, size, stamp, dir)
	_done_encoding.call_deferred()

func _save_still(data: PackedByteArray, size: Vector2i, stamp: float, dir: String) -> void:
	if data.size() != size.x * size.y * 4:
		push_error("Ziva Devlog: an editor still came back as %d bytes, not the %d of a %dx%d RGBA8 frame; it was skipped." % [data.size(), size.x * size.y * 4, size.x, size.y])
		return
	var img := Image.create_from_data(size.x, size.y, false, Image.FORMAT_RGBA8, data)
	img.convert(Image.FORMAT_RGB8)
	# An idle editor keeps redrawing (caret blink, dock repaints); stills that show nothing new
	# would fill the disk at about 600 MB an hour, so they are dropped.
	var thumb := img.duplicate() as Image
	thumb.resize(64, 36, Image.INTERPOLATE_LANCZOS)
	if _last_thumb and thumb.compute_image_metrics(_last_thumb, true)["max"] < STILL_MIN_CHANGE:
		return
	_last_thumb = thumb
	if img.get_width() > MAX_STILL_WIDTH:
		img.resize(MAX_STILL_WIDTH, int(float(MAX_STILL_WIDTH) * img.get_height() / img.get_width()), Image.INTERPOLATE_BILINEAR)
	var err := img.save_jpg(dir.path_join("editor/%.3f.jpg" % stamp), 0.8)
	if err != OK:
		push_error("Ziva Devlog: could not save an editor still (error %d)." % err)

func _done_encoding() -> void:
	# The pool keeps a task's callable, and with it the whole frame, until the task is waited on.
	WorkerThreadPool.wait_for_task_completion(_task_id)
	_in_flight -= 1
````

## File: addons/ziva_agent/scripts/ziva_input_harness.gd
````
extends Node

# Injected-input harness for the run_scene tool, registered as the
# "ZivaPlaytestIO" autoload before the embed plays. It runs INSIDE the live
# game, so get_tree().get_root() is the real game viewport (autoload/root
# CanvasLayers included) and Input.parse_input_event is the same channel a
# player's hardware feeds.
#
# Every parameter arrives through the sidecar JSON the tool writes - nothing is
# substituted into this file - so the tool and the QA session drive one tested
# implementation, and this file ships as a normal addon asset.
#
# It runs in one of two modes, chosen by which sidecar the tool left behind:
#
# - batch (run_scene): replay the timed `inputs`, record what each press/release
#   edge actually cost in frames and ms, and capture the root texture onto
#   results_path.
# - session (QA session): dial plugin-server's socket and serve
#   act/observe/watch/drive/stop ops turn by turn, holding the tree paused
#   between them so the world cannot move while the caller is deciding. Probe
#   expressions come entirely from the caller; nothing here knows anything about
#   the game being played.

const PARAMS_PATH := "res://.godot/ziva_playtest_inputs.json"
const SESSION_PATH := "res://.godot/ziva_qa_session.json"

# A press released in the same frame it was issued is invisible to
# Input.is_action_pressed / is_physical_key_pressed pollers, which sample once
# per frame: a 0ms hold delivers zero observed frames. Every press is therefore
# held at least this many PHYSICS frames and the clamp is reported. Physics
# frames, not render frames: game logic polls input on the fixed physics tick,
# while render frames run as fast as the machine draws - measured 165fps against
# a 60Hz tick, where a 2-render-frame tap spans 0-1 ticks and simply vanishes
# from the game's point of view while the delivery record says it landed.
const MIN_HOLD_FRAMES := 2

# Full process+draw cycles between the last input and the read, so autoload
# CanvasLayer HUDs, the post-input scene state, and layout are in the frame.
const SETTLE_FRAMES := 5

# Anthropic rejects images whose longest edge pushes the request past its
# 5MB-per-image limit; mirrors clamp_image_longest_edge in gdext/src/common.h so
# an oversized viewport does not bill a 4K PNG per observation.
const MAX_FRAME_EDGE := 1568

# Process frames a capture waits for a drawn frame before giving up. At 60fps
# this is ~1s: long enough for any window that is drawing at all, short enough
# that a window that is not costs one op instead of the session's 120s deadline.
const CAPTURE_DRAW_TIMEOUT_FRAMES := 60

# How often a batch run rewrites its started marker; the editor's stall check
# allows several of these.
const HEARTBEAT_MS := 500

# Nodes the purity digest walks before it stops. A bound, not a target: the digest
# runs twice per probe, and a scene big enough to exceed this is one where a
# partial digest still catches anything a probe does to the nodes it reached.
const DIGEST_NODE_LIMIT := 4000
# How far the aim ray reaches, and how many Controls the UI census will count
# before it stops. Both bound the per-act cost of measuring the world.
const AIM_RAY_LENGTH := 50.0
const UI_CENSUS_LIMIT := 400

# Hard stop on an `until` wait, in wall-clock time rather than frames. The session
# gives an op 120s (OP_TIMEOUT_MS in qa-session/service.ts); an op that outruns
# that leaves this harness serving a request nobody is waiting for, which stalls
# every op behind it. This is that ceiling with room for the reply to land.
const UNTIL_WALL_CLOCK_BUDGET_MS := 90_000

# Render-FPS ceiling while the tree is frozen between ops. A paused game still
# draws, and with vsync off it draws as fast as the machine allows - measured
# ~165fps, 31k frames rendered during one 191s stall, all of them identical.
# Ten per second keeps the socket served and the window alive at ~6% of the
# cost; _thaw() restores the game's own cap before any act runs.
const PAUSED_RENDER_FPS_CAP := 10

# A probe can evaluate to the whole world: one real run returned a 248,127-char
# value, and everything a probe returns crosses the socket into model context.
# The prefix keeps enough to be useful; the marker carries the full length and a
# hash of the full text, so a change past the cap still reads as a change.
const PROBE_VALUE_MAX_CHARS := 4096
# Entries in a Dictionary or Array before the log records its shape instead of
# its contents. Well under anything var_to_str struggles with, and far past any
# value worth reading in a ledger row.
const CONTAINER_LOG_LIMIT := 512
# How deep a container is walked before the log says so instead of recursing.
const CONTAINER_LOG_DEPTH := 6

# Physics frames a servo pulse tolerates the probed value not moving at all
# before it stops blaming timing and names the real cause: this input does not
# drive that probe. Two seconds at a 20Hz tick - a mechanic that ramps from
# zero still shows SOME movement well inside that.
const SERVO_STALL_FRAMES := 40

# Watched-signal events buffered between op replies. A signal wired to a
# per-frame emitter would otherwise grow without bound; past the cap the count
# of dropped events rides the reply instead, so the overflow is loud.
const MAX_PENDING_EVENTS := 100

# Foreign-input labels an act carries back. The count is the measurement; these
# only have to say WHAT arrived, and a key somebody leant on repeats forever.
const MAX_FOREIGN_LABELS := 8

# A game_drive body longer than this is not one maneuver, and every byte of it
# is model output that crossed the socket. Split it.
const DRIVE_SOURCE_MAX_CHARS := 8000

# ---------------------------------------------------------------- recording
#
# One JPEG per CAPTURE_EVERY_PHYSICS physics frames while the game is actually
# running, with the agent's stated goal and the input the game really received
# drawn into the frame. Off unless the session sidecar carries `record`.

# PHYSICS frames between captures, not a frame rate: two ticks is 30fps of game
# time in a 60Hz game and 10fps in a 20Hz one, and in both cases the video plays
# back at real speed with no timestamp math. Anything reading this back has to
# derive the rate from the project's physics rate, not assume 60.
const CAPTURE_EVERY_PHYSICS := 2

# Measured on a real GPU: 2.9ms average to read the viewport back and 15.0ms to
# encode at this quality, so the encode dominates. That cost lands on drawn
# frames (159fps -> 129fps) and NOT on game time - physics measured 59.08Hz
# while recording against 59.05Hz while not.
const RECORD_JPEG_QUALITY := 0.75

# ------------------------------------------------------------------- speed

const SPEED_MONITORS := {
	"process_ms": ["TIME_PROCESS"],
	"physics_ms": ["TIME_PHYSICS_PROCESS"],
	"navigation_ms": ["TIME_NAVIGATION_PROCESS"],
	"draw_calls": ["RENDER_TOTAL_DRAW_CALLS_IN_FRAME"],
	"objects_drawn": ["RENDER_TOTAL_OBJECTS_IN_FRAME"],
	"primitives": ["RENDER_TOTAL_PRIMITIVES_IN_FRAME"],
	"nodes": ["OBJECT_NODE_COUNT"],
	"orphan_nodes": ["OBJECT_ORPHAN_NODE_COUNT"],
	"physics_bodies": ["PHYSICS_2D_ACTIVE_OBJECTS", "PHYSICS_3D_ACTIVE_OBJECTS"],
	"collision_pairs": ["PHYSICS_2D_COLLISION_PAIRS", "PHYSICS_3D_COLLISION_PAIRS"],
	"shader_compiles_total": [
		"PIPELINE_COMPILATIONS_CANVAS",
		"PIPELINE_COMPILATIONS_MESH",
		"PIPELINE_COMPILATIONS_SURFACE",
		"PIPELINE_COMPILATIONS_DRAW",
		"PIPELINE_COMPILATIONS_SPECIALIZATION",
	],
}
const SPEED_CENSUS_TOP := 15
const EDITOR_REPLY_TIMEOUT_MS := 3000

# Frames on disk before the stride DOUBLES and every second frame already
# written is deleted. p90 of a real run is 498s of live play - about 15k frames
# - so a recorder that simply stopped at the cap would bite one run in five and
# lose the END, which is where the verdict is decided. Overridable per session
# by the `record_max_frames` sidecar key.
const MAX_FRAMES := 9000

# The overlay's geometry is fixed VIEWPORT pixels rather than scaled to the
# game. A recorded frame keeps the viewport's own resolution - MAX_FRAME_EDGE
# exists because an observation crosses a socket, and these go straight to disk
# - so a canvas coordinate here is a pixel coordinate in the file, which is what
# lets the e2e gate probe the caption panel and the REC badge by coordinate.
const OVERLAY_LAYER := 128
const OVERLAY_PAD := 24.0
const CHIP_HEIGHT := 34.0
const CAPTION_FONT_SIZE := 28
# The floor the caption font shrinks to (see _fit_caption). A goal still too wide
# at this size is drawn untrimmed; nothing ellipsizes it.
const CAPTION_FONT_MIN := 16
const CHIP_FONT_SIZE := 22
# Opaque, not translucent: the gate reads these colours back out of a lossy
# JPEG, and a panel blended over the game is a different colour in every frame.
const PANEL_COLOR := Color(0.05, 0.06, 0.09)
# The caption floats OVER the game, so it is translucent.
const CAPTION_PANEL_COLOR := Color(0.05, 0.06, 0.09, 0.72)
const CHIP_PANEL_COLOR := Color(0.06, 0.07, 0.10, 0.82)
const CAPTION_SUB_FONT_SIZE := 20
const CHIP_ROW_GAP := 62.0
# Where the gate reads, and nowhere else.
const SENTINEL_X := 24.0
const SENTINEL_Y := 46.0
const SENTINEL_W := 60.0
const SENTINEL_H := 6.0
# Under the overlay, above the game.
const SEAT_LAYER := 1
const HARNESS_GROUP := "ziva_input_harness"
const BARE_MODIFIERS := ["Alt", "Ctrl", "Shift", "Meta", "Command", "Option", "Super"]
const REC_COLOR := Color(0.86, 0.13, 0.15)
const CHIP_COLOR := Color(0.16, 0.55, 0.36)
const CURSOR_COLOR := Color(1.0, 0.95, 0.4)
const TRAIL_COLOR := Color(1.0, 0.85, 0.2, 0.55)
const RIPPLE_MS := 450
const TRAIL_POINTS := 40
const MOUSE_LABELS := {
	MOUSE_BUTTON_LEFT: "LMB", MOUSE_BUTTON_RIGHT: "RMB", MOUSE_BUTTON_MIDDLE: "MMB"
}

# Inputs left pressed across acts by `sustain`, label -> the entry that pressed
# them, so the release edge is dispatched through exactly the same channel.
var _sustained: Dictionary = {}
# Inputs auto-held for the duration of an in-flight `until` wait, label -> entry.
# Always emptied before the act returns; only `sustain` outlives an act.
var _wait_held: Dictionary = {}
# Modifier keycodes this session holds down. Only these are stamped on injected
# events: the host's Input state also carries the real keyboard (and a Super whose
# key-up the desktop swallowed), which must not reach a seated game.
var _held_modifiers: Dictionary = {}
# Signal taps armed by game_watch, "node_path:signal" -> true. Recorders stay
# connected for the session's life; the session ends with the process.
var _watches: Dictionary = {}
# Events those taps recorded since the last op reply drained them.
var _events: Array = []
var _events_dropped := 0
# The game's own Engine.max_fps, captured at the first freeze so _thaw() can
# restore it. -1 = not captured yet (max_fps itself is never negative).
var _running_max_fps: int = -1
var _params: Dictionary = {}
var _start_ms: int = 0
var _start_frame: int = 0
var _beat_ms := 0
var _beat_first_frame := 0
var _beat_first_drawn := 0
var _beat_last_drawn := 0
# target -> Control, for the click-to-focus + text readback below.
var _typed_targets: Dictionary = {}

var _ws: WebSocketPeer = null
var _greeted := false
# Ops are strictly one at a time: each one is a coroutine spanning many frames,
# and a second op entering mid-flight would interleave two games' worth of input.
var _serving := false
# Set the moment a probe is caught writing to the game. A side effect cannot be
# undone, so the run is poisoned from that point on and no verdict drawn from it
# is worth anything: every later op refuses, and stop reports it.
var _tainted := ""
# Non-zero while this harness is inside its own parse_input_event/flush pair.
# Both dispatch synchronously, so the window is exact: whatever _input() sees
# with this at zero, nobody in this session sent.
var _injecting := 0
# Foreign edges seen since the act in flight thawed the tree, and what they
# were. Reset by _op_act, so a stray press between ops is never billed to an act.
var _foreign_in_act := 0
var _foreign_labels: Array = []

# Empty unless this session was told to record; every recorder path is gated on
# it, so a session without the sidecar keys behaves exactly as it always did.
var _record_dir := ""
var _record_max_frames := MAX_FRAMES
var _record_stride := CAPTURE_EVERY_PHYSICS
# The next frame_%06d index to write. Names are never reused, so decimation can
# delete from the middle without renumbering anything the encoder will read.
var _record_next := 0
var _record_kept := PackedInt32Array()
# Milliseconds the game was actually RUNNING. This, not wall clock, is what the
# encoder turns into a frame rate: a session spends most of its life frozen
# while the agent thinks, and none of that is in the video.
var _record_live_ms := 0.0
var _record_last_physics := -1
var _record_error := ""
var _capturing := false
var _capture_waited := 0
var _overlay: CanvasLayer = null
var _overlay_draw: Node2D = null
# The agent's stated goal for the op in flight - the caption's top line. The
# line under it is derived from _held, which is what the game actually got, so
# the two can disagree on screen. That disagreement is the whole point.
var _intent := ""
var _held: Dictionary = {}
var _caption_fit: Dictionary = {}
var _seat: SubViewport = null
var _seat_requested := false
var _seated_scene: Node = null
var _session_goal := ""
var _sig_cursor := Vector2i(-9999, -9999)
var _sig_held := -1
var _sig_intent := -1
var _sig_ripples := -1
var _sig_frozen := false
var _trail: Array = []
var _ripples: Array = []
var _speed_on := false
var _speed: Dictionary = {}
var _speed_monitors: Dictionary = {}
var _speed_last_usec := 0
var _editor_replies: Dictionary = {}


func _ready() -> void:
	if EngineDebugger.is_active() and not EngineDebugger.has_capture("ziva_pt"):
		EngineDebugger.register_message_capture("ziva_pt", _on_capture)
	if FileAccess.file_exists(SESSION_PATH):
		# Two autoloads pointing at this script means two harnesses dialling one
		# session. The second socket is refused with a 409 and the game then quits
		# - silent and baffling. A duplicate stands down loudly and lets the first
		# one work.
		if get_tree().get_nodes_in_group(HARNESS_GROUP).size() > 0:
			printerr(
				"ziva_input_harness: this script is registered as MORE THAN ONE autoload in "
				+ "project.godot. Only the first will drive the session; remove the duplicate "
				+ "entry (both point at res://addons/ziva_agent/scripts/ziva_input_harness.gd)."
			)
			return
		add_to_group(HARNESS_GROUP)
		_start_session()
		return
	_params = _load_params()
	if _params.is_empty():
		return
	# Marker the editor polls: its absence means startup never got past the
	# project's own autoloads or the scene load. (#1129)
	_beat_first_frame = Engine.get_process_frames()
	_beat_first_drawn = Engine.get_frames_drawn()
	_beat_last_drawn = _beat_first_drawn
	_beat()
	get_tree().process_frame.connect(_on_beat_frame)
	_run.call_deferred()


# The marker doubles as a heartbeat, so a timed-out run can tell a game whose
# main loop stopped (stale marker) from one that runs but draws nothing.
# Fixed-width fields rewritten in place mean a concurrent read never sees it empty.
func _beat() -> void:
	_beat_ms = Time.get_ticks_msec()
	var path := String(_params["started_path"])
	var marker := FileAccess.open(path, FileAccess.READ_WRITE)
	if marker == null:
		marker = FileAccess.open(path, FileAccess.WRITE)
	if marker == null:
		return
	var drawn := Engine.get_frames_drawn()
	marker.store_string(
		"%010d %010d %010d" % [
			Engine.get_process_frames() - _beat_first_frame,
			drawn - _beat_first_drawn,
			drawn - _beat_last_drawn,
		]
	)
	marker.close()
	_beat_last_drawn = drawn


func _on_beat_frame() -> void:
	if Time.get_ticks_msec() - _beat_ms >= HEARTBEAT_MS:
		_beat()


func _on_capture(message: String, data: Array) -> bool:
	_editor_replies[message] = data
	return true


func _ask_editor(message: String, reply: String) -> Variant:
	if not EngineDebugger.is_active():
		return null
	_editor_replies.erase(reply)
	EngineDebugger.send_message("ziva_pt:" + message, [])
	var deadline := Time.get_ticks_msec() + EDITOR_REPLY_TIMEOUT_MS
	while not _editor_replies.has(reply) and Time.get_ticks_msec() < deadline:
		await get_tree().process_frame
	return _editor_replies.get(reply)


# The sidecar is written by the tool immediately before the run. Anything wrong
# with it is a bug in that writer, never a state to paper over: say so and stop,
# so the tool's timeout message and this line name the same failure.
func _read_sidecar(path: String, required: Array) -> Dictionary:
	if not FileAccess.file_exists(path):
		printerr("ziva_input_harness: no parameter sidecar at " + path)
		return {}
	var f := FileAccess.open(path, FileAccess.READ)
	if f == null:
		printerr("ziva_input_harness: could not open " + path)
		return {}
	var text := f.get_as_text()
	f.close()
	var parsed: Variant = JSON.parse_string(text)
	if not (parsed is Dictionary):
		printerr("ziva_input_harness: parameter sidecar was not a JSON object: " + text)
		return {}
	for key in required:
		if not (parsed as Dictionary).has(key):
			printerr("ziva_input_harness: parameter sidecar is missing '" + String(key) + "': " + text)
			return {}
	return parsed


func _load_params() -> Dictionary:
	return _read_sidecar(
		PARAMS_PATH,
		["results_path", "results_tmp", "report_path", "started_path", "duration_ms", "inputs"]
	)


# Every edge this harness sends leaves through here, flagged. parse_input_event
# and flush_buffered_events both dispatch synchronously, so _input() below runs
# inside this call for the harness's own events and outside it for everyone
# else's - which is the whole discrimination the detector rests on.
func _inject(event: InputEvent) -> void:
	# A real device stamps held modifiers on every event; without this a game
	# reading event.shift_pressed sees no Shift the session is holding.
	if event is InputEventWithModifiers:
		var with_mods: InputEventWithModifiers = event
		with_mods.shift_pressed = _held_modifiers.has(KEY_SHIFT)
		with_mods.ctrl_pressed = _held_modifiers.has(KEY_CTRL)
		with_mods.alt_pressed = _held_modifiers.has(KEY_ALT)
		with_mods.meta_pressed = _held_modifiers.has(KEY_META)
	_injecting += 1
	if _seat != null:
		# BOTH paths, deliberately. push_input reaches the game's own nodes and the
		# SubViewport's private cursor - which is what answers a game polling
		# get_viewport().get_mouse_position(), and therefore what lets warp_mouse
		# go. parse_input_event reaches nothing inside the seat (a bare
		# SubViewport gets no input from the root) but it DOES set the global
		# Input singleton, which is the only thing a game polling
		# Input.is_physical_key_pressed can see. Neither path alone covers both
		# kinds of game; together they cover every archetype measured.
		Input.parse_input_event(event)
		Input.flush_buffered_events()
		# The virtual seat: the game lives in a bare SubViewport, which receives
		# only what is pushed into it. Nothing from the real keyboard or pointer
		# can arrive, and the SubViewport keeps its OWN mouse position - so a game
		# polling get_viewport().get_mouse_position() is answered without ever
		# calling warp_mouse on the machine the user is sitting at.
		_seat.push_input(event)
	else:
		Input.parse_input_event(event)
		Input.flush_buffered_events()
	_injecting -= 1


## Move the running game into a SubViewport nothing but this session can reach.
##
## OFF by default, and it must stay that way until the caller knows which kind of
## game it is driving. A SubViewport delivers pushed events to its own nodes'
## _input/_unhandled_input and answers get_viewport().get_mouse_position() from
## its own pointer - so an event-driven game, or one that polls the VIEWPORT
## cursor, is fully seated: measured, real xdotool keys and clicks reached the
## window and the game saw none of them, while pushed input landed and the cursor
## never moved on the host.
##
## It does NOT reach a game that polls the global Input singleton
## (`Input.is_physical_key_pressed`, `Input.is_mouse_button_pressed`). That state
## is fed by real devices only, so such a game ignores pushed keys entirely -
## measured on Godotcraft, whose player reads KEY_W that way and did not take a
## step while seated. Those games need display isolation instead; the seat can
## neither drive them nor protect them.
## Done here rather than by the launcher so the seat needs no wrapper scene, no
## gdext change and no new launch path: the scene is already loaded and running,
## and it simply changes parent.
## The node the game's own scripts live under. Once seated, the scene is nested
## inside a SubViewport and SceneTree.current_scene no longer points at it, so
## every probe, screenshot and scene-name lookup asks here instead.
func _game_scene() -> Node:
	if _seated_scene != null and is_instance_valid(_seated_scene):
		return _seated_scene
	return get_tree().current_scene


func _take_seat() -> bool:
	var scene: Node = get_tree().current_scene
	if scene == null:
		printerr("ziva_input_harness: no current scene to seat")
		return false
	var root := get_tree().get_root()
	var seat := SubViewport.new()
	seat.size = Vector2i(root.get_visible_rect().size)
	seat.handle_input_locally = true
	seat.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	# The game keeps rendering while the tree is paused, exactly as it did in the
	# root viewport - the freeze/thaw contract and the recorder both rely on it.
	seat.process_mode = Node.PROCESS_MODE_INHERIT
	var view := TextureRect.new()
	view.set_anchors_preset(Control.PRESET_FULL_RECT)
	view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	view.stretch_mode = TextureRect.STRETCH_SCALE
	var holder := CanvasLayer.new()
	holder.layer = SEAT_LAYER
	holder.add_child(view)
	root.add_child(seat)
	root.add_child(holder)
	root.remove_child(scene)
	seat.add_child(scene)
	# SceneTree.current_scene will not follow a node into a SubViewport, so the
	# harness remembers the game root itself and _game_scene() answers for it.
	_seated_scene = scene
	view.texture = seat.get_texture()
	_seat = seat
	return true


# Input nobody in this session sent: a hand on the real keyboard, a click into
# the game's window while it is under test. It is not a defect in the game, but
# it reads exactly like one - a run that reports "jump did nothing" because
# somebody else's Escape opened a menu blames the game for a person.
#
# Bare mouse MOTION is deliberately NOT foreign. _move_mouse warps the real
# cursor (the only way a game that polls the cursor mid-drag sees a gesture at
# all) and the OS emits its own motion event for that warp asynchronously,
# outside the flag above - so counting motion makes every drag self-report as
# contamination. Keys, mouse buttons and actions have no such echo.
func _input(event: InputEvent) -> void:
	# Deliberately BEFORE the injection gate: the overlay's second caption line
	# is what the game received, whoever sent it.
	if not _record_dir.is_empty():
		_note_overlay_event(event)
	if _injecting > 0:
		return
	var what := ""
	if event is InputEventKey:
		var key: InputEventKey = event
		what = "key %s %s" % [OS.get_keycode_string(key.keycode), "down" if key.pressed else "up"]
	elif event is InputEventMouseButton:
		var button: InputEventMouseButton = event
		what = "mouse button %d %s" % [button.button_index, "down" if button.pressed else "up"]
	elif event is InputEventAction:
		var action: InputEventAction = event
		what = "action %s %s" % [action.action, "down" if action.pressed else "up"]
	else:
		return
	_foreign_in_act += 1
	if _foreign_labels.size() < MAX_FOREIGN_LABELS:
		_foreign_labels.append(what)
	# Frozen between ops is the case that cannot be survived: the game was
	# supposed to be perfectly still, and something moved it. Whatever the next
	# op observes is a state this run did not produce, so it poisons the session
	# exactly like a mutating probe - later ops refuse, stop reports it.
	if not get_tree().paused or _tainted != "":
		return
	_tainted = (
		"foreign input reached the game while it was FROZEN between ops: %s. " % what
		+ "This session did not send it, so something outside the run - a hand on the "
		+ "keyboard, a click into the game's window - is playing the same game you are "
		+ "judging, and the world was supposed to be motionless. Everything observed from "
		+ "here on mixes your inputs with someone else's, so no verdict drawn from it is "
		+ "worth anything: report `blocked` and say the game was touched during the test, "
		+ "not that the game is broken."
	)


func _button_index(entry: Dictionary) -> MouseButton:
	return MOUSE_BUTTON_RIGHT if str(entry.get("button", "left")) == "right" else MOUSE_BUTTON_LEFT


# `button` is a word, not a Godot button index. A caller sending 1 means "left",
# but str(1) is not "left", so it would quietly become a left click - and a
# right-click test that passes by left-clicking is worse than one that fails.
func _button_error(entry: Dictionary) -> String:
	if not entry.has("button"):
		return ""
	var button := str(entry["button"])
	if button == "left" or button == "right":
		return ""
	return 'button must be "left" or "right", got ' + JSON.stringify(entry["button"])


# Push a mouse press (pressed=true) or release at a viewport pixel. The cursor
# is MOVED there first (warp + motion event, via _move_mouse) the way a real
# device would: a game that polls get_viewport().get_mouse_position() during the
# click otherwise reads the HOST cursor, wherever it happens to be - measured
# under canvas_items stretch, clicks polled a third of the screen away from
# where they reported landing.
#
# The event's position is WINDOW pixels, like a real device's: Godot applies the
# window's stretch transform to injected events exactly as it does to OS input,
# so a canvas-space position would be transformed TWICE under stretch. Measured:
# a viewport-space click at a 48px button's centre missed it entirely in a
# 1280x720 window showing a 1920x1080 canvas.
func _click_at(pos: Vector2, button: MouseButton, pressed: bool) -> void:
	if pressed:
		_move_mouse(pos, Vector2.ZERO)
	var btn := InputEventMouseButton.new()
	btn.button_index = button
	btn.position = _to_window(pos)
	btn.global_position = btn.position
	btn.pressed = pressed
	if pressed:
		btn.button_mask = (
			MOUSE_BUTTON_MASK_RIGHT if button == MOUSE_BUTTON_RIGHT else MOUSE_BUTTON_MASK_LEFT
		)
	_inject(btn)


# Godot 4.7 leaves a programmatically focused LineEdit focused but NOT editing,
# and it then discards every key it receives without a trace. A real click is
# what puts it in editing state, so a typed target is always clicked first.
func _focus_click(node: Control) -> void:
	var center: Vector2 = node.get_global_rect().get_center()
	_click_at(center, MOUSE_BUTTON_LEFT, true)
	await get_tree().process_frame
	_click_at(center, MOUSE_BUTTON_LEFT, false)
	await get_tree().process_frame


# Returns "" when the edge was dispatched, else why it was not.
func _dispatch_key(entry: Dictionary, pressed: bool) -> String:
	var key_str: String = String(entry.get("key", ""))
	var ev := InputEventKey.new()
	ev.pressed = pressed
	if key_str.length() == 1:
		ev.unicode = key_str.unicode_at(0)
		ev.keycode = OS.find_keycode_from_string(key_str.to_upper())
	else:
		ev.keycode = OS.find_keycode_from_string(key_str)
	# A name Godot does not know resolves to keycode 0, and the multi-character
	# branch sets no unicode either - so the event reaches the game as nothing at
	# all while the delivery record still says it landed. Refuse it instead.
	if ev.keycode == 0 and ev.unicode == 0:
		return (
			"'%s' is not a key: it is neither a single character nor a Godot key name "
			% key_str
			+ "(Enter, Space, Escape, Tab, F1...). To type a word, send one entry per "
			+ "character, each carrying the same 'target' so the field is focused first."
		)
	if ev.keycode != 0:
		ev.physical_keycode = ev.keycode
	if ev.keycode in [KEY_SHIFT, KEY_CTRL, KEY_ALT, KEY_META]:
		if pressed:
			_held_modifiers[ev.keycode] = true
		else:
			_held_modifiers.erase(ev.keycode)
	_inject(ev)
	return ""


# Deliver one input entry's press (pressed=true) or release edge. This game runs
# in ONE real viewport (no SubViewport split), so parse_input_event is the
# correct channel: it reaches the focused Control and any /root autoload's
# _input/_unhandled_input - e.g. a settings-menu autoload toggling on Esc.
# Each edge is dispatched exactly once, so toggles fire once per edge.
#
# Returns "" when the edge was dispatched, else why it was not. An entry the
# harness cannot act on must never read back as delivered: the model would take
# the silence for "the game ignored my input" and blame the game.
func _dispatch_input(entry: Dictionary, pressed: bool) -> String:
	# A typed target is click-focused before its first key (Godot 4.7 leaves a
	# programmatically focused LineEdit not editing, silently discarding every
	# key) - the one edge that cannot dispatch inside a single frame.
	if String(entry.get("type", "action")) == "key" and not String(entry.get("target", "")).is_empty():
		var target: String = String(entry.get("target", ""))
		var control: Control = _resolve_target(target)
		if control == null:
			return "no Control matched target '" + target + "'"
		if pressed and not _typed_targets.has(target):
			_typed_targets[target] = control
			await _focus_click(control)
	return _dispatch_edge(entry, pressed)


# The synchronous rest of delivery: every branch dispatches within this frame.
# Split out so game_drive's api and the servo loop can press and release as
# plain calls - a coroutine a forgotten `await` silently abandons is exactly
# the kind of failure a drive body cannot be allowed to have.
func _dispatch_edge(entry: Dictionary, pressed: bool) -> String:
	var button_error := _button_error(entry)
	if not button_error.is_empty():
		return button_error
	var kind: String = String(entry.get("type", "action"))
	match kind:
		"key":
			return _dispatch_key(entry, pressed)
		"mouse":
			# Missing coordinates must not default to (0,0) - a click in the screen
			# corner that reads as the game ignoring valid input.
			if not entry.has("x") or not entry.has("y"):
				return (
					"a mouse click needs both x and y in viewport pixels (got keys "
					+ str(entry.keys())
					+ "); without them it would land at (0,0), the corner of the screen"
				)
			_click_at(
				Vector2(float(entry.get("x", 0)), float(entry.get("y", 0))),
				_button_index(entry),
				pressed
			)
		"target":
			var node: Control = _resolve_target(String(entry.get("target", "")))
			if node == null:
				return "no Control matched target '" + String(entry.get("target", "")) + "'"
			_click_at(node.get_global_rect().get_center(), _button_index(entry), pressed)
		"motion":
			# Relative motion is what drives a MOUSE_MODE_CAPTURED first-person
			# camera; it has no release edge, so only the press edge dispatches.
			var mv := InputEventMouseMotion.new()
			mv.relative = _to_window_delta(Vector2(float(entry.get("dx", 0)), float(entry.get("dy", 0))))
			# The event's position is where the pointer actually is (in window
			# pixels, like every parsed event - see _click_at), not a hardcoded
			# viewport centre the polled cursor never matched.
			mv.position = _to_window(get_viewport().get_mouse_position())
			mv.global_position = mv.position
			_inject(mv)
		_:
			var action: String = String(entry.get("action", ""))
			if action.is_empty():
				return (
					"entry has no action name; it reached the 'action' branch with keys "
					+ str(entry.keys())
					+ " (a misspelled or missing 'type' lands here)"
				)
			# An InputEventAction routes through the same pipeline a player
			# triggers, so both is_action_pressed pollers and action-edge
			# handlers fire - even when the action has no key mapping.
			var ev := InputEventAction.new()
			ev.action = action
			ev.pressed = pressed
			_inject(ev)
	return ""


# Resolve a target selector to a Control: first as a node path under the running
# scene, else by recursively matching a Control whose .text or .name equals it.
func _resolve_target(target: String) -> Control:
	if target.is_empty():
		return null
	var scene_root: Node = _game_scene()
	if scene_root == null:
		return null
	var by_path: Node = scene_root.get_node_or_null(NodePath(target))
	if by_path is Control:
		return by_path
	return _find_control_by_text(scene_root, target)


func _find_control_by_text(node: Node, target: String) -> Control:
	for child in node.get_children(false):
		if child is Control:
			if String(child.name) == target:
				return child
			if "text" in child and String(child.get("text")) == target:
				return child
		var found: Control = _find_control_by_text(child, target)
		if found != null:
			return found
	return null


func _label(entry: Dictionary) -> String:
	var kind: String = String(entry.get("type", "action"))
	match kind:
		"key":
			return "key:" + String(entry.get("key", ""))
		"mouse":
			return (
				"mouse:%s@%d,%d"
				% [
					String(entry.get("button", "left")),
					int(entry.get("x", 0)),
					int(entry.get("y", 0)),
				]
			)
		"target":
			return "target:%s:%s" % [String(entry.get("button", "left")), String(entry.get("target", ""))]
		"drag":
			return "drag:%s" % String(entry.get("button", "left"))
		"servo":
			return "servo:%s->%s" % [String(entry.get("probe", "")), str(entry.get("target", ""))]
		"motion":
			return "motion:%d,%d" % [int(entry.get("dx", 0)), int(entry.get("dy", 0))]
		_:
			return "action:" + String(entry.get("action", ""))


func _now_ms() -> int:
	return Time.get_ticks_msec() - _start_ms


func _new_record(index: int, entry: Dictionary) -> Dictionary:
	return {
		"index": index,
		"type": String(entry.get("type", "action")),
		"label": _label(entry),
		"requested_at_ms": int(entry.get("at_ms", 0)),
		"requested_hold_ms": int(entry.get("hold_ms", 0)),
		"press_ms": -1,
		"press_frame": -1,
		"release_ms": -1,
		"release_frame": -1,
		"hold_frames": 0,
		"hold_clamped": false,
		"delivered": false,
	}


# Wall-clock scheduling (vsync-off frames run faster than real time) with a
# frame floor on every hold: dispatch each entry at its at_ms, release it once
# BOTH its hold_ms has elapsed and MIN_HOLD_FRAMES have passed, and keep the
# loop alive until duration_ms with nothing still held.
func _replay(inputs: Array, duration_ms: int, records: Array) -> void:
	var pending: Array = []  # {entry, record, release_at_ms, press_engine_frame}
	var issued := {}
	while true:
		var elapsed: int = _now_ms()
		for i in inputs.size():
			if issued.has(i) or elapsed < int(inputs[i].get("at_ms", 0)):
				continue
			issued[i] = true
			var entry: Dictionary = inputs[i]
			var record: Dictionary = records[i]
			var dropped: String = await _dispatch_input(entry, true)
			if dropped != "":
				record["dropped"] = dropped
				continue
			record["press_ms"] = _now_ms()
			record["press_frame"] = Engine.get_process_frames() - _start_frame
			record["delivered"] = true
			if String(entry.get("type", "action")) == "motion":
				continue  # edgeless: a motion event has no release
			pending.append(
				{
					"entry": entry,
					"record": record,
					"release_at_ms": record["press_ms"] + int(entry.get("hold_ms", 0)),
					"press_physics_frame": Engine.get_physics_frames(),
				}
			)

		var still_pending: Array = []
		for p in pending:
			# Physics frames, because that is the tick the game samples input on;
			# see MIN_HOLD_FRAMES. hold_frames in the report is physics frames too.
			var held_frames: int = Engine.get_physics_frames() - int(p["press_physics_frame"])
			if held_frames < MIN_HOLD_FRAMES:
				if _now_ms() >= int(p["release_at_ms"]):
					p["record"]["hold_clamped"] = true
				still_pending.append(p)
				continue
			if _now_ms() < int(p["release_at_ms"]):
				still_pending.append(p)
				continue
			await _dispatch_input(p["entry"], false)
			p["record"]["release_ms"] = _now_ms()
			p["record"]["release_frame"] = Engine.get_process_frames() - _start_frame
			p["record"]["hold_frames"] = held_frames
		pending = still_pending

		if _now_ms() >= duration_ms and pending.is_empty() and issued.size() == inputs.size():
			return
		await get_tree().process_frame


func _read_back_text() -> Dictionary:
	var readback: Dictionary = {}
	for target in _typed_targets:
		var control: Control = _typed_targets[target]
		if is_instance_valid(control) and "text" in control:
			readback[target] = String(control.get("text"))
	return readback


func _run() -> void:
	var inputs: Array = _params["inputs"]
	var duration_ms: int = int(_params["duration_ms"])
	# The tool refuses these before launching; checked again here because a run
	# that starts anyway would do zero work and publish a report saying so as if
	# it were a result (backstop for the sidecar's writer).
	if duration_ms <= 0:
		printerr(
			"ziva_input_harness: duration_ms is %d - a run of zero length does zero work; refusing"
			% duration_ms
		)
		return
	# The loop below waits for every entry to be issued, and an entry scheduled
	# past the end of the run would never be - leaving the game spinning until
	# the tool times out with nothing to show for it.
	for i in inputs.size():
		var end_ms: int = int(inputs[i].get("at_ms", 0)) + int(inputs[i].get("hold_ms", 0))
		if end_ms > duration_ms:
			printerr(
				"ziva_input_harness: input %d ends at %dms but duration_ms is %d - refusing a schedule that cannot complete"
				% [i, end_ms, duration_ms]
			)
			return
	var records: Array = []
	for i in inputs.size():
		records.append(_new_record(i, inputs[i]))

	var speed_params: Dictionary = _params.get("speed", {})
	var profiler_error := ""
	if not speed_params.is_empty():
		profiler_error = await _start_speed(bool(speed_params.get("scripts", false)))

	_start_ms = Time.get_ticks_msec()
	_start_frame = Engine.get_process_frames()
	_speed_on = not speed_params.is_empty()
	await _replay(inputs, duration_ms, records)
	_speed_on = false

	var undelivered: Array = []
	for record in records:
		if not record["delivered"]:
			undelivered.append(record)
	if not undelivered.is_empty():
		printerr(
			"ziva_input_harness: %d of %d inputs were never delivered"
			% [undelivered.size(), records.size()]
		)

	var report := {
		"duration_ms": duration_ms,
		"elapsed_ms": _now_ms(),
		"frames": Engine.get_process_frames() - _start_frame,
		"entries": records,
		"undelivered": undelivered,
		"text_readback": _read_back_text(),
	}
	if not speed_params.is_empty():
		report["speed"] = await _finish_speed(bool(speed_params.get("scripts", false)), profiler_error)

	for i in range(SETTLE_FRAMES):
		await get_tree().process_frame
		await RenderingServer.frame_post_draw

	var tex := get_tree().get_root().get_texture()
	if tex == null:
		printerr("ziva_input_harness: root viewport texture is null")
		return
	var img: Image = tex.get_image()
	if img == null:
		printerr("ziva_input_harness: get_image() returned null")
		return
	if img.is_empty():
		printerr("ziva_input_harness: captured image is empty")
		return
	var longest: int = maxi(img.get_width(), img.get_height())
	if longest > MAX_FRAME_EDGE:
		img.resize(
			img.get_width() * MAX_FRAME_EDGE / longest,
			img.get_height() * MAX_FRAME_EDGE / longest,
			Image.INTERPOLATE_LANCZOS
		)
	report["screenshot_size"] = [img.get_width(), img.get_height()]
	report["viewport_size"] = _viewport_size()
	var results_tmp := String(_params["results_tmp"])
	var err: int = img.save_png(results_tmp)
	if err != OK:
		printerr("ziva_input_harness: save_png failed err " + str(err))
		return

	var report_file := FileAccess.open(String(_params["report_path"]), FileAccess.WRITE)
	if report_file == null:
		printerr("ziva_input_harness: could not write the delivery report to " + String(_params["report_path"]))
		return
	report_file.store_string(JSON.stringify(report))
	report_file.close()

	# Atomic publish, LAST: every poller gates on results_path existing, so it
	# must appear only once the report beside it is complete too.
	var d := DirAccess.open("res://")
	if d == null:
		printerr("ziva_input_harness: DirAccess.open(res://) failed")
		return
	var results_path := String(_params["results_path"])
	if d.file_exists(results_path):
		d.remove(results_path)
	err = d.rename(results_tmp, results_path)
	if err != OK:
		printerr("ziva_input_harness: rename to results path failed err " + str(err))
		return


func _start_speed(scripts: bool) -> String:
	_speed_monitors = {}
	for key in SPEED_MONITORS:
		var ids: Array = []
		for name in SPEED_MONITORS[key]:
			if ClassDB.class_has_integer_constant("Performance", name):
				ids.append(ClassDB.class_get_integer_constant("Performance", name))
		if not ids.is_empty():
			_speed_monitors[key] = ids
	_speed = {"frame": [], "t_ms": [], "frame_ms": [], "render_cpu_ms": [], "render_gpu_ms": []}
	for key in _speed_monitors:
		_speed[key] = []
	_speed_last_usec = 0
	RenderingServer.viewport_set_measure_render_time(get_tree().get_root().get_viewport_rid(), true)
	_speed["census_start"] = _speed_census()
	if not scripts:
		return ""
	var reply: Variant = await _ask_editor("profile_start", "profiling")
	if reply == null:
		return "the editor did not answer the profiler request"
	if not (reply is Array) or reply.is_empty() or not bool(reply[0]):
		return String(reply[1]) if reply is Array and reply.size() > 1 else "the editor could not start the profiler"
	return ""


func _tick_speed() -> void:
	if not _speed_on:
		return
	var now := Time.get_ticks_usec()
	if _speed_last_usec == 0:
		_speed_last_usec = now
		return
	_speed["frame"].append(Engine.get_process_frames())
	_speed["t_ms"].append(_now_ms())
	_speed["frame_ms"].append(snappedf((now - _speed_last_usec) / 1000.0, 0.01))
	_speed_last_usec = now
	for key in _speed_monitors:
		var total := 0.0
		for id in _speed_monitors[key]:
			total += Performance.get_monitor(id as Performance.Monitor)
		_speed[key].append(snappedf(total * 1000.0 if key.ends_with("_ms") else total, 0.01))
	var viewport := get_tree().get_root().get_viewport_rid()
	_speed["render_cpu_ms"].append(
		snappedf(
			RenderingServer.viewport_get_measured_render_time_cpu(viewport)
			+ RenderingServer.get_frame_setup_time_cpu(),
			0.01
		)
	)
	_speed["render_gpu_ms"].append(
		snappedf(RenderingServer.viewport_get_measured_render_time_gpu(viewport), 0.01)
	)


func _finish_speed(scripts: bool, profiler_error: String) -> Dictionary:
	_speed["census_end"] = _speed_census()
	_speed["physics_ticks_per_second"] = Engine.physics_ticks_per_second
	_speed["max_fps"] = Engine.max_fps
	_speed["vsync"] = DisplayServer.window_get_vsync_mode() != DisplayServer.VSYNC_DISABLED
	_speed["renderer"] = (
		RenderingServer.call("get_current_rendering_method")
		if RenderingServer.has_method("get_current_rendering_method")
		else ProjectSettings.get_setting("rendering/renderer/rendering_method")
	)
	_speed["debug_build"] = OS.is_debug_build()
	if not scripts:
		return _speed
	if profiler_error != "":
		_speed["profiler_error"] = profiler_error
		return _speed
	var reply: Variant = await _ask_editor("profile_stop", "profile_saved")
	if not (reply is Array) or reply.is_empty():
		_speed["profiler_error"] = "the editor did not save the profiler data"
		return _speed
	var path := String(reply[0])
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		_speed["profiler_error"] = "could not read the profiler data at " + path
		return _speed
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if parsed is Dictionary:
		_speed["profiler"] = parsed
	else:
		_speed["profiler_error"] = "the profiler data at " + path + " is not a JSON object"
	return _speed


func _speed_census() -> Dictionary:
	var counts: Dictionary = {}
	var stack: Array = [get_tree().get_root()]
	var visited := 0
	while not stack.is_empty() and visited < DIGEST_NODE_LIMIT:
		var node: Node = stack.pop_back()
		visited += 1
		if node == self:
			continue
		var script: Variant = node.get_script()
		var key := node.get_class()
		if script is Script and (script as Script).resource_path != "":
			key = (script as Script).resource_path
		counts[key] = int(counts.get(key, 0)) + 1
		for child in node.get_children():
			stack.push_back(child)
	var keys: Array = counts.keys()
	keys.sort_custom(func(a, b): return counts[a] > counts[b])
	var top: Dictionary = {}
	for key in keys.slice(0, SPEED_CENSUS_TOP):
		top[key] = counts[key]
	return {"visited": visited, "truncated": not stack.is_empty(), "top": top}


# ------------------------------------------------------------------- session
#
# plugin-server owns the QA session socket and writes {port, token, path} here
# before the game launches. The token is the only credential, so it never leaves
# this file and the sidecar it came from.

func _start_session() -> void:
	var cfg := _read_sidecar(SESSION_PATH, ["port", "token", "path"])
	if cfg.is_empty():
		return
	# The whole point of a session is that the world is frozen between ops, so
	# this node is the one thing that may keep running while it is.
	process_mode = Node.PROCESS_MODE_ALWAYS
	_put_up_glass()
	if bool(cfg.get("record", false)):
		_record_dir = String(cfg.get("record_dir", ""))
		if _record_dir.is_empty():
			printerr("ziva_input_harness: the sidecar set record=true but named no record_dir")
		else:
			_record_max_frames = maxi(int(cfg.get("record_max_frames", MAX_FRAMES)), 2)
			_build_overlay()
	var url := (
		"ws://127.0.0.1:%d%s?token=%s"
		% [int(cfg["port"]), String(cfg["path"]), String(cfg["token"]).uri_encode()]
	)
	_seat_requested = bool(cfg.get("seat", false))
	_session_goal = String(cfg.get("goal", ""))
	_ws = WebSocketPeer.new()
	# A screenshot reply is a base64 PNG of a whole frame - megabytes, against a
	# 64 KiB default that silently refuses anything larger. MAX_FRAME_EDGE already
	# caps a frame at Anthropic's 5MB, so this is that ceiling with headroom for
	# the JSON around it, and still under Bun's 16MB receive limit.
	_ws.outbound_buffer_size = 8 << 20
	var err := _ws.connect_to_url(url)
	if err != OK:
		printerr("ziva_input_harness: could not dial the QA session socket at %s (err %d)" % [url, err])
		_ws = null


# A native window becomes a pane of glass when a session owns it: mouse events
# pass through to whatever is behind it, so it can never be clicked, so it can
# never take focus, so the host's keystrokes can never reach the game.
#
# Measured on X11 with a peer window holding focus: a plain window took 3 keys
# and 2 clicks from the host; this takes 0 of each. A passthrough REGION was the
# other candidate and leaks - the degenerate polygon it needs (an empty one means
# "disable") stays live, and a click aimed at that corner landed.
#
# NO_FOCUS is not redundant with it: under focus-follows-mouse the pointer alone
# gives a window the keyboard, with no click for passthrough to swallow.
#
# This is also the half of the isolation the virtual seat cannot do. A bare
# SubViewport ignores host input, but a game polling Input.is_physical_key_pressed
# reads the global singleton, which the host's real keyboard sets whether the game
# is seated or not.
func _put_up_glass() -> void:
	# macOS's embedded display renders into the editor's Game tab. It has no
	# native game window and only implements WINDOW_FLAG_TRANSPARENT; both flags
	# below are no-ops that always read back false, not failed isolation attempts.
	# The editor can still forward input, so _input's foreign-input detection
	# remains necessary. Do not infer that an embedded session is isolated.
	if DisplayServer.get_name() == "embedded":
		return
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_MOUSE_PASSTHROUGH, true)
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_NO_FOCUS, true)
	if not DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_MOUSE_PASSTHROUGH):
		printerr(
			"ziva_input_harness: %s refused WINDOW_FLAG_MOUSE_PASSTHROUGH, so the game window "
			% DisplayServer.get_name()
			+ "still accepts the host's clicks. Anything clicked or typed at it while the agent "
			+ "drives will reach the game and taint the session."
		)
	if not DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_NO_FOCUS):
		printerr(
			"ziva_input_harness: %s refused WINDOW_FLAG_NO_FOCUS. Clicks are still passed "
			% DisplayServer.get_name()
			+ "through, but under focus-follows-mouse the host's pointer can hand this window "
			+ "the keyboard without one."
		)


func _process(delta: float) -> void:
	_tick_speed()
	_tick_recorder(delta)
	if _ws == null:
		return
	_ws.poll()
	var state := _ws.get_ready_state()
	if state == WebSocketPeer.STATE_CLOSED:
		# plugin-server is the only thing that can drive this game now, so losing
		# it means the game is unreachable - end it rather than leave it running.
		printerr("ziva_input_harness: QA session socket closed (code %d)" % _ws.get_close_code())
		_ws = null
		get_tree().quit()
		return
	if state != WebSocketPeer.STATE_OPEN or _serving:
		return
	if not _greeted:
		_greeted = true
		_serving = true
		_greet()
		return
	if _ws.get_available_packet_count() == 0:
		return
	_serving = true
	_serve(_ws.get_packet().get_string_from_utf8())


# The scene gets a few live frames to reach its initial state before the first
# freeze, so the caller's first observation is of an initialized game and not of
# frame zero, where _process-driven setup has not run yet.
func _greet() -> void:
	for i in range(SETTLE_FRAMES):
		await get_tree().process_frame
	if _seat_requested:
		if _take_seat():
			# The seat is a new viewport, so the scene needs a frame in it before
			# anything is measured or captured through it.
			await get_tree().process_frame
		else:
			printerr("ziva_input_harness: could not take the virtual seat; running unseated")
	_freeze()
	# Session frame counters are PHYSICS frames throughout: the tick game logic
	# samples input on, and the unit every frames parameter is documented in.
	_start_frame = Engine.get_physics_frames()
	var scene: Node = _game_scene()
	_send({"op": "hello", "scene": "" if scene == null else scene.scene_file_path})
	_serving = false


# Freeze/thaw pair every op goes through, so no path can pause the tree without
# capping the render rate or resume it without restoring the game's own cap.
func _freeze() -> void:
	if _running_max_fps == -1:
		_running_max_fps = Engine.max_fps
	Engine.max_fps = PAUSED_RENDER_FPS_CAP
	get_tree().paused = true


func _thaw() -> void:
	if _running_max_fps != -1:
		Engine.max_fps = _running_max_fps
	get_tree().paused = false


func _send(payload: Dictionary) -> void:
	var text := JSON.stringify(payload)
	if _ws.send_text(text) == OK:
		return
	# A reply that never goes out leaves the caller waiting on the session
	# deadline with no idea why, so report the drop over the same socket - a few
	# hundred bytes will fit where the frame did not. Losing this one too is the
	# end of the conversation, so it also goes to the editor log.
	printerr("ziva_input_harness: could not send a %d-byte reply for op %s" % [text.length(), str(payload.get("id", -1))])
	var notice := {
		"id": payload.get("id", -1),
		"ok": false,
		"error": (
			"the harness could not put a %d-byte reply on the socket. " % text.length()
			+ "A screenshot of this game is larger than the WebSocket outbound buffer "
			+ "(currently %d bytes); lower MAX_FRAME_EDGE or raise outbound_buffer_size."
			% _ws.outbound_buffer_size
		),
	}
	if _ws.send_text(JSON.stringify(notice)) != OK:
		printerr("ziva_input_harness: the failure notice would not send either; the caller will time out")


func _serve(text: String) -> void:
	var msg: Variant = JSON.parse_string(text)
	if not (msg is Dictionary) or not msg.has("id") or not msg.has("op"):
		printerr("ziva_input_harness: malformed QA session op: " + text)
		_serving = false
		return
	var op := String(msg["op"])
	var reply: Dictionary
	# Once a probe has written to the game, every later answer is drawn from a
	# state the agent partly authored. Refuse them all rather than let the run
	# reach a verdict; stop still works, so the evidence bundle gets finalized
	# with the violation in it.
	if _tainted != "" and op != "stop":
		reply = {"ok": false, "error": _tainted}
		reply["id"] = msg["id"]
		_send(reply)
		_serving = false
		return
	match op:
		"observe":
			reply = await _op_observe(msg)
		"act":
			reply = await _op_act(msg)
		"watch":
			reply = _op_watch(msg)
		"drive":
			reply = await _op_drive(msg)
		"stop":
			# The tree is frozen between ops, so lifting a sustained input needs a
			# live frame for the game to see the release edge.
			_thaw()
			var lifted: Array = await _release_all_sustained()
			_freeze()
			# The process ends a few frames from here, so this is the last chance
			# to publish a live_ms that includes the thaw above.
			if not _record_dir.is_empty():
				_write_recording_json()
			reply = {"ok": true, "released_on_stop": lifted}
			if _tainted != "":
				reply["tainted"] = _tainted
		_:
			reply = {"ok": false, "error": "unknown QA session op '" + op + "'"}
	# Whatever watched signals emitted since the last reply ride this one,
	# whichever op it answers: an event's whole value is that nobody had to be
	# probing at the right moment to see it.
	if not _events.is_empty():
		reply["events"] = _events
		_events = []
		if _events_dropped > 0:
			reply["events_dropped"] = _events_dropped
			_events_dropped = 0
	reply["id"] = msg["id"]
	_send(reply)
	if op == "stop":
		# Give the socket frames to actually flush the reply before the process ends.
		for i in range(3):
			_ws.poll()
			await get_tree().process_frame
		get_tree().quit()
		return
	_serving = false


# Probe values cross a JSON socket and are compared for equality, so every
# non-JSON Variant becomes its var_to_str form ("Vector2(4, 5)") rather than
# being silently dropped or mangled by JSON.stringify. Text is capped: a probe
# that evaluates to the whole world otherwise ships the whole world into model
# context every time it runs.
func _jsonable(value: Variant) -> Variant:
	match typeof(value):
		TYPE_NIL, TYPE_BOOL, TYPE_INT, TYPE_FLOAT:
			return value
		TYPE_STRING:
			return _capped(value)
		TYPE_STRING_NAME, TYPE_NODE_PATH:
			return _capped(String(value))
		TYPE_OBJECT:
			# var_to_str walks an Object's properties, and a Node's lead back to
			# the tree, so serializing one recurses until the engine gives up and
			# logs "Max recursion reached". Those lines are then diffed as NEW
			# script errors and reported as a defect in the game under test - a
			# false fail caused entirely by what the agent chose to look at.
			return _describe_object(value)
		TYPE_DICTIONARY, TYPE_ARRAY:
			# Same failure by two more routes: `_block_types` on a voxel world is
			# hundreds of thousands of entries, and an Array of Nodes -
			# `tree.get_nodes_in_group(...)` - recurses through each node even
			# when there are only two of them. The caller still receives the real
			# value; only this log line is summarized.
			var count: int = value.size()
			if count > CONTAINER_LOG_LIMIT:
				return (
					"<%s with %d entries - too large to record; the value itself was returned "
					% [type_string(typeof(value)), count]
					+ "to the caller, but refine the expression if you want it in the log>"
				)
			return _capped(var_to_str(_loggable(value, 0)))
		_:
			return _capped(var_to_str(value))


## Replaces every Object inside a container with its identity, so nothing handed
## to var_to_str can walk back into the scene tree. Depth-bounded as well: a
## self-referential structure would otherwise recurse here instead.
func _loggable(value: Variant, depth: int) -> Variant:
	if depth > CONTAINER_LOG_DEPTH:
		return "<deeper than %d levels>" % CONTAINER_LOG_DEPTH
	match typeof(value):
		TYPE_OBJECT:
			return _describe_object(value)
		TYPE_ARRAY:
			var items := []
			for item in value:
				items.append(_loggable(item, depth + 1))
			return items
		TYPE_DICTIONARY:
			var pairs := {}
			for key in value:
				pairs[str(key)] = _loggable(value[key], depth + 1)
			return pairs
		_:
			return value


## Identity, never contents: enough to tell one node from another in a log and
## nothing that can recurse.
func _describe_object(value: Variant) -> String:
	if value == null:
		return "<freed Object>"
	var obj: Object = value
	if obj is Node:
		var node: Node = obj
		# get_path() on a node outside the tree logs its own engine error, which
		# is the exact thing this function exists to keep out of the console.
		if node.is_inside_tree():
			return "<%s %s>" % [node.get_class(), String(node.get_path())]
		return "<%s %s, not in the tree>" % [node.get_class(), node.name]
	return "<%s>" % obj.get_class()


# The marker carries the full length and a hash of the FULL text: without the
# hash, a value whose first PROBE_VALUE_MAX_CHARS never change would compare
# equal across an act and read as "the input did nothing".
func _capped(text: String) -> String:
	if text.length() <= PROBE_VALUE_MAX_CHARS:
		return text
	return (
		text.substr(0, PROBE_VALUE_MAX_CHARS)
		+ (
			" ...truncated: %d chars total, full-value hash %d - refine the expression to return just the part you need"
			% [text.length(), hash(text)]
		)
	)


# Expressions are evaluated against the running scene root, so "get_node("HUD")"
# reads the way it does inside the game's own scripts; `tree` and `root` are
# there for anything that has to reach an autoload or the viewport.
func _eval(expression: String) -> Dictionary:
	var result := _eval_raw(expression)
	if result.has("error"):
		return result
	return {"value": _jsonable(result["value"])}


# The un-jsonabled form, for callers that COMPUTE on the value: game_drive's
# api.eval and the servo loop need the real Variant, where the wire form
# "Vector2(4, 5)" would be a useless string.
func _eval_raw(expression: String) -> Dictionary:
	var scene: Node = _game_scene()
	if scene == null:
		return {"error": "there is no current scene to evaluate '" + expression + "' against"}
	var parsed := Expression.new()
	if parsed.parse(expression, ["tree", "root"]) != OK:
		return {"error": "could not parse '" + expression + "': " + parsed.get_error_text()}
	# The tree is frozen while a probe runs, so nothing but the probe itself can
	# move the game's state between these two digests.
	var before := _state_digest()
	var value: Variant = parsed.execute([get_tree(), get_tree().get_root()], scene, false)
	if parsed.has_execute_failed():
		return {"error": "could not evaluate '" + expression + "': " + parsed.get_error_text()}
	var after := _state_digest()
	if after != before:
		if _tainted == "":
			_tainted = (
				"the probe '%s' CHANGED the game instead of reading it " % expression
				+ "(declared state digest %d -> %d). A probe that puts the game into the "
				% [before, after]
				+ "state it was supposed to reach by playing destroys the evidence it looks "
				+ "like it produced. The side effect cannot be undone, so this session can no "
				+ "longer settle anything: start a new one and reach the state with game_act, "
				+ "or report that you could not."
			)
		return {"error": _tainted}
	return {"value": value}


# A hash of the game's OWN declared state: for every scripted node, the values of
# the variables its script declares. Engine properties are skipped - there are
# thousands per node and none of them are what a game calls its state - which is
# what keeps this cheap enough to run either side of every probe. Deliberately
# knows nothing about any particular game: `_slots`, `health` and `score` are all
# just script variables here.
#
# Values are hashed, never stringified. var_to_str() on a game that keeps its
# world in a declared variable serializes that whole world every call: measured
# on Godotcraft, whose world.gd holds ~9800 voxels across four Dictionaries, one
# digest built 5.28 MB of text and took 167 ms. This runs twice per probe and
# once per frame inside an `until` wait, so that shape turned a 600-frame wait
# into 200 s of harness CPU and blew straight through the session's 120 s op
# deadline. Hashing the same values costs 6.5 ms - 26x cheaper, and strictly
# more sensitive than the text form (see the identity fold below).
# ---------------------------------------------------- what the WORLD did
#
# The system prompt turns a null `effect` into a verdict about the GAME, not
# about whether the GDScript strings the caller happened to choose changed value.
#
# So the world is measured independently of the caller's probes. Everything here
# is derivable with NO per-game knowledge - verified against two unrelated games
# (a voxel sandbox and a golf game): the current camera and its transform, what
# that camera is looking at (a raycast through the viewport centre), the visible
# UI census, and the whole-tree digest that already exists for probe purity.
func _world_snapshot() -> Dictionary:
	var snap := {"digest": _state_digest(), "mouse_mode": int(Input.mouse_mode)}
	var cam := get_viewport().get_camera_3d()
	if cam != null:
		snap["cam_pos"] = cam.global_position
		snap["cam_fwd"] = -cam.global_transform.basis.z
		# What the crosshair is on. This is the single most useful fact for an
		# agent that is playing rather than inspecting, and it needs no adapter.
		var space := cam.get_world_3d().direct_space_state
		if space != null:
			var from := cam.global_position
			var query := PhysicsRayQueryParameters3D.create(from, from + (-cam.global_transform.basis.z) * AIM_RAY_LENGTH)
			query.collide_with_areas = true
			var hit := space.intersect_ray(query)
			if not hit.is_empty() and hit.has("collider") and hit["collider"] != null:
				snap["aim"] = String((hit["collider"] as Node).name)
				snap["aim_at"] = hit["position"]
	var focus := get_viewport().gui_get_focus_owner()
	snap["focus"] = "" if focus == null else String(focus.name)
	var shown := 0
	for c in get_tree().get_root().find_children("*", "Control", true, false):
		if (c as Control).visible:
			shown += 1
		if shown > UI_CENSUS_LIMIT:
			break
	snap["ui_visible"] = shown
	return snap


## Readable, world-first: what moved, in the game's own terms.
##
## Returns `lines` (everything worth telling the caller) and `moved` (whether any
## of it counts as the game RESPONDING). They differ on purpose. Clicking any
## Button hands it focus, so if focus alone counted, every dead button would look
## alive and the "delivered, no observable effect" refusal - the one thing that
## catches a broken control - would stop firing. Focus is reported, never counted.
func _world_diff(before: Dictionary, after: Dictionary) -> Dictionary:
	var out: Array = []
	var moved_meaningfully := false
	if before.has("cam_pos") and after.has("cam_pos"):
		var moved: float = (after["cam_pos"] as Vector3).distance_to(before["cam_pos"])
		if moved > 0.05:
			out.append("viewpoint moved %.2fm" % moved)
			moved_meaningfully = true
	if before.has("cam_fwd") and after.has("cam_fwd"):
		var turned: float = rad_to_deg((before["cam_fwd"] as Vector3).angle_to(after["cam_fwd"]))
		if turned > 1.0:
			out.append("view turned %.0f deg" % turned)
			moved_meaningfully = true
	if String(before.get("aim", "")) != String(after.get("aim", "")):
		out.append("aiming at %s (was %s)" % [
			("nothing" if String(after.get("aim", "")).is_empty() else String(after["aim"])),
			("nothing" if String(before.get("aim", "")).is_empty() else String(before["aim"])),
		])
		moved_meaningfully = true
	if int(before.get("ui_visible", 0)) != int(after.get("ui_visible", 0)):
		out.append("UI changed (%d -> %d visible controls)" % [
			int(before.get("ui_visible", 0)), int(after.get("ui_visible", 0))])
		moved_meaningfully = true
	if String(before.get("focus", "")) != String(after.get("focus", "")):
		out.append("keyboard focus -> %s" % ("nothing" if String(after.get("focus","")).is_empty() else String(after["focus"])))
	if int(before.get("mouse_mode", 0)) != int(after.get("mouse_mode", 0)):
		out.append("mouse mode %d -> %d" % [int(before.get("mouse_mode",0)), int(after.get("mouse_mode",0))])
		moved_meaningfully = true
	# The whole-tree digest is deliberately NOT a fallback signal here. A living
	# game moves on its own - day/night, animals, particles - so in Godotcraft it
	# differs on every act, which would make `none` unreachable and strip the one
	# state that is a real finding of all meaning.
	return {"lines": out, "moved": moved_meaningfully}


func _state_digest() -> int:
	var parts := PackedInt64Array()
	var stack: Array = [get_tree().get_root()]
	var visited := 0
	# Every node's identity, folded over the WHOLE tree. The property scan below
	# is capped, and its count saturates at that cap on any big scene - so on its
	# own it cannot see a node appear or vanish, and hashing a container of node
	# references does not change when one of them is freed. Walking the tree is
	# the cheap half of this function; only the per-property work is not.
	var identities := 0
	while not stack.is_empty():
		var node: Node = stack.pop_back()
		visited += 1
		identities ^= node.get_instance_id()
		for child in node.get_children():
			stack.push_back(child)
		if visited > DIGEST_NODE_LIMIT:
			continue
		var script: Variant = node.get_script()
		if script == null:
			continue
		for prop in (script as Script).get_script_property_list():
			if int(prop.get("usage", 0)) & PROPERTY_USAGE_SCRIPT_VARIABLE == 0:
				continue
			var name := String(prop.get("name", ""))
			parts.append(node.get_instance_id())
			parts.append(hash(name))
			parts.append(hash(node.get(name)))
	# Node count catches a probe that spawns or frees something without touching
	# any declared variable.
	parts.append(visited)
	parts.append(identities)
	return hash(parts)


func _is_number(v: Variant) -> bool:
	return v is float or v is int


# `until` is satisfied when its expression HOLDS, GDScript-truthily: false, 0,
# 0.0, "" and null do not hold, everything else does.
func _truthy(value: Variant) -> bool:
	match typeof(value):
		TYPE_NIL:
			return false
		TYPE_BOOL:
			return value
		TYPE_INT:
			return value != 0
		TYPE_FLOAT:
			return value != 0.0
		TYPE_STRING:
			return value != ""
		_:
			return true


func _eval_all(probes: Array) -> Dictionary:
	var values := {}
	for probe in probes:
		values[String(probe)] = _eval(String(probe))
	return values


# A probe that cannot be evaluated compares equal to itself, which would read as
# "the input did nothing" - the single most misleading answer this can give. So
# a bad probe fails the whole op instead.
func _first_probe_error(values: Dictionary) -> String:
	for key in values:
		if (values[key] as Dictionary).has("error"):
			return String(values[key]["error"])
	return ""


# game_watch: connect recorders so emissions between op boundaries stop being
# invisible. A signal that fires MID-act - a latch, a death, a level-complete -
# lands in no probe unless one happens to run at exactly the right op; a tap
# catches it the frame it fires and the next reply carries it.
#
# Watching is exempt from the purity digest BY DESIGN: a connection is
# observation infrastructure, not game state - no variable the game's scripts
# declare changes when a recorder is connected.
func _op_watch(msg: Dictionary) -> Dictionary:
	var specs: Array = msg.get("signals", [])
	if specs.is_empty():
		return {"ok": false, "error": "game_watch needs at least one {node_path, signal} entry"}
	var scene: Node = _game_scene()
	if scene == null:
		return {"ok": false, "error": "there is no current scene to watch"}
	for spec_v in specs:
		if (
			not (spec_v is Dictionary)
			or not (spec_v as Dictionary).has("node_path")
			or not (spec_v as Dictionary).has("signal")
		):
			return {"ok": false, "error": "each watch entry needs node_path and signal, got %s" % str(spec_v)}
		var spec: Dictionary = spec_v
		var node_path := String(spec["node_path"])
		var signal_name := String(spec["signal"])
		var key := node_path + ":" + signal_name
		if _watches.has(key):
			return {
				"ok": false,
				"error": (
					"already watching %s - its events arrive on every reply, there is nothing further to arm"
					% key
				),
			}
		var node: Node = scene.get_node_or_null(NodePath(node_path))
		if node == null:
			return {
				"ok": false,
				"error": (
					"no node at '%s' (paths resolve against the running scene root; '.' is the root itself)"
					% node_path
				),
			}
		if not node.has_signal(signal_name):
			return {
				"ok": false,
				"error": (
					"node '%s' has no signal '%s'. Its script declares: %s"
					% [node_path, signal_name, str(_script_signal_names(node))]
				),
			}
		var recorder: Variant = _recorder(_signal_arg_count(node, signal_name), key)
		if recorder is String:
			return {"ok": false, "error": String(recorder)}
		node.connect(signal_name, recorder)
		_watches[key] = true
	return {"ok": true, "watching": _watches.keys()}


func _script_signal_names(node: Node) -> Array:
	var names: Array = []
	var script: Variant = node.get_script()
	if script != null:
		for s in (script as Script).get_script_signal_list():
			names.append(String(s.get("name", "")))
	return names


func _signal_arg_count(node: Node, signal_name: String) -> int:
	for s in node.get_signal_list():
		if String(s.get("name", "")) == signal_name:
			return (s.get("args", []) as Array).size()
	return 0


# A Callable whose arity matches the signal's, or an error string: Godot drops
# an emission whose receiver takes a different argument count, so the recorder
# has to be built per arity.
func _recorder(argc: int, key: String) -> Variant:
	match argc:
		0:
			return func() -> void: _record_event(key, [])
		1:
			return func(a1: Variant) -> void: _record_event(key, [a1])
		2:
			return func(a1: Variant, a2: Variant) -> void: _record_event(key, [a1, a2])
		3:
			return func(a1: Variant, a2: Variant, a3: Variant) -> void: _record_event(key, [a1, a2, a3])
		4:
			return func(a1: Variant, a2: Variant, a3: Variant, a4: Variant) -> void: _record_event(key, [a1, a2, a3, a4])
		5:
			return func(a1: Variant, a2: Variant, a3: Variant, a4: Variant, a5: Variant) -> void: _record_event(key, [a1, a2, a3, a4, a5])
		6:
			return func(a1: Variant, a2: Variant, a3: Variant, a4: Variant, a5: Variant, a6: Variant) -> void: _record_event(key, [a1, a2, a3, a4, a5, a6])
	return "the signal declares %d arguments; game_watch records up to 6" % argc


func _record_event(key: String, args: Array) -> void:
	if _events.size() >= MAX_PENDING_EVENTS:
		_events_dropped += 1
		return
	var capped_args: Array = []
	for arg in args:
		capped_args.append(_jsonable(arg))
	_events.append({
		"signal": key,
		"args": capped_args,
		"physics_frame": Engine.get_physics_frames() - _start_frame,
	})


func _op_observe(msg: Dictionary) -> Dictionary:
	var values := _eval_all(msg.get("probes", []))
	var bad := _first_probe_error(values)
	if bad != "":
		return {"ok": false, "error": bad}
	var reply := {
		"ok": true,
		"probes": values,
		"frame": Engine.get_physics_frames() - _start_frame,
		# Engine singletons are out of an Expression probe's reach, so the render
		# throttle facts ride on the reply: they are how a caller (and the e2e
		# gate) can tell that a frozen game is not burning CPU drawing itself.
		"render": {"max_fps": Engine.max_fps, "frames_drawn": Engine.get_frames_drawn()},
	}
	if bool(msg.get("screenshot", false)):
		var shot := await _capture_frame()
		if shot.has("error"):
			return {"ok": false, "error": String(shot["error"])}
		reply["screenshot"] = shot["png_base64"]
		reply["screenshot_size"] = shot["size"]
		reply["viewport_size"] = _viewport_size()
	return reply


# The tree keeps rendering while paused, so waiting for a drawn frame here reads
# the current frame without letting the game advance by one. But "keeps
# rendering" is only true while something is actually drawing this window: inside
# the editor's embedded Game tab a covered window can stop drawing altogether,
# and awaiting frame_post_draw there never returns. Wait on the drawn-frame
# counter instead, bounded, so a game that is not being drawn says so in one
# second rather than hanging the op until the session's 120s deadline.
func _capture_frame() -> Dictionary:
	# The overlay is up during pauses (see _tick_recorder), and this is the
	# frame the agent reasons over - so it comes down for exactly this capture
	# and goes straight back. Hiding it costs one drawn frame, which the wait
	# below already needs anyway.
	var overlay_was_visible := _overlay != null and _overlay.visible
	if overlay_was_visible:
		_overlay.visible = false
	var shot := await _capture_frame_raw()
	if overlay_was_visible:
		_overlay.visible = true
	return shot


func _capture_frame_raw() -> Dictionary:
	var drawn_before := Engine.get_frames_drawn()
	var waited := 0
	while Engine.get_frames_drawn() == drawn_before:
		if waited >= CAPTURE_DRAW_TIMEOUT_FRAMES:
			return {
				"error": (
					"the game drew no frame in %d process frames, so there is nothing new to "
					% CAPTURE_DRAW_TIMEOUT_FRAMES
					+ (
						"capture (frames_drawn stuck at %d, window visible=%s). "
						% [drawn_before, get_window().visible]
					)
					+ "A game embedded in the editor's Game tab stops drawing while that window "
					+ "is covered or minimized; raise the editor to capture frames."
				)
			}
		await get_tree().process_frame
		waited += 1
	var tex := get_tree().get_root().get_texture()
	if tex == null:
		return {"error": "root viewport texture is null"}
	var img: Image = tex.get_image()
	if img == null or img.is_empty():
		return {"error": "the captured frame was empty"}
	var longest: int = maxi(img.get_width(), img.get_height())
	if longest > MAX_FRAME_EDGE:
		img.resize(
			img.get_width() * MAX_FRAME_EDGE / longest,
			img.get_height() * MAX_FRAME_EDGE / longest,
			Image.INTERPOLATE_LANCZOS
		)
	return {
		"png_base64": Marshalls.raw_to_base64(img.save_png_to_buffer()),
		"size": [img.get_width(), img.get_height()],
	}


# Called every process frame, recording or not. The pause check is the whole
# "only while playing" rule and the whole contamination guard at once: the
# session freezes the tree between every op, so thinking time is never captured,
# and game_observe screenshots - the evidence the agent judges - are only ever
# taken while frozen, which is exactly when the overlay is not on screen. No
# bookkeeping, no flag anybody has to keep correct.
func _tick_recorder(delta: float) -> void:
	if _record_dir.is_empty():
		return
	var playing := not get_tree().paused
	# The overlay stays UP while the tree is frozen. Between ops is most of a
	# run's wall clock, and it is exactly when somebody glancing at the Game tab
	# sees a motionless game and cannot tell whether Ziva is working or wedged.
	# Evidence stays clean because _capture_frame hides it for the one frame it
	# reads, not because the overlay is absent.
	if not playing:
		if _overlay_dirty():
			_overlay_draw.queue_redraw()
		return
	_record_live_ms += delta * 1000.0
	var cursor: Vector2 = get_viewport().get_mouse_position()
	if _trail.is_empty() or (_trail[-1] as Vector2).distance_squared_to(cursor) > 4.0:
		_trail.append(cursor)
		if _trail.size() > TRAIL_POINTS:
			_trail.remove_at(0)
	if _overlay_dirty():
		_overlay_draw.queue_redraw()
	if _capturing:
		# frame_post_draw never arrives while nothing is drawing this window, and
		# a Game tab covered by another editor panel is enough to stop it (see
		# _capture_frame). The recorder would then stall while live_ms kept
		# running, and the encoder would stretch the frames it did get across the
		# whole run - a video that is wrong about the game and says nothing.
		_capture_waited += 1
		if _capture_waited > CAPTURE_DRAW_TIMEOUT_FRAMES:
			_fail_recording(
				"the game drew no frame in %d process frames while a capture was pending"
				% CAPTURE_DRAW_TIMEOUT_FRAMES
			)
		return
	if not _record_error.is_empty():
		return
	var physics := Engine.get_physics_frames()
	if _record_last_physics >= 0 and physics - _record_last_physics < _record_stride:
		return
	_record_last_physics = physics
	_capture_waited = 0
	_capture_recording_frame()


# Awaiting frame_post_draw is what makes the readback land on a frame that was
# actually DRAWN; without it get_image() returns whatever the GPU last resolved,
# which on a paused-then-thawed game is the frame before the act. The await also
# makes this a coroutine, so _capturing keeps the next process frame from
# starting a second one on top of it.
func _capture_recording_frame() -> void:
	_capturing = true
	await RenderingServer.frame_post_draw
	var img: Image = get_viewport().get_texture().get_image()
	if img == null or img.is_empty():
		_fail_recording("the viewport read back an empty image")
		return
	var path := "%s/frame_%06d.jpg" % [_record_dir, _record_next]
	var err := img.save_jpg(path, RECORD_JPEG_QUALITY)
	if err != OK:
		_fail_recording("could not write %s (error %d)" % [path, err])
		return
	_record_kept.append(_record_next)
	_record_next += 1
	if _record_kept.size() >= _record_max_frames:
		_decimate()
	_write_recording_json()
	_capturing = false


# The cap is reached by long runs, and a long run's END is where the verdict is
# decided - so the stride doubles and every second frame already on disk goes,
# rather than the recorder stopping and losing the part that mattered. The frame
# rate stays uniform, disk stays bounded, and the whole run survives.
func _decimate() -> void:
	_record_stride *= 2
	var kept := PackedInt32Array()
	for i in range(_record_kept.size()):
		if i % 2 == 0:
			kept.append(_record_kept[i])
		else:
			DirAccess.remove_absolute("%s/frame_%06d.jpg" % [_record_dir, _record_kept[i]])
	_record_kept = kept


# Rewritten after every capture rather than once at the end: a game that crashes
# or is killed mid-run still leaves the encoder an accurate account of what is
# on disk, and the frame rate is computed from live_ms - so a stale one would
# play the whole run back at the wrong speed.
func _write_recording_json() -> void:
	var payload := {
		"frames": _record_kept.size(),
		"live_ms": int(_record_live_ms),
		"stride": _record_stride,
		"physics_hz": Engine.physics_ticks_per_second,
	}
	if not _record_error.is_empty():
		payload["error"] = _record_error
	var f := FileAccess.open("%s/recording.json" % _record_dir, FileAccess.WRITE)
	if f == null:
		_record_error = "could not open recording.json in " + _record_dir
		printerr("ziva_input_harness: recording stopped - " + _record_error)
		return
	f.store_string(JSON.stringify(payload))
	f.close()


# A recording is evidence, so a capture that stops silently is the worst
# outcome: the video ends mid-run and looks like the GAME did. Say so once, stop
# trying, and carry the reason in recording.json so the encoder reports it with
# the run instead of shipping a truncated clip as a finding.
func _fail_recording(why: String) -> void:
	_record_error = why
	_capturing = false
	printerr("ziva_input_harness: recording stopped - " + why)
	_write_recording_json()


func _build_overlay() -> void:
	_overlay = CanvasLayer.new()
	# Above the game's own HUD layers, and running while the tree is frozen so
	# _tick_recorder can hide it before the next observation is captured.
	_overlay.layer = OVERLAY_LAYER
	_overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	_overlay_draw = Node2D.new()
	_overlay_draw.draw.connect(_draw_overlay)
	_overlay.add_child(_overlay_draw)
	add_child(_overlay)


# Every event the game receives, ours and anyone else's. _held is therefore a
# measurement rather than a claim: an act that says it is holding W while the
# game never saw a W draws an empty chip row under a caption promising one.
func _note_overlay_event(event: InputEvent) -> void:
	var label := ""
	var pressed := false
	if event is InputEventKey:
		var key: InputEventKey = event
		if key.is_echo():
			return
		var code: Key = key.keycode if key.keycode != KEY_NONE else key.physical_keycode
		label = OS.get_keycode_string(code) if code != KEY_NONE else String.chr(key.unicode)
		pressed = key.pressed
	elif event is InputEventMouseButton:
		var button: InputEventMouseButton = event
		label = String(MOUSE_LABELS.get(button.button_index, "mouse %d" % button.button_index))
		pressed = button.pressed
		if pressed:
			# The POLLED cursor, not the event's position: the event carries
			# window pixels (see _click_at) and everything drawn here is in
			# canvas pixels, which is what get_mouse_position reports.
			_ripples.append([get_viewport().get_mouse_position(), Time.get_ticks_msec()])
	elif event is InputEventAction:
		var action: InputEventAction = event
		label = String(action.action)
		pressed = action.pressed
	else:
		return
	if label.is_empty():
		return
	# A bare modifier this session did not send is the HOST's keyboard reaching
	# the game. Worse, a desktop that grabs the key-up (KWin swallows Super) never
	# delivers the release, so the chip sticks for the rest of the run.
	if label in BARE_MODIFIERS and _injecting == 0:
		return
	if pressed:
		_held[label] = true
	else:
		_held.erase(label)


# Pointer first and the panels over it: the gate probes the caption panel, the
# REC badge and the first held-key chip by coordinate, and a cursor that wandered
# into any of them would change the pixel it reads.
func _draw_overlay() -> void:
	var size: Vector2 = get_viewport().get_visible_rect().size
	var font: Font = ThemeDB.fallback_font
	var frozen := get_tree().paused

	if _trail.size() > 1:
		_overlay_draw.draw_polyline(PackedVector2Array(_trail), TRAIL_COLOR, 3.0)
	var now := Time.get_ticks_msec()
	var alive: Array = []
	for ripple in _ripples:
		var age: float = float(now - int(ripple[1])) / float(RIPPLE_MS)
		if age > 1.0:
			continue
		alive.append(ripple)
		_overlay_draw.draw_arc(
			ripple[0], 12.0 + age * 48.0, 0.0, TAU, 32, Color(CURSOR_COLOR, 1.0 - age), 3.0
		)
	_ripples = alive
	var cursor: Vector2 = get_viewport().get_mouse_position()
	_overlay_draw.draw_arc(cursor, 14.0, 0.0, TAU, 24, CURSOR_COLOR, 3.0)
	_overlay_draw.draw_line(cursor - Vector2(22, 0), cursor + Vector2(22, 0), CURSOR_COLOR, 2.0)
	_overlay_draw.draw_line(cursor - Vector2(0, 22), cursor + Vector2(0, 22), CURSOR_COLOR, 2.0)

	# Two lines, sized to their own text and floated over the game rather than a
	# band laid across it.
	# Falls back to the SESSION's goal: the five settle frames after every
	# game_start are recorded before any act exists, and across a run with many
	# restarts those frames can be most of the footage.
	var goal := _intent
	if goal.is_empty():
		goal = ("GOAL: " + _session_goal) if not _session_goal.is_empty() else "no stated goal"
	var under := (
		"paused between actions - Ziva is deciding what to do next"
		if frozen
		else _input_line(cursor)
	)
	var pad := 22.0
	# Only the GOAL is fitted. The line under it carries the live pointer, so its
	# text changes every frame - fitting that thrashes the memo and costs render
	# frames the GAME samples input on: measured, a drag landed at x=270 instead
	# of 300 because the fixture polls the cursor once per drawn frame.
	var goal_size := _fit_caption(font, goal, size.x - 120.0, CAPTION_FONT_SIZE)
	var under_size := CAPTION_SUB_FONT_SIZE
	var goal_w: float = font.get_string_size(goal, HORIZONTAL_ALIGNMENT_LEFT, -1, goal_size).x
	var under_w: float = font.get_string_size(under, HORIZONTAL_ALIGNMENT_LEFT, -1, under_size).x
	var block_w: float = maxf(goal_w, under_w) + pad * 2.0
	var block_h: float = float(goal_size) + float(under_size) + pad * 2.0
	var bx: float = (size.x - block_w) * 0.5
	var by: float = size.y - CHIP_ROW_GAP - block_h
	_overlay_draw.draw_rect(Rect2(bx, by, block_w, block_h), CAPTION_PANEL_COLOR)
	_overlay_draw.draw_rect(Rect2(bx, by, 3.0, block_h), REC_COLOR)
	_overlay_draw.draw_string(
		font, Vector2(bx + pad, by + pad + float(goal_size) * 0.78), goal,
		HORIZONTAL_ALIGNMENT_LEFT, -1, goal_size, Color(0.99, 0.95, 0.74)
	)
	_overlay_draw.draw_string(
		font, Vector2(bx + pad, by + pad + float(goal_size) + float(under_size) * 0.82), under,
		HORIZONTAL_ALIGNMENT_LEFT, -1, under_size, Color(0.74, 0.87, 0.99)
	)

	# Held-input chips, centred under the caption.
	# _held is keyed by label, so take the keys once: indexing it positionally
	# throws inside the draw callback, and everything after the throw - the
	# sentinels included - silently stops rendering.
	var labels: Array = _held.keys()
	if not labels.is_empty():
		var widths: Array = []
		var total := 0.0
		for label in labels:
			var w: float = font.get_string_size(
				String(label), HORIZONTAL_ALIGNMENT_LEFT, -1, CHIP_FONT_SIZE
			).x + 30.0
			widths.append(w)
			total += w + 10.0
		var cx: float = (size.x - total) * 0.5
		for i in range(labels.size()):
			var w2: float = widths[i]
			var chip := Rect2(cx, size.y - CHIP_ROW_GAP + 14.0, w2, CHIP_HEIGHT)
			_overlay_draw.draw_rect(chip, CHIP_PANEL_COLOR)
			_overlay_draw.draw_rect(chip, CURSOR_COLOR, false, 2.0)
			_overlay_draw.draw_string(
				font, Vector2(cx + 15.0, chip.position.y + 24.0), String(labels[i]),
				HORIZONTAL_ALIGNMENT_LEFT, -1, CHIP_FONT_SIZE, Color(1, 1, 1, 0.97)
			)
			cx += w2 + 10.0

	# REC: a dot and a word, no box, bottom-left. Top-left is
	# where games put their own debug text - Godotcraft's "Press ` to toggle this
	# panel" ran straight through the badge - and the corner under the caption is
	# the one place nothing competes for.
	var rec_y := size.y - OVERLAY_PAD - 7.0
	_overlay_draw.draw_circle(
		Vector2(OVERLAY_PAD + 7.0, rec_y), 7.0,
		Color(0.55, 0.55, 0.6) if frozen else REC_COLOR
	)
	# The word sits on raw gameplay with no panel behind it, so it needs its own
	# contrast: white on Godotcraft's lit grass was unreadable without this.
	var rec_label := "PAUSED" if frozen else "REC"
	_overlay_draw.draw_string(
		font, Vector2(OVERLAY_PAD + 23.0, rec_y + 8.0), rec_label,
		HORIZONTAL_ALIGNMENT_LEFT, -1, CHIP_FONT_SIZE, Color(0, 0, 0, 0.55)
	)
	_overlay_draw.draw_string(
		font, Vector2(OVERLAY_PAD + 22.0, rec_y + 7.0), rec_label,
		HORIZONTAL_ALIGNMENT_LEFT, -1, CHIP_FONT_SIZE, Color(1, 1, 1, 0.93)
	)

	# Sentinel strips: the ONLY thing the e2e reads by coordinate. Opaque, so a
	# lossy JPEG keeps their colour; tiny, so they cost the viewer nothing.
	_overlay_draw.draw_rect(Rect2(SENTINEL_X, SENTINEL_Y, SENTINEL_W, SENTINEL_H), PANEL_COLOR)
	if not labels.is_empty():
		_overlay_draw.draw_rect(
			Rect2(SENTINEL_X + SENTINEL_W + 8.0, SENTINEL_Y, SENTINEL_W, SENTINEL_H), CHIP_COLOR
		)
	# Recording state gets a sentinel of its own so the gate never has to sample
	# the badge itself.
	if not frozen:
		_overlay_draw.draw_rect(
			Rect2(SENTINEL_X + (SENTINEL_W + 8.0) * 2.0, SENTINEL_Y, SENTINEL_W, SENTINEL_H),
			REC_COLOR
		)


## Redraw only when the overlay would come out different. It is drawn every DRAWN
## frame, and the game samples input on those same frames - repainting an
## identical picture 60 times a second takes render budget straight out of the
## game it is filming. Compared field by field rather than through a formatted
## key: building one string per frame cost more than the repaint it saved.
func _overlay_dirty() -> bool:
	var cursor: Vector2i = Vector2i(get_viewport().get_mouse_position())
	var frozen := get_tree().paused
	if (
		cursor == _sig_cursor
		and _held.size() == _sig_held
		and _intent.length() == _sig_intent
		and _ripples.size() == _sig_ripples
		and frozen == _sig_frozen
	):
		return false
	_sig_cursor = cursor
	_sig_held = _held.size()
	_sig_intent = _intent.length()
	_sig_ripples = _ripples.size()
	_sig_frozen = frozen
	return true


## Largest size at or below `base` whose string fits `limit`, floored at
## CAPTION_FONT_MIN. Memoised because it runs per caption line per DRAWN frame,
## and the search is a get_string_size call per step: uncached it cost measured
## render frames (94 against a floor of 100 in the gate's paused-cap arm).
func _fit_caption(font: Font, text: String, limit: float, base: int) -> int:
	var key := "%s|%d|%d" % [text, int(limit), base]
	if _caption_fit.has(key):
		return int(_caption_fit[key])
	var size_px := base
	while size_px > CAPTION_FONT_MIN:
		if font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size_px).x <= limit:
			break
		size_px -= 1
	# The caption text changes with the act, not the frame, so this stays tiny;
	# the clear keeps a long run from accumulating one entry per distinct goal.
	if _caption_fit.size() > 64:
		_caption_fit.clear()
	_caption_fit[key] = size_px
	return size_px


func _input_line(cursor: Vector2) -> String:
	var held := "nothing held" if _held.is_empty() else ", ".join(PackedStringArray(_held.keys()))
	return "game receives: %s | pointer %d,%d" % [held, int(cursor.x), int(cursor.y)]


# One press/hold/release cycle, counted in PHYSICS frames rather than wall-clock
# or render frames: an op has to be reproducible, and the fixed physics tick is
# the unit the game itself samples input in - render frames move with how fast
# the machine draws (see MIN_HOLD_FRAMES).
#
# `sustain` leaves the input DOWN when the act ends, and `release` lets a later
# act lift it. Without that, a mechanic needing a hold longer than one act is
# unreachable: if every act released everything at its end, a game that
# accumulates while held and decays while not (mining, a charged attack, a drawn
# bow, aim-down-sights) would reset between acts and never finish.
#
# With `wait_active` (the act carries an `until`), a pressable input does not
# hold-and-release here at all: it stays DOWN for the whole wait and _op_act
# lifts it when the wait resolves.
func _deliver(entry: Dictionary, wait_active: bool) -> Dictionary:
	var label := _label(entry)
	var kind := String(entry.get("type", "action"))
	if bool(entry.get("release", false)):
		if not _sustained.has(label):
			return {
				"label": label,
				"type": kind,
				"dropped": (
					"nothing to release: %s is not being held. Held right now: %s"
					% [label, str(_sustained.keys())]
				),
			}
		await _dispatch_input(_sustained[label], false)
		await get_tree().physics_frame
		_sustained.erase(label)
		return {
			"label": label,
			"type": kind,
			"released": true,
			"release_frame": Engine.get_physics_frames() - _start_frame,
		}

	# A servo is a whole closed loop, not an edge pair: it presses and releases
	# its own inputs until the probed value sits on the target. Self-contained
	# like a drag, so `until` auto-holding does not apply to it.
	if kind == "servo":
		return await _dispatch_servo(entry, label)

	# A drag is one gesture, not three inputs the caller has to assemble: press,
	# absolute-position motion interpolated across frames while held, release at
	# the end point. It spans frames itself, so it cannot go through the
	# press/hold/release path below.
	#
	# It exists because tool affordances shape behaviour. Games commonly poll
	# `get_viewport().get_mouse_position()` for aiming and treat the drag as their
	# PRIMARY control, with keys as a coarse fallback; without a drag every run
	# would use the fallback and inherit its granularity.
	if kind == "drag":
		return await _dispatch_drag(entry, label)

	# Aligned to the physics tick before dispatching, so every press lands at the
	# same point in a tick and N identical taps poll identically - a press issued
	# mid-tick loses part of its first tick (measured: [3,4,4] for three
	# identical 4-frame taps, the first dispatched straight out of the freeze).
	await get_tree().physics_frame
	var press_frame := Engine.get_physics_frames() - _start_frame
	var dropped: String = await _dispatch_input(entry, true)
	if dropped != "":
		return {"label": label, "type": kind, "dropped": dropped}
	var record := {
		"label": label,
		"type": kind,
		"press_frame": press_frame,
	}
	if kind == "motion":
		record["released"] = false  # edgeless: a motion event has no release
		return record
	if wait_active:
		if bool(entry.get("sustain", false)):
			_sustained[label] = entry.duplicate()
			record["released"] = false
			record["sustained"] = true
			return record
		_wait_held[label] = entry.duplicate()
		record["released"] = false
		record["held_for_wait"] = true
		return record
	var hold: int = maxi(int(entry.get("hold_frames", MIN_HOLD_FRAMES)), MIN_HOLD_FRAMES)
	var held := 0
	while held < hold:
		await get_tree().physics_frame
		held += 1
	record["hold_frames"] = held
	if bool(entry.get("sustain", false)):
		_sustained[label] = entry.duplicate()
		record["released"] = false
		record["sustained"] = true
		return record
	await _dispatch_input(entry, false)
	await get_tree().physics_frame
	record["released"] = true
	record["release_frame"] = Engine.get_physics_frames() - _start_frame
	return record


# Lift everything the act auto-held for its `until` wait, stamping the release
# into each entry's delivery record so the trace shows the hold's true length.
# Returns whether anything was lifted.
func _release_wait_held(delivered: Array) -> bool:
	if _wait_held.is_empty():
		return false
	for label in _wait_held.keys():
		await _dispatch_input(_wait_held[label], false)
		for record in delivered:
			if record.get("label") == label and bool(record.get("held_for_wait", false)):
				record["released"] = true
				record["release_frame"] = Engine.get_physics_frames() - _start_frame
				record["hold_frames"] = int(record["release_frame"]) - int(record["press_frame"])
	_wait_held.clear()
	await get_tree().physics_frame
	return true


# Resolve a drag endpoint: either explicit viewport pixels, or the centre of a
# Control, or the projected screen position of a 3D point the caller names.
func _drag_point(entry: Dictionary, key: String) -> Variant:
	var spec: Variant = entry.get(key)
	if spec is Dictionary and (spec as Dictionary).has("x") and (spec as Dictionary).has("y"):
		return Vector2(float(spec["x"]), float(spec["y"]))
	if spec is String:
		var control: Control = _resolve_target(String(spec))
		if control == null:
			return "no Control matched %s '%s'" % [key, String(spec)]
		return control.get_global_rect().get_center()
	return "drag needs %s as {\"x\":<px>,\"y\":<px>} or a Control name" % key


# Press at `from`, glide to `to` across `frames`, release. Every step sends the
# ABSOLUTE position, because a game that polls get_viewport().get_mouse_position()
# never sees `relative` at all - the existing `motion` type is relative-only and
# pins position to the viewport centre, which such a game reads as "the cursor
# never moved".
func _dispatch_drag(entry: Dictionary, label: String) -> Dictionary:
	var from_point: Variant = _drag_point(entry, "from")
	if from_point is String:
		return {"label": label, "type": "drag", "dropped": from_point}
	var to_point: Variant = _drag_point(entry, "to")
	if to_point is String:
		return {"label": label, "type": "drag", "dropped": to_point}
	var start: Vector2 = from_point
	var end: Vector2 = to_point
	var steps: int = maxi(int(entry.get("frames", 12)), 2)
	var button: MouseButton = _button_index(entry)

	var press_frame := Engine.get_physics_frames() - _start_frame
	_move_mouse(start, Vector2.ZERO)
	await get_tree().physics_frame
	_click_at(start, button, true)
	await get_tree().physics_frame

	var previous := start
	for step in range(1, steps + 1):
		var point: Vector2 = start.lerp(end, float(step) / float(steps))
		_move_mouse(point, point - previous)
		previous = point
		await get_tree().physics_frame

	# Held for however long the caller asked beyond the glide, so a game that
	# needs to settle its aim before the release gets those frames.
	var extra: int = maxi(int(entry.get("hold_frames", 0)), 0)
	for _i in range(extra):
		await get_tree().physics_frame

	if bool(entry.get("sustain", false)):
		_sustained[label] = {"type": "mouse", "button": entry.get("button", "left"), "x": end.x, "y": end.y}
		return {
			"label": label,
			"type": "drag",
			"press_frame": press_frame,
			"from": [start.x, start.y],
			"to": [end.x, end.y],
			"frames": steps,
			"released": false,
			"sustained": true,
		}
	_click_at(end, button, false)
	await get_tree().physics_frame
	return {
		"label": label,
		"type": "drag",
		"press_frame": press_frame,
		"release_frame": Engine.get_physics_frames() - _start_frame,
		"from": [start.x, start.y],
		"to": [end.x, end.y],
		"frames": steps,
		"released": true,
	}


# Signed distance from value to target. With `wrap` (e.g. TAU for radians) the
# error is folded into [-wrap/2, wrap/2], so an angular servo takes the short
# way round instead of unwinding a whole turn.
func _servo_error(target: float, value: float, wrap: float) -> float:
	if wrap > 0.0:
		return wrapf(target - value, -wrap / 2.0, wrap / 2.0)
	return target - value


# Closed-loop input: drive a probed value onto a target using a pair of held
# inputs. This is the loop a caller otherwise runs across ops - press, re-probe,
# correct - moved to frame speed: at op speed it costs two tool calls per
# correction and the caller has to know the per-tap quantum, here neither is
# needed. Bang-bang: hold whichever input shrinks the error, release on
# tolerance or overshoot, settle a frame, pulse again. Sampled per PROCESS
# frame, the fastest the engine exposes, so the release lands within one frame
# of the value crossing the band - open-loop taps cannot do better than their
# whole-tick quantum.
func _dispatch_servo(entry: Dictionary, label: String) -> Dictionary:
	for field in ["probe", "target", "increase", "decrease"]:
		if not entry.has(field):
			return {
				"label": label,
				"type": "servo",
				"dropped": "a servo needs '%s' (got keys %s)" % [field, str(entry.keys())],
			}
	var probe_expr := String(entry["probe"])
	# Models keep sending the computed target as a quoted number. A string that
	# IS a number is accepted as the number it names; only a genuine non-number is
	# refused, by type.
	if entry["target"] is String and String(entry["target"]).is_valid_float():
		entry["target"] = String(entry["target"]).to_float()
	if not _is_number(entry["target"]):
		return {
			"label": label,
			"type": "servo",
			"dropped": (
				"servo target must be a JSON number, got the %s %s"
				% [type_string(typeof(entry["target"])), str(entry["target"])]
			),
		}
	var target := float(entry["target"])
	var tolerance: float = absf(float(entry.get("tolerance", 0.01)))
	var wrap := float(entry.get("wrap", 0.0))
	var budget: int = maxi(int(entry.get("max_physics_frames", 600)), 1)
	var start_physics := Engine.get_physics_frames()
	var deadline := Time.get_ticks_msec() + UNTIL_WALL_CLOCK_BUDGET_MS

	var first := _eval_raw(probe_expr)
	if first.has("error"):
		return {"label": label, "type": "servo", "dropped": "servo probe: " + String(first["error"])}
	if not _is_number(first["value"]):
		return {
			"label": label,
			"type": "servo",
			"dropped": (
				"servo probe '%s' evaluates to %s - a servo can only drive a number"
				% [probe_expr, str(first["value"])]
			),
		}
	var value: float = float(first["value"])
	var start_value := value
	var pulses := 0
	var held := {}  # the increase/decrease entry currently pressed
	var held_sign := 0
	var pulse_error := 0.0  # |error| when the current pulse began
	var last_value := value
	var last_moved_physics := start_physics
	var settled := 0
	var fail := ""

	while true:
		if Engine.get_physics_frames() - start_physics >= budget:
			fail = "ran out of frames"
			break
		if Time.get_ticks_msec() >= deadline:
			fail = "ran out of wall clock (%ds)" % (UNTIL_WALL_CLOCK_BUDGET_MS / 1000)
			break
		var probed := _eval_raw(probe_expr)
		if probed.has("error"):
			fail = "the probe stopped evaluating mid-servo: " + String(probed["error"])
			break
		value = float(probed["value"])
		var error := _servo_error(target, value, wrap)
		# An EDGELESS channel (relative mouse motion - a captured first-person
		# camera reads nothing else) has no held state to bang-bang: a pulse
		# EMITS one scaled delta instead, and the closed loop absorbs the game's
		# unknown sensitivity.
		var side: Dictionary = (entry["increase"] if error > 0.0 else entry["decrease"]) as Dictionary
		if held.is_empty() and String(side.get("type", "action")) == "motion":
			if absf(error) <= tolerance:
				settled += 1
				if settled >= 2:
					break
				await get_tree().process_frame
				continue
			settled = 0
			var sign_now := 1 if error > 0.0 else -1
			if sign_now != held_sign:
				held_sign = sign_now
				pulse_error = absf(error)
			if value != last_value:
				last_moved_physics = Engine.get_physics_frames()
			elif pulses > 0 and Engine.get_physics_frames() - last_moved_physics >= SERVO_STALL_FRAMES:
				return {
					"label": label,
					"type": "servo",
					"dropped": (
						"%d motion pulses over %d physics frames never moved '%s' from %s. "
						% [pulses, SERVO_STALL_FRAMES, probe_expr, str(value)]
						+ "This channel does not drive that probe: find the one the game "
						+ "actually reads (grep its input handling), or the value this "
						+ "channel does change."
					),
				}
			if absf(error) > pulse_error + maxf(tolerance * 4.0, 0.000001):
				return {
					"label": label,
					"type": "servo",
					"dropped": (
						"the %s motion pulses made the error GROW (|%.4f| -> |%.4f| against target %s): "
						% [
							"increase" if held_sign > 0 else "decrease",
							pulse_error,
							absf(error),
							str(target),
						]
						+ "the increase/decrease pair is inverted for '%s'. Swap them and servo again."
						% probe_expr
					),
				}
			last_value = value
			# The caller's dx/dy is the LARGEST pulse; near the target it scales
			# down so one pulse cannot fly across the tolerance band.
			var factor := clampf(absf(error) / maxf(tolerance * 8.0, 0.000001), 0.05, 1.0)
			var pulse := side.duplicate()
			pulse["dx"] = float(side.get("dx", 0)) * factor
			pulse["dy"] = float(side.get("dy", 0)) * factor
			var dropped_pulse := _dispatch_edge(pulse, true)
			if dropped_pulse != "":
				return {"label": label, "type": "servo", "dropped": "servo motion pulse: " + dropped_pulse}
			pulses += 1
			await get_tree().process_frame
			continue
		if held.is_empty():
			if absf(error) <= tolerance:
				settled += 1
				if settled >= 2:
					break
			else:
				settled = 0
				held_sign = 1 if error > 0.0 else -1
				held = (entry["increase"] if held_sign > 0 else entry["decrease"]) as Dictionary
				var dropped := _dispatch_edge(held, true)
				if dropped != "":
					return {
						"label": label,
						"type": "servo",
						"dropped": (
							"servo %s input: %s"
							% ["increase" if held_sign > 0 else "decrease", dropped]
						),
					}
				pulses += 1
				pulse_error = absf(error)
				last_value = value
				last_moved_physics = Engine.get_physics_frames()
		else:
			if value != last_value:
				last_moved_physics = Engine.get_physics_frames()
			elif Engine.get_physics_frames() - last_moved_physics >= SERVO_STALL_FRAMES:
				_dispatch_edge(held, false)
				return {
					"label": label,
					"type": "servo",
					"dropped": (
						"the %s input was held %d physics frames and '%s' never moved from %s. "
						% [
							"increase" if held_sign > 0 else "decrease",
							SERVO_STALL_FRAMES,
							probe_expr,
							str(value),
						]
						+ "This input does not drive that probe: find the channel the game "
						+ "actually reads (grep its input handling), or the value this input "
						+ "does change."
					),
				}
			last_value = value
			if absf(error) <= tolerance or signf(error) != float(held_sign):
				_dispatch_edge(held, false)
				held = {}
			elif absf(error) > pulse_error + maxf(tolerance * 4.0, 0.000001):
				_dispatch_edge(held, false)
				return {
					"label": label,
					"type": "servo",
					"dropped": (
						"holding the %s input made the error GROW (|%.4f| -> |%.4f| against target %s): "
						% [
							"increase" if held_sign > 0 else "decrease",
							pulse_error,
							absf(error),
							str(target),
						]
						+ "the increase/decrease pair is inverted for '%s'. Swap them and servo again."
						% probe_expr
					),
				}
		await get_tree().process_frame

	if not held.is_empty():
		_dispatch_edge(held, false)
		await get_tree().physics_frame
	if fail != "":
		return {
			"label": label,
			"type": "servo",
			"dropped": (
				"servo on '%s' %s: start %s, end %s (target %s +/- %s) after %d pulses and %d physics frames. "
				% [
					probe_expr,
					fail,
					str(start_value),
					str(value),
					str(target),
					str(tolerance),
					pulses,
					Engine.get_physics_frames() - start_physics,
				]
				+ "If it was oscillating, the tolerance is finer than this input's smallest "
				+ "step - widen it; if it was still converging, raise max_physics_frames."
			),
		}
	return {
		"label": label,
		"type": "servo",
		"probe": probe_expr,
		"start": start_value,
		"end": value,
		"target": target,
		"tolerance": tolerance,
		"satisfied": true,
		"pulses": pulses,
		"physics_frames": Engine.get_physics_frames() - start_physics,
		"press_frame": start_physics - _start_frame,
		"release_frame": Engine.get_physics_frames() - _start_frame,
		"released": true,
	}


# Move the pointer to an absolute position, both ways, because games read it two
# different ways and only one of them is an event.
#
# `warp_mouse` is the load-bearing half: `get_viewport().get_mouse_position()`
# reports where the real cursor is, and a synthesized InputEventMouseMotion does
# NOT move it however carefully `position` is set. A game that polls the cursor
# while a button is held - which is every slingshot aim, every drawing tool -
# sees a parsed-only event as no movement at all. Measured: with the event alone
# the fixture's drag distance stayed exactly 0 across a full 10-frame gesture.
#
# The parsed event is still sent, for the games that listen for `relative`
# instead (a captured first-person camera reads nothing else). Its coordinates
# are WINDOW pixels like a real device's - see _click_at.
func _move_mouse(position: Vector2, relative: Vector2) -> void:
	# Seated, the SubViewport tracks the pointer from the motion event below, so
	# warping is both unnecessary and the exact thing that steals the user's
	# cursor. Unseated, the warp is still load-bearing (see the note above).
	if _seat == null:
		Input.warp_mouse(_to_window(position))
	var motion := InputEventMouseMotion.new()
	motion.position = _to_window(position)
	motion.global_position = motion.position
	motion.relative = _to_window_delta(relative)
	_inject(motion)


# Callers speak VIEWPORT pixels, `warp_mouse` and parsed events WINDOW pixels; the
# stretch transform carries both the scale and the letterbox offset between them.
func _to_window(position: Vector2) -> Vector2:
	return get_viewport().get_final_transform() * position


func _to_window_delta(relative: Vector2) -> Vector2:
	return get_viewport().get_final_transform().basis_xform(relative)


# Mouse x,y are viewport pixels while a screenshot can be smaller, so replies
# that carry a frame carry this too for the caller to scale between them.
func _viewport_size() -> Array:
	var size: Vector2 = get_viewport().get_visible_rect().size
	return [int(size.x), int(size.y)]


# A game must never be left with a key stuck down: the next session, or the
# player who takes the editor back, would inherit it.
func _release_all_sustained() -> Array:
	var lifted: Array = []
	for label in _sustained.keys():
		await _dispatch_input(_sustained[label], false)
		lifted.append(label)
	_sustained.clear()
	if not lifted.is_empty():
		await get_tree().physics_frame
	return lifted


func _op_act(msg: Dictionary) -> Dictionary:
	_intent = String(msg.get("intent", ""))
	var probes: Array = msg.get("probes", [])
	var before := _eval_all(probes)
	var world_before := _world_snapshot()
	var bad := _first_probe_error(before)
	if bad != "":
		return {"ok": false, "error": bad}

	var until_spec: Dictionary = msg.get("until", {})
	var until := String(until_spec.get("expression", ""))
	var baseline: Variant = null
	if until != "":
		var probed := _eval(until)
		if probed.has("error"):
			return {"ok": false, "error": "until: " + String(probed["error"])}
		baseline = probed["value"]

	var start := Engine.get_physics_frames()
	_thaw()
	_foreign_in_act = 0
	_foreign_labels = []
	var delivered: Array = []
	for entry in msg.get("inputs", []):
		delivered.append(await _deliver(entry, until != ""))

	# An undeliverable input makes the whole act a lie: the rest of the sequence
	# ran against a state the caller never asked for. Say so instead of returning
	# probe values that look like the game misbehaved. Anything already pressed
	# for the wait is lifted first - a refused act must not leave keys down.
	for record in delivered:
		if record.has("dropped"):
			await _release_wait_held(delivered)
			_freeze()
			return {
				"ok": false,
				"error": (
					"input %s could not be delivered: %s" % [record["label"], record["dropped"]]
				),
				"delivered": delivered,
			}

	# Sampled at the release edge, because "ended lower than it started" cannot
	# tell a decaying hold from an input that simply drives the value DOWN - a left
	# turn lowering a camera angle, a restart zeroing a stroke count. Both read
	# identically at the act boundary. Only a value that ROSE while held and FELL once let go is the
	# mechanic this warning is for. For an `until` act the release edge is where
	# the wait resolves, so the sample happens after the wait below instead.
	var released_something := false
	for record in delivered:
		if bool(record.get("released", false)) and record.has("press_frame"):
			released_something = true
	var at_release := {}
	if released_something and _sustained.is_empty():
		at_release = _eval_all(probes)

	var satisfied := false
	var satisfied_at_release := false
	var waited := 0
	var exhausted_wall_clock := false
	var settled: Variant = baseline
	if until != "":
		var budget := int(until_spec.get("timeout_frames", 0))
		var deadline := Time.get_ticks_msec() + UNTIL_WALL_CLOCK_BUDGET_MS
		while true:
			var probed := _eval(until)
			if probed.has("error"):
				await _release_wait_held(delivered)
				_freeze()
				return {"ok": false, "error": "until stopped evaluating mid-act: " + String(probed["error"])}
			settled = probed["value"]
			# Truthiness, not change-from-baseline: a predicate that is ALREADY
			# true - including immediately after the inputs land - is satisfied
			# now, not after a timeout spent waiting for it to become false.
			if _truthy(settled):
				satisfied = true
				break
			if waited >= budget:
				break
			# timeout_frames bounds frames, not time, and a frame costs whatever
			# this game costs. Without a wall-clock stop a heavy game can spend
			# longer here than the session is willing to wait, and then the op
			# deadline fires while this loop still holds `_serving` - so the
			# harness stops reading the socket and every later op dies too.
			if Time.get_ticks_msec() >= deadline:
				exhausted_wall_clock = true
				break
			await get_tree().physics_frame
			waited += 1
		# The wait is over, however it ended: lift the inputs it was holding, and
		# sample the release edge now that it exists.
		var lifted_for_wait := await _release_wait_held(delivered)
		if lifted_for_wait and _sustained.is_empty():
			at_release = _eval_all(probes)
		if not satisfied and lifted_for_wait:
			# A release-triggered mechanic - a Button firing on release, a throw
			# on letting go - can only come true AFTER the wait lets its inputs
			# go, so a timeout gets one look at the release edge before it is
			# reported as a failure.
			await get_tree().physics_frame
			var post := _eval(until)
			if not post.has("error") and _truthy(post["value"]):
				settled = post["value"]
				satisfied = true
				satisfied_at_release = true
	else:
		for i in range(int(msg.get("advance_frames", 0))):
			await get_tree().physics_frame
	_freeze()

	var after := _eval_all(probes)
	var world_after := _world_snapshot()
	var world := _world_diff(world_before, world_after)
	var changes: Array = world["lines"]
	var probes_moved := JSON.stringify(after) != JSON.stringify(before)
	var reply := {
		"ok": true,
		"delivered": delivered,
		"frames_advanced": Engine.get_physics_frames() - start,
		"probes_before": before,
		"probes_after": after,
		# Three states, not two. `world_only` is the one that matters: the act DID
		# something, the probes chosen just could not see it. Reporting that as
		# "none" is what teaches an agent to call a working mechanic broken.
		"effect": (
			"observed" if probes_moved
			else ("world_only" if bool(world["moved"]) else "none")
		),
		"world_changed": changes,
		# A first-person game typically gates ALL movement and mining on having the
		# mouse captured, and releases it whenever it opens a menu. When that
		# happens every later input lands and does nothing, which reads exactly
		# like a broken game - a false "fail" is the worst answer a QA agent can
		# give - so the caller is told the mode rather than left to infer it.
		"mouse_mode": int(Input.mouse_mode),
	}
	# What is STILL down when this act ends. Without it the caller cannot tell a
	# sustained hold from a finished one, and a stuck input is invisible.
	if not _sustained.is_empty():
		reply["still_held"] = _sustained.keys()

	# Foreign input DURING an act is reported and survivable, unlike the frozen
	# case: the world was moving anyway, and a run costs up to $1 and 250 tool
	# calls - one stray keypress that changed nothing must not kill it. But the
	# caller has to be told, because it is the one explanation for a surprising
	# act that no probe value can ever show.
	if _foreign_in_act > 0:
		reply["foreign_input"] = {
			"count": _foreign_in_act,
			"what": _foreign_labels,
			"why": (
				"input this session did not send reached the game while this act ran - somebody "
				+ "touched the game under test. Anything unexpected in this act may be theirs "
				+ "rather than the game's; if it decided your finding, report `blocked` and say "
				+ "the game was touched instead of blaming the game."
			),
		}

	# A value that builds while an input is held and falls once it is let go is the
	# fingerprint of a hold-driven mechanic - and this act just let go of it. The
	# world is frozen BETWEEN acts, so the fall happens inside the act, after the
	# release edge. The model cannot infer "splitting this across acts is futile" from a number
	# going down, so name it.
	# Only a press-and-release inside THIS act counts. An explicit release:true is
	# the caller deliberately letting go, and telling them they let go too early
	# would be noise.
	var decayed: Array = []
	for key in at_release:
		if not before.has(key) or not after.has(key):
			continue
		var was_v: Variant = (before[key] as Dictionary).get("value")
		var peak_v: Variant = (at_release[key] as Dictionary).get("value")
		var now_v: Variant = (after[key] as Dictionary).get("value")
		if not _is_number(was_v) or not _is_number(peak_v) or not _is_number(now_v):
			continue
		if float(peak_v) > float(was_v) and float(now_v) < float(peak_v):
			decayed.append({
				"probe": key,
				"at_press": was_v,
				"at_release": peak_v,
				"after_release": now_v,
			})
	if not decayed.is_empty():
		reply["decayed_after_release"] = {
			"probes": decayed,
			"why": (
				"these rose while the input was held and fell back once it was released. That is "
				+ "what a hold-driven mechanic does when the hold ends, and every input is released "
				+ "when its act ends unless you pass sustain - so spending more acts on it can never "
				+ "finish it. Press the input once with \"sustain\": true, keep observing while it "
				+ "runs, then send the same input with \"release\": true when done."
			),
		}
	if until != "":
		reply["until"] = {
			"expression": until,
			"satisfied": satisfied,
			"frames_waited": waited,
			"before": baseline,
			"after": settled,
		}
		if satisfied_at_release:
			reply["until"]["satisfied_at_release"] = (
				"the expression became true only once the inputs were RELEASED at the end of the "
				+ "wait - this game reacts to the release edge (a Button fires on release, a throw "
				+ "happens on letting go). Next time make it two calls: the click in one act, the "
				+ "until wait in the next with no inputs, and it will resolve without burning the "
				+ "timeout."
			)
		# A timeout must say what call WOULD work, not just that this one did not.
		if not satisfied:
			var held_labels: Array = []
			for record in delivered:
				if bool(record.get("held_for_wait", false)) or bool(record.get("sustained", false)):
					held_labels.append(record.get("label"))
			if held_labels.is_empty():
				reply["until"]["suggestion"] = (
					"nothing was held while this waited (drags and motions end on their own). If "
					+ "the game needs an input held while the condition ripens - walking, holding "
					+ "to mine - send that input IN THIS SAME CALL: it will stay pressed for the "
					+ "whole wait automatically."
				)
			else:
				reply["until"]["suggestion"] = (
					"%s stayed held for the entire %d-frame wait and the expression still never "
					% [str(held_labels), waited]
					+ "became true (it ended at %s). Either these inputs do not drive what it "
					% JSON.stringify(_jsonable(settled))
					+ "watches - probe something this input must change to find out - or the goal "
					+ "needs longer: retry with timeout_frames %d." % maxi(int(until_spec.get("timeout_frames", 0)) * 2, 60)
				)
		if exhausted_wall_clock:
			reply["until"]["stopped"] = (
				"wall clock: only %d of the %d requested physics frames fit in %ds, because a "
				% [waited, int(until_spec.get("timeout_frames", 0)), UNTIL_WALL_CLOCK_BUDGET_MS / 1000]
				+ "frame of this game costs more than the wait assumed. Ask for fewer "
				+ "timeout_frames, or split the goal into steps."
			)
	return reply


# ------------------------------------------------------------------- drivers
#
# game_drive: the caller submits a GDScript function body and the harness runs
# it against a constrained api - input injection, read-only eval, frame waits -
# so a control loop an LLM can describe but not execute across ops runs at code
# speed instead. GDScript cannot hide the engine's globals from the body, so
# the sandbox is not scope: it is the same state digest probes answer to, taken
# as each api call begins and ends. The body's own code runs synchronously
# between awaits - the tree cannot advance under it - so digest drift between
# one api call's end and the next one's start is something the body did to the
# game directly, and physics frames passing there mean the body awaited the
# engine behind the api's back. Both poison the run exactly like a mutating
# probe. (A body determined enough to also rewrite the api's own bookkeeping
# could launder that; the drive source is recorded verbatim in the evidence
# bundle, so even that leaves its fingerprints where the reconciler reads.)
class DriveApi:
	var _h: Node
	var calls: Array = []
	var logs: Array = []
	var held: Dictionary = {}
	var fault := ""
	# run() has returned: a coroutine the body abandoned without `await` must do
	# nothing more when it resumes.
	var dead := false
	# Api calls entered but never finished. Non-zero once run() returns means the
	# body called an async api function without `await` - a zombie coroutine that
	# would otherwise keep injecting input into later ops.
	var unfinished := 0
	var start_physics: int
	var frame_budget: int
	var deadline_ms: int
	var last_digest: int
	var last_physics: int

	func _init(harness: Node, budget: int) -> void:
		_h = harness
		frame_budget = budget
		start_physics = Engine.get_physics_frames()
		last_physics = start_physics
		deadline_ms = Time.get_ticks_msec() + harness.UNTIL_WALL_CLOCK_BUDGET_MS
		last_digest = harness._state_digest()

	# Every api call passes through here first. The digest/frame comparison
	# against the previous call's exit is the sandbox described above.
	func _enter(name: String, summary: String) -> bool:
		if dead:
			return false
		calls.append({
			"call": name,
			"args": summary.left(160),
			"physics_frame": Engine.get_physics_frames() - _h._start_frame,
		})
		if fault != "":
			return false
		var physics_now := Engine.get_physics_frames()
		if physics_now != last_physics:
			fault = (
				"the drive body let the game run outside its api: %d physics frame(s) passed "
				% (physics_now - last_physics)
				+ "between api calls (a raw `await` on an engine signal?). The harness cannot "
				+ "attribute what happened during frames it did not run, so this session is "
				+ "tainted: start a new one and keep every wait inside api.until / "
				+ "api.wait_physics."
			)
			_h._tainted = fault
			return false
		if _h._state_digest() != last_digest:
			fault = (
				"the drive body CHANGED the game between api calls (declared state digest "
				+ "moved with no frame advanced). A drive may act on the game only through its "
				+ "api; setting a variable or calling a mutating method destroys the evidence "
				+ "like a mutating probe does. This session can no longer settle anything: "
				+ "start a new one."
			)
			_h._tainted = fault
			return false
		if physics_now - start_physics >= frame_budget:
			fault = "the drive's %d-physics-frame budget is exhausted" % frame_budget
			return false
		if Time.get_ticks_msec() >= deadline_ms:
			fault = "the drive ran out of wall clock (%ds)" % (_h.UNTIL_WALL_CLOCK_BUDGET_MS / 1000)
			return false
		unfinished += 1
		return true

	func _finish(outcome: Variant = null) -> void:
		if outcome != null:
			(calls.back() as Dictionary)["outcome"] = outcome
		unfinished -= 1
		last_digest = _h._state_digest()
		last_physics = Engine.get_physics_frames()

	func _press_now(entry: Dictionary) -> String:
		var kind := String(entry.get("type", "action"))
		if kind == "drag":
			return "use `await api.drag(from, to, frames)` for drags"
		if kind == "servo":
			return "use `await api.servo({...})` for servos"
		if kind == "key" and not String(entry.get("target", "")).is_empty():
			return (
				"a drive cannot press a key at a 'target': `await api.tap({\"type\": \"target\", "
				+ "\"target\": ...})` to click-focus the field first, then press keys with no target"
			)
		return _h._dispatch_edge(entry, true)

	# Press and keep down. Anything still held when the drive ends is released
	# and reported - a drive is one complete maneuver.
	func press(entry: Dictionary) -> bool:
		if not _enter("press", str(entry)):
			return false
		var problem := _press_now(entry)
		if problem == "" and String(entry.get("type", "action")) != "motion":
			held[_h._label(entry)] = entry.duplicate()
		if problem != "":
			fault = "press: " + problem
		_finish()
		return problem == ""

	func release(entry: Dictionary) -> bool:
		if not _enter("release", str(entry)):
			return false
		var label: String = _h._label(entry)
		var problem := ""
		if not held.has(label):
			problem = "release: %s is not held by this drive (held: %s)" % [label, str(held.keys())]
		else:
			problem = _h._dispatch_edge(entry, false)
			held.erase(label)
		if problem != "":
			fault = problem
		_finish()
		return problem == ""

	# A refused coroutine call must still yield one frame before returning:
	# these are exactly the calls loop-shaped bodies await, and a sync refusal
	# turns such a loop into a zero-await spin that freezes the game's main
	# thread. One frame per refused call keeps the tree serving
	# while the body runs itself out (or the drive watchdog abandons it).
	func _refuse_yielding() -> bool:
		await _h.get_tree().physics_frame
		return false

	# One press-hold-release, tick-aligned like an act's, so identical taps poll
	# identically.
	func tap(entry: Dictionary, hold_frames: int = 4) -> bool:
		if not _enter("tap", str(entry)):
			return await _refuse_yielding()
		await _h.get_tree().physics_frame
		if dead:
			return false
		var problem := _press_now(entry)
		if problem == "":
			var edgeless := String(entry.get("type", "action")) == "motion"
			for _i in range(maxi(hold_frames, _h.MIN_HOLD_FRAMES)):
				await _h.get_tree().physics_frame
				if dead:
					if not edgeless:
						_h._dispatch_edge(entry, false)
					return false
			if not edgeless:
				problem = _h._dispatch_edge(entry, false)
				await _h.get_tree().physics_frame
				if dead:
					return false
		if problem != "":
			fault = "tap: " + problem
		_finish()
		return problem == ""

	func drag(from: Variant, to: Variant, frames: int = 12) -> bool:
		if not _enter("drag", "%s -> %s over %d" % [str(from), str(to), frames]):
			return await _refuse_yielding()
		var entry := {"type": "drag", "from": _point(from), "to": _point(to), "frames": frames}
		var record: Dictionary = await _h._dispatch_drag(entry, _h._label(entry))
		if dead:
			return false
		var problem := String(record.get("dropped", ""))
		if problem != "":
			fault = "drag: " + problem
		_finish()
		return problem == ""

	func move_mouse(to: Variant) -> bool:
		if not _enter("move_mouse", str(to)):
			return false
		var problem := ""
		var point: Variant = _point(to)
		if point is Dictionary and (point as Dictionary).has("x") and (point as Dictionary).has("y"):
			_h._move_mouse(Vector2(float(point["x"]), float(point["y"])), Vector2.ZERO)
		elif point is String:
			var control: Control = _h._resolve_target(String(point))
			if control == null:
				problem = "move_mouse: no Control matched '%s'" % String(point)
			else:
				_h._move_mouse(control.get_global_rect().get_center(), Vector2.ZERO)
		else:
			problem = "move_mouse needs a Vector2, an {x, y} dictionary, or a Control name"
		if problem != "":
			fault = problem
		_finish()
		return problem == ""

	# The same closed loop game_act's servo entry runs; spec takes the same keys
	# (probe, target, increase, decrease, tolerance?, wrap?, max_physics_frames?).
	func servo(spec: Dictionary) -> bool:
		if not _enter("servo", str(spec)):
			return await _refuse_yielding()
		var entry := spec.duplicate()
		entry["type"] = "servo"
		var record: Dictionary = await _h._dispatch_servo(entry, _h._label(entry))
		if dead:
			return false
		var problem := String(record.get("dropped", ""))
		if problem != "":
			fault = "servo: " + problem
		_finish({
			"start": record.get("start"),
			"end": record.get("end"),
			"pulses": record.get("pulses"),
			"satisfied": record.get("satisfied", false),
		})
		return problem == ""

	# Read-only, same purity digest and 4KB cap as a probe - but the body gets
	# the real Variant back, so it can compute with it.
	func eval(expression: String) -> Variant:
		if not _enter("eval", expression):
			return null
		var result: Dictionary = _h._eval_raw(expression)
		if result.has("error"):
			fault = "eval: " + String(result["error"])
			_finish()
			return null
		_finish(_h._jsonable(result["value"]))
		return result["value"]

	# Wait until the expression is truthy, at most max_physics_frames. Returns
	# whether it was satisfied - a timeout is the body's to branch on.
	func until(expression: String, max_physics_frames: int) -> bool:
		if not _enter("until", expression):
			return await _refuse_yielding()
		var waited := 0
		var satisfied := false
		while true:
			var probed: Dictionary = _h._eval_raw(expression)
			if probed.has("error"):
				fault = "until: " + String(probed["error"])
				_finish({"satisfied": false, "frames_waited": waited})
				return false
			if _h._truthy(probed["value"]):
				satisfied = true
				break
			if waited >= max_physics_frames:
				break
			if Engine.get_physics_frames() - start_physics >= frame_budget:
				fault = (
					"the drive's %d-physics-frame budget ran out inside until(\"%s\")"
					% [frame_budget, expression]
				)
				break
			if Time.get_ticks_msec() >= deadline_ms:
				fault = "the drive ran out of wall clock inside until(\"%s\")" % expression
				break
			await _h.get_tree().physics_frame
			if dead:
				return false
			waited += 1
		_finish({"satisfied": satisfied, "frames_waited": waited})
		return satisfied

	func wait_physics(frames: int) -> bool:
		if not _enter("wait_physics", str(frames)):
			return await _refuse_yielding()
		for _i in range(maxi(frames, 0)):
			if Engine.get_physics_frames() - start_physics >= frame_budget:
				fault = "the drive's %d-physics-frame budget ran out inside wait_physics" % frame_budget
				break
			if Time.get_ticks_msec() >= deadline_ms:
				fault = "the drive ran out of wall clock inside wait_physics"
				break
			await _h.get_tree().physics_frame
			if dead:
				return false
		_finish()
		return fault == ""

	func log(message: Variant) -> void:
		if not _enter("log", ""):
			return
		logs.append(_h._capped(str(message)))
		_finish()

	static func _point(p: Variant) -> Variant:
		if p is Vector2:
			return {"x": (p as Vector2).x, "y": (p as Vector2).y}
		return p


# Wrap the body so its statements sit inside a callable the harness owns. The
# indent prefix must match the body's own style: GDScript refuses files mixing
# tabs and spaces, and bodies arrive written in either.
func _compile_drive(source: String) -> Variant:
	var uses_tabs := false
	for line in source.split("\n"):
		if line.begins_with("\t"):
			uses_tabs = true
			break
	var indent := "\t" if uses_tabs else "    "
	var body := ""
	for line in source.split("\n"):
		body += indent + line + "\n"
	var script := GDScript.new()
	script.source_code = "extends RefCounted\nfunc run(api):\n" + body
	if script.reload() != OK:
		return (
			"the drive source did not compile. Send only the statements of a function BODY "
			+ "(no `func` header), indent nested blocks consistently with tabs or spaces "
			+ "(never both), and remember this is GDScript, not Python: `var x = ...`, "
			+ "`str(...)`, no f-strings. The editor log has the parser's exact message."
		)
	return script


# Runs the compiled body to completion and reports through `done`, so _op_drive
# can watch it against a deadline instead of awaiting it unconditionally.
func _run_drive_body(runner: RefCounted, api: DriveApi, done: Dictionary) -> void:
	done["returned"] = await runner.run(api)
	# The closing segment check runs HERE, in the same synchronous block as the
	# body's return. Between this return and the watchdog's next poll the game
	# runs real frames, and a check delayed until then blames the body for them
	# (the game's own _physics_process writes in between). Skipped when a call was abandoned
	# without await: the zombie may already have pressed something, which would
	# read as body mutation here.
	if api.fault == "" and api.unfinished == 0 and api._enter("end", ""):
		api._finish()
	done["finished"] = true


func _op_drive(msg: Dictionary) -> Dictionary:
	_intent = String(msg.get("intent", ""))
	var source := String(msg.get("source", ""))
	if source.strip_edges().is_empty():
		return {"ok": false, "error": "game_drive needs `source`: the statements of a GDScript function body"}
	if source.length() > DRIVE_SOURCE_MAX_CHARS:
		return {
			"ok": false,
			"error": (
				"the drive source is %d chars; more than %d is not one maneuver - split it"
				% [source.length(), DRIVE_SOURCE_MAX_CHARS]
			),
		}
	var compiled: Variant = _compile_drive(source)
	if compiled is String:
		return {"ok": false, "error": compiled}
	var runner: RefCounted = (compiled as GDScript).new()
	var api := DriveApi.new(self, maxi(int(msg.get("max_physics_frames", 600)), 1))
	var start := Engine.get_physics_frames()
	_thaw()
	# The body is watched, not awaited: a GDScript coroutine cannot be killed
	# from outside, so a body that never returns (an unbounded loop over faulted
	# api calls - the shape a budget-exhausted drive degenerates into) would
	# otherwise hold _serving forever and wedge every later op. On the wall
	# clock the body is abandoned instead: its api goes dead, the op fails
	# loudly, and the session keeps serving.
	var done := {"finished": false, "returned": null}
	_run_drive_body(runner, api, done)
	var body_deadline := Time.get_ticks_msec() + UNTIL_WALL_CLOCK_BUDGET_MS
	var fault_grace := -1
	while not bool(done["finished"]) and Time.get_ticks_msec() < body_deadline:
		# Nothing legitimate runs after a fault: the body gets a short grace to
		# unwind on its own, then is abandoned, rather than waiting out the full
		# wall clock at one refused call per frame.
		if fault_grace == -1 and api.fault != "":
			fault_grace = Time.get_ticks_msec() + 3000
		if fault_grace != -1 and Time.get_ticks_msec() >= fault_grace:
			break
		await get_tree().process_frame
	var returned: Variant = done["returned"]
	if not bool(done["finished"]):
		var note := (
			"The body never returned and was abandoned mid-flight: its api is dead and "
			+ "anything it held was released, but its coroutine cannot be killed - avoid "
			+ "unbounded loops in drive bodies; give every loop an exit."
		)
		api.fault = note if api.fault == "" else api.fault + " | " + note
	# The closing segment check happened inside _run_drive_body, in the body's
	# own sync block; here only the missing-await diagnosis is left to name.
	if api.fault == "" and api.unfinished > 0:
		api.fault = (
			"%d api call(s) were started but never finished: the body called an async api "
			% api.unfinished
			+ "function without `await`. The calls that span time (tap, drag, servo, until, "
			+ "wait_physics) must be awaited: `await api.tap(...)`. The abandoned call may "
			+ "have left an input pressed, so this drive's results are unusable."
		)
	api.dead = true
	# A drive is one complete maneuver: the next op must find a clean input
	# state, so anything the body left pressed is lifted and reported.
	var released: Array = []
	for label in api.held:
		_dispatch_edge(api.held[label], false)
		released.append(label)
	if not released.is_empty():
		await get_tree().physics_frame
	_freeze()
	var reply := {
		"ok": api.fault == "",
		"calls": api.calls,
		"physics_frames": Engine.get_physics_frames() - start,
	}
	if not api.logs.is_empty():
		reply["log"] = api.logs
	if not released.is_empty():
		reply["released_at_end"] = released
	if api.fault != "":
		# The reject path carries only the error string, so the call log - the
		# debugging gold for a failed drive - travels inside it.
		reply["error"] = api.fault + " | calls so far: " + _capped(JSON.stringify(api.calls))
	else:
		reply["returned"] = _jsonable(returned)
	return reply
````

## File: addons/ziva_agent/ziva_agent.gdextension
````
[configuration]
entry_symbol = "libziva_agent_gdextension_init"
compatibility_minimum = "4.2"

[libraries]
linux.debug.x86_64 = "bin/linux_x86_64/libziva_agent.linux.release.x86_64.so"
linux.release.x86_64 = "bin/linux_x86_64/libziva_agent.linux.release.x86_64.so"
linux.debug.arm64 = "bin/linux_arm64/libziva_agent.linux.release.arm64.so"
linux.release.arm64 = "bin/linux_arm64/libziva_agent.linux.release.arm64.so"
windows.debug.x86_64 = "bin/windows_x86_64/libziva_agent.windows.release.x86_64.dll"
windows.release.x86_64 = "bin/windows_x86_64/libziva_agent.windows.release.x86_64.dll"
windows.debug.arm64 = "bin/windows_arm64/libziva_agent.windows.release.arm64.dll"
windows.release.arm64 = "bin/windows_arm64/libziva_agent.windows.release.arm64.dll"
macos.debug = "bin/macos/libziva_agent.macos.release.framework"
macos.release = "bin/macos/libziva_agent.macos.release.framework"
````

## File: addons/ziva_agent/ziva_agent.gdextension.uid
````
uid://b5sj4yjmsno0i
````

## File: auto_occluder.gd
````
extends StaticBody2D
# Tạo LightOccluder2D cho mọi CollisionShape2D hình chữ nhật của node này.
# inset: co occluder vào trong để mép vật vẫn được đèn chiếu sáng.

@export var inset: float = 3.0

func _ready() -> void:
	for child in get_children():
		if child is CollisionShape2D and child.shape is RectangleShape2D:
			var half: Vector2 = child.shape.size / 2.0 - Vector2(inset, inset)
			half = half.max(Vector2(1.0, 1.0))
			var polygon := OccluderPolygon2D.new()
			polygon.polygon = PackedVector2Array([
				Vector2(-half.x, -half.y), Vector2(half.x, -half.y),
				Vector2(half.x, half.y), Vector2(-half.x, half.y)])
			var occluder := LightOccluder2D.new()
			occluder.occluder = polygon
			occluder.position = child.position
			add_child(occluder)
````

## File: auto_occluder.gd.uid
````
uid://buvqhvot56b54
````

## File: autoload/GameState.gd
````
extends Node

signal player_list_changed

var players: Dictionary = {}  # peer_id -> {name, role}

func add_player(peer_id: int, player_name: String, role: String) -> void:
	players[peer_id] = {"name": player_name, "role": role}
	player_list_changed.emit()

func remove_player(peer_id: int) -> void:
	players.erase(peer_id)
	player_list_changed.emit()
````

## File: autoload/GameState.gd.uid
````
uid://cd3ktkcsptjwt
````

## File: autoload/Net.gd
````
extends Node

const PORT := 7777
const MAX_PLAYERS := 4

func host() -> Error:
	var peer := ENetMultiplayerPeer.new()
	var err := peer.create_server(PORT, MAX_PLAYERS)
	if err == OK:
		multiplayer.multiplayer_peer = peer
	return err

func join(address: String) -> Error:
	var peer := ENetMultiplayerPeer.new()
	var err := peer.create_client(address, PORT)
	if err == OK:
		multiplayer.multiplayer_peer = peer
	return err

func leave() -> void:
	multiplayer.multiplayer_peer = null
````

## File: autoload/Net.gd.uid
````
uid://cufdcdhc8qvjo
````

## File: debug_hud.gd
````
extends CanvasLayer

@export var threat_system_path: NodePath
@export var toggle_key: Key = KEY_F3

@export var stalker_path: NodePath
var _stalker: Node
var _stalker_retry_timer: float = 0.0

@onready var threat_label: Label = $PanelContainer/VBoxContainer/ThreatLabel
@onready var threat_bar: ProgressBar = $PanelContainer/VBoxContainer/ThreatBar
@onready var intensity_label: Label = $PanelContainer/VBoxContainer/IntensityLabel
@onready var intensity_bar: ProgressBar = $PanelContainer/VBoxContainer/IntensityBar
@onready var stalker_state_label: Label = $PanelContainer/VBoxContainer/StalkerStateLabel

var _threat_system: ThreatSystem


func _ready() -> void:
	threat_bar.min_value = 0.0
	threat_bar.max_value = 100.0
	intensity_bar.min_value = 0.0
	intensity_bar.max_value = 100.0
	set_stalker_state("NONE")
	_connect_threat_system()

func _process(delta: float) -> void:
	if _stalker == null or not is_instance_valid(_stalker):
		_stalker_retry_timer -= delta
		if _stalker_retry_timer <= 0.0:
			_stalker_retry_timer = 0.25
			_connect_stalker()
			
func _connect_stalker() -> void:
	var target: Node = null
	if not stalker_path.is_empty():
		target = get_node_or_null(stalker_path)
	else:
		for node in get_tree().get_nodes_in_group("monsters"):
			if node.has_signal("state_changed") and node.has_method("get_state_name"):
				target = node
				break

	if target == null:
		set_stalker_state("NONE")
		return

	_stalker = target
	if not _stalker.state_changed.is_connected(set_stalker_state):
		_stalker.state_changed.connect(set_stalker_state)
	set_stalker_state(str(_stalker.call("get_state_name")))

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == toggle_key:
			visible = not visible


func bind_threat_system(ts: ThreatSystem) -> void:
	if _threat_system == ts:
		return
	if _threat_system != null:
		if _threat_system.threat_changed.is_connected(_on_threat_changed):
			_threat_system.threat_changed.disconnect(_on_threat_changed)
		if _threat_system.intensity_changed.is_connected(_on_intensity_changed):
			_threat_system.intensity_changed.disconnect(_on_intensity_changed)

	_threat_system = ts
	if _threat_system != null:
		_threat_system.threat_changed.connect(_on_threat_changed)
		_threat_system.intensity_changed.connect(_on_intensity_changed)
		_on_threat_changed(_threat_system.threat, ThreatSystem.MAX_THREAT)
		_on_intensity_changed(_threat_system.intensity, ThreatSystem.MAX_THREAT)


func set_stalker_state(state_name: String) -> void:
	stalker_state_label.text = "Stalker: %s" % state_name


func _connect_threat_system() -> void:
	if not threat_system_path.is_empty():
		var ts := get_node_or_null(threat_system_path) as ThreatSystem
		if ts != null:
			bind_threat_system(ts)
			return

	# Tự tìm ThreatSystem đầu tiên trong group "players" nếu chưa gán NodePath
	for node in get_tree().get_nodes_in_group("players"):
		var ts := node.get_node_or_null("ThreatSystem") as ThreatSystem
		if ts != null:
			bind_threat_system(ts)
			return


func _on_threat_changed(value: float, max_value: float) -> void:
	threat_bar.max_value = max_value
	threat_bar.value = value
	threat_label.text = "Threat: %.1f / %.0f" % [value, max_value]


func _on_intensity_changed(value: float, max_value: float) -> void:
	intensity_bar.max_value = max_value
	intensity_bar.value = value
	intensity_label.text = "Intensity: %.1f / %.0f" % [value, max_value]
````

## File: debug_hud.gd.uid
````
uid://3m13c3ld35ba
````

## File: flashlight.gd.uid
````
uid://bnvgpxe0yos56
````

## File: icon.svg
````xml
<svg xmlns="http://www.w3.org/2000/svg" width="128" height="128"><rect width="124" height="124" x="2" y="2" fill="#363d52" stroke="#212532" stroke-width="4" rx="14"/><g fill="#fff" transform="translate(12.322 12.322)scale(.101)"><path d="M105 673v33q407 354 814 0v-33z"/><path fill="#478cbf" d="m105 673 152 14q12 1 15 14l4 67 132 10 8-61q2-11 15-15h162q13 4 15 15l8 61 132-10 4-67q3-13 15-14l152-14V427q30-39 56-81-35-59-83-108-43 20-82 47-40-37-88-64 7-51 8-102-59-28-123-42-26 43-46 89-49-7-98 0-20-46-46-89-64 14-123 42 1 51 8 102-48 27-88 64-39-27-82-47-48 49-83 108 26 42 56 81zm0 33v39c0 276 813 276 814 0v-39l-134 12-5 69q-2 10-14 13l-162 11q-12 0-16-11l-10-65H446l-10 65q-4 11-16 11l-162-11q-12-3-14-13l-5-69z"/><path d="M483 600c0 34 58 34 58 0v-86c0-34-58-34-58 0z"/><circle cx="725" cy="526" r="90"/><circle cx="299" cy="526" r="90"/></g><g fill="#414042" transform="translate(12.322 12.322)scale(.101)"><circle cx="307" cy="532" r="60"/><circle cx="717" cy="532" r="60"/></g></svg>
````

## File: icon.svg.import
````
[remap]

importer="texture"
type="CompressedTexture2D"
uid="uid://c0p3beicl70yg"
path="res://.godot/imported/icon.svg-218a8f2b3041327d8a5756f3a245f83b.ctex"
metadata={
"vram_texture": false
}

[deps]

source_file="res://icon.svg"
dest_files=["res://.godot/imported/icon.svg-218a8f2b3041327d8a5756f3a245f83b.ctex"]

[params]

compress/mode=0
compress/high_quality=false
compress/lossy_quality=0.7
compress/uastc_level=0
compress/rdo_quality_loss=0.0
compress/hdr_compression=1
compress/normal_map=0
compress/channel_pack=0
mipmaps/generate=false
mipmaps/limit=-1
roughness/mode=0
roughness/src_normal=""
process/channel_remap/red=0
process/channel_remap/green=1
process/channel_remap/blue=2
process/channel_remap/alpha=3
process/fix_alpha_border=true
process/premult_alpha=false
process/normal_map_invert_y=false
process/hdr_as_srgb=false
process/hdr_clamp_exposure=false
process/size_limit=0
detect_3d/compress_to=1
svg/scale=1.0
editor/scale_with_editor_scale=false
editor/convert_colors_with_editor_theme=false
````

## File: levels/factory/test_level.tscn3465130115.tmp
````
[gd_scene format=3 uid="uid://b3n18hq1gxyay"]

[ext_resource type="PackedScene" uid="uid://wmgt0mrl13cl" path="res://player/player.tscn" id="1_oismg"]
[ext_resource type="Script" uid="uid://buvqhvot56b54" path="res://auto_occluder.gd" id="2_0btsk"]
[ext_resource type="PackedScene" uid="uid://djgmjfk10auwf" path="res://monsters/test_monster.tscn" id="2_dspah"]
[ext_resource type="PackedScene" uid="uid://bo1yp7q5eunak" path="res://ui/debug_hud.tscn" id="4_0btsk"]
[ext_resource type="PackedScene" uid="uid://bmloutsgwvhem" path="res://monsters/stalker.tscn" id="5_3gsvw"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_8vrlf"]
size = Vector2(1280, 32)

[sub_resource type="RectangleShape2D" id="RectangleShape2D_oismg"]
size = Vector2(96, 16)

[sub_resource type="RectangleShape2D" id="RectangleShape2D_0btsk"]
size = Vector2(120, 25)

[sub_resource type="RectangleShape2D" id="RectangleShape2D_3gsvw"]
size = Vector2(120, 25)

[node name="Level" type="Node2D" unique_id=138857823]

[node name="Player" parent="." unique_id=65805963 instance=ExtResource("1_oismg")]
position = Vector2(100, 250)

[node name="Floor" type="StaticBody2D" parent="." unique_id=1013315882]
position = Vector2(320, 316)
collision_layer = 33
collision_mask = 0
script = ExtResource("2_0btsk")

[node name="CollisionShape2D" type="CollisionShape2D" parent="Floor" unique_id=521294899]
shape = SubResource("RectangleShape2D_8vrlf")

[node name="ColorRect" type="ColorRect" parent="Floor" unique_id=46743924]
offset_left = -640.0
offset_top = -16.0
offset_right = 640.0
offset_bottom = 16.0
color = Color(0.788015, 0.31983626, 0.75488293, 1)

[node name="PlatformA" type="StaticBody2D" parent="." unique_id=355361057]
position = Vector2(203, 275)
collision_mask = 0
script = ExtResource("2_0btsk")

[node name="CollisionShape2D" type="CollisionShape2D" parent="PlatformA" unique_id=333987241]
shape = SubResource("RectangleShape2D_oismg")

[node name="ColorRect" type="ColorRect" parent="PlatformA" unique_id=665070418]
offset_left = -48.0
offset_top = -7.0
offset_right = 48.0
offset_bottom = 9.0
color = Color(0.38219717, 0.60730124, 0.32466212, 1)
metadata/_edit_use_anchors_ = true

[node name="WallA" type="StaticBody2D" parent="PlatformA" unique_id=645646021]
position = Vector2(-510, -35)
rotation = 1.5707964
collision_mask = 0
script = ExtResource("2_0btsk")

[node name="CollisionShape2D" type="CollisionShape2D" parent="PlatformA/WallA" unique_id=1459537076]
shape = SubResource("RectangleShape2D_0btsk")

[node name="ColorRect" type="ColorRect" parent="PlatformA/WallA" unique_id=24446821]
anchors_preset = 8
anchor_left = 0.5
anchor_top = 0.5
anchor_right = 0.5
anchor_bottom = 0.5
offset_left = -58.58
offset_top = -12.064209
offset_right = 59.03157
offset_bottom = 11.61261
grow_horizontal = 2
grow_vertical = 2
color = Color(0.38219717, 0.60730124, 0.32466212, 1)
metadata/_edit_use_anchors_ = true

[node name="WallB" type="StaticBody2D" parent="PlatformA" unique_id=2079758691]
position = Vector2(718, -34)
rotation = 1.5707964
collision_mask = 0
script = ExtResource("2_0btsk")

[node name="CollisionShape2D" type="CollisionShape2D" parent="PlatformA/WallB" unique_id=436748334]
shape = SubResource("RectangleShape2D_3gsvw")

[node name="ColorRect" type="ColorRect" parent="PlatformA/WallB" unique_id=1365592893]
anchors_preset = 8
anchor_left = 0.5
anchor_top = 0.5
anchor_right = 0.5
anchor_bottom = 0.5
offset_left = -59.0
offset_top = -13.0
offset_right = 58.611572
offset_bottom = 10.676819
grow_horizontal = 2
grow_vertical = 2
color = Color(0.38219717, 0.60730124, 0.32466212, 1)
metadata/_edit_use_anchors_ = true

[node name="CanvasModulate" type="CanvasModulate" parent="." unique_id=2005463738]
color = Color(0.019607844, 0.019607844, 0.03137255, 1)

[node name="TestMonster" parent="." unique_id=843288793 instance=ExtResource("2_dspah")]
position = Vector2(175, 253)

[node name="TestMonster2" parent="." unique_id=969970693 instance=ExtResource("2_dspah")]
position = Vector2(946, 286)

[node name="Debug Overlay" parent="." unique_id=1652832491 instance=ExtResource("4_0btsk")]

[node name="Stalker" parent="." unique_id=739252174 instance=ExtResource("5_3gsvw")]
position = Vector2(328, 226)
base_color = null
lit_color = null
dazzled_color = null
gravity = null
lurk_speed = null
stalk_speed = null
attack_speed = null
attack_duration = null
retreat_speed = null
retreat_duration = null
edge_offset_x = null
allow_debug_hotkeys = null
````

## File: monsters/light_reaction.gd
````
class_name LightReaction
extends Node
## Gắn làm node con của quái (tên "LightReaction").
## Quái chỉ bị chói khi bị chiếu LIÊN TỤC đủ lâu. Quét đèn lướt qua chỉ làm đỏ nhẹ rồi nhạt đi.

signal exposure_changed(ratio: float)  # 0..1, dùng để tint đỏ dần
signal dazzled                         # đủ ngưỡng -> quái bỏ chạy / choáng
signal recovered                       # hết choáng

## Số giây phải chiếu liên tục để quái bị chói. Quét lướt qua (~0.2-0.3s) sẽ không đủ.
@export var dazzle_time: float = 1
## Số giây để mức tiếp xúc tụt từ đầy về 0 khi đèn rời đi.
@export var decay_time: float = 0.4
## Thời gian quái bị chói / bỏ chạy.
@export var dazzle_duration: float = 2.0
## Miễn nhiễm sau khi hồi, để người chơi không khóa quái bằng đèn mãi mãi.
@export var immune_after: float = 3.0
## Đặt false khi quái đang lao tới / chạy nước rút -> bỏ qua đèn (chiếu theo cũng không ăn thua).
@export var enabled: bool = true

enum State { NORMAL, DAZZLED, IMMUNE }

var exposure: float = 0.0
var state: State = State.NORMAL

var _lit: bool = false
var _timer: float = 0.0


# Flashlight gọi hàm này (qua set_lit của quái) khi quái vào / ra khỏi chùm sáng.
func set_lit(lit: bool) -> void:
	_lit = lit


func _physics_process(delta: float) -> void:
	match state:
		State.NORMAL:
			var target := 1.0 if (_lit and enabled) else 0.0
			var rate := (1.0 / dazzle_time) if target > exposure else (1.0 / decay_time)
			var prev := exposure
			exposure = move_toward(exposure, target, rate * delta)
			if exposure != prev:
				exposure_changed.emit(exposure)
			if exposure >= 1.0:
				state = State.DAZZLED
				_timer = dazzle_duration
				dazzled.emit()
		State.DAZZLED:
			_timer -= delta
			if _timer <= 0.0:
				state = State.IMMUNE
				_timer = immune_after
				exposure = 0.0
				exposure_changed.emit(0.0)
				recovered.emit()
		State.IMMUNE:
			_timer -= delta
			if _timer <= 0.0:
				state = State.NORMAL
````

## File: monsters/light_reaction.gd.uid
````
uid://bixs38nuvfboy
````

## File: monsters/stalker_v0.gd
````
class_name StalkerV0
extends CharacterBody2D

enum State {
	LURK,
	STALK,
	ATTACK,
	DAZZLED,
	RETREAT,
}

signal state_changed(state_name: String)

@export_group("Màu test trực quan")
@export var base_color: Color = Color(0.0, 1.0, 1.0)
@export var lit_color: Color = Color(1.0, 0.0, 0.0)
@export var dazzled_color: Color = Color(1.0, 0.65, 0.0)

@export_group("Di chuyển & Mép sàn")
@export var gravity: float = 980.0
@export var lurk_speed: float = 45.0
@export var stalk_speed: float = 80.0
@export var attack_speed: float = 210.0
@export var attack_duration: float = 0.75
@export var retreat_speed: float = 135.0
@export var retreat_duration: float = 1.4
@export var edge_offset_x: float = 16.0
@export var allow_debug_hotkeys: bool = true

@onready var sprite: Sprite2D = $Sprite2D
@onready var light_reaction: LightReaction = $LightReaction
@onready var edge_check: RayCast2D = get_node_or_null("EdgeCheck")

var state: State = State.LURK
var facing: int = -1  # -1 trái, 1 phải

var _player: Node2D
var _retreat_timer: float = 0.0
var _attack_timer: float = 0.0


func _ready() -> void:
	add_to_group("monsters")
	_player = _find_player()
	_apply_facing(facing)

	if sprite != null:
		sprite.modulate = base_color

	if light_reaction != null:
		light_reaction.exposure_changed.connect(_on_exposure_changed)
		light_reaction.dazzled.connect(_on_dazzled)
		light_reaction.recovered.connect(_on_recovered)

	state_changed.emit.call_deferred(get_state_name())


func _unhandled_input(event: InputEvent) -> void:
	if not allow_debug_hotkeys:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_1:
				change_state(State.LURK)
			KEY_2:
				change_state(State.STALK)
			KEY_3:
				change_state(State.ATTACK)
			KEY_4:
				change_state(State.DAZZLED)
			KEY_5:
				change_state(State.RETREAT)


func _physics_process(delta: float) -> void:
	if _player == null or not is_instance_valid(_player):
		_player = _find_player()

	if not is_on_floor():
		velocity.y += gravity * delta
	elif velocity.y > 0.0:
		velocity.y = 0.0

	match state:
		State.LURK:
			_process_lurk()
		State.STALK:
			_process_stalk()
		State.ATTACK:
			_process_attack(delta)
		State.DAZZLED:
			velocity.x = move_toward(velocity.x, 0.0, 600.0 * delta)
		State.RETREAT:
			_process_retreat(delta)

	move_and_slide()


# Được Flashlight gọi qua monster.set_lit(lit)
func set_lit(lit: bool) -> void:
	if light_reaction != null:
		light_reaction.set_lit(lit)


func change_state(next_state: State) -> void:
	if state == next_state:
		return
	state = next_state

	if light_reaction != null:
		light_reaction.enabled = (state != State.ATTACK)

	if state == State.ATTACK:
		_attack_timer = attack_duration
		_face_player()
	elif state == State.RETREAT:
		_retreat_timer = retreat_duration
		_face_away_from_player()
	elif state in [State.LURK, State.STALK]:
		_face_player()

	if sprite != null:
		if state == State.DAZZLED:
			sprite.modulate = dazzled_color
			print("DAZZLED color set: ", sprite.modulate)
		else:
			var exp_val: float = light_reaction.exposure if light_reaction != null else 0.0
			sprite.modulate = base_color.lerp(lit_color, clampf(exp_val, 0.0, 1.0))

	state_changed.emit(get_state_name())


func _on_dazzled() -> void:
	change_state(State.DAZZLED)


func get_state_name() -> String:
	match state:
		State.LURK:
			return "LURK"
		State.STALK:
			return "STALK"
		State.ATTACK:
			return "ATTACK"
		State.DAZZLED:
			return "DAZZLED"
		State.RETREAT:
			return "RETREAT"
		_:
			return "UNKNOWN"


func _process_lurk() -> void:
	_face_player()
	if not _can_step_forward():
		velocity.x = 0.0
		return
	velocity.x = facing * lurk_speed


func _process_stalk() -> void:
	_face_player()
	if not _can_step_forward():
		velocity.x = 0.0
		return
	velocity.x = facing * stalk_speed


func _process_attack(delta: float) -> void:
	_attack_timer -= delta
	if not _can_step_forward() or _attack_timer <= 0.0:
		velocity.x = 0.0
		change_state(State.RETREAT)
		return
	velocity.x = facing * attack_speed


func _process_retreat(delta: float) -> void:
	_retreat_timer -= delta
	if _can_step_forward():
		velocity.x = facing * retreat_speed
	else:
		velocity.x = 0.0

	if _retreat_timer <= 0.0:
		change_state(State.LURK)


func _can_step_forward() -> bool:
	if not is_on_floor():
		return false
	if edge_check == null:
		return true
	return edge_check.is_colliding()


func _face_player() -> void:
	if _player == null:
		return
	var dx: float = _player.global_position.x - global_position.x
	if absf(dx) > 4.0:
		_apply_facing(1 if dx > 0.0 else -1)


func _face_away_from_player() -> void:
	if _player == null:
		_apply_facing(-facing)
		return
	var dx: float = _player.global_position.x - global_position.x
	if absf(dx) > 4.0:
		_apply_facing(-1 if dx > 0.0 else 1)
	else:
		_apply_facing(-facing)


func _apply_facing(dir: int) -> void:
	facing = 1 if dir >= 0 else -1
	if sprite != null:
		sprite.flip_h = (facing < 0)
	if edge_check != null:
		edge_check.position.x = absf(edge_offset_x) * facing


func _on_exposure_changed(ratio: float) -> void:
	if state == State.DAZZLED or sprite == null:
		return
	sprite.modulate = base_color.lerp(lit_color, clampf(ratio, 0.0, 1.0))


func _on_recovered() -> void:
	if sprite != null:
		sprite.modulate = base_color
	change_state(State.RETREAT)


func _find_player() -> Node2D:
	var nodes: Array[Node] = get_tree().get_nodes_in_group("players")
	for node in nodes:
		if node is Node2D and is_instance_valid(node):
			return node as Node2D
	return null
````

## File: monsters/stalker_v0.gd.uid
````
uid://cwuwugc1gpcnp
````

## File: monsters/stalker.tscn
````
[gd_scene format=3 uid="uid://bmloutsgwvhem"]

[ext_resource type="Script" uid="uid://bixs38nuvfboy" path="res://monsters/light_reaction.gd" id="1_8kge8"]
[ext_resource type="Script" uid="uid://cwuwugc1gpcnp" path="res://monsters/stalker_v0.gd" id="1_cnc3n"]

[sub_resource type="PlaceholderTexture2D" id="PlaceholderTexture2D_1vivr"]
size = Vector2(30, 30)

[sub_resource type="CapsuleShape2D" id="CapsuleShape2D_1vivr"]
radius = 16.0
height = 32.0

[node name="Stalker" type="CharacterBody2D" unique_id=739252174]
collision_layer = 4
script = ExtResource("1_cnc3n")

[node name="Sprite2D" type="Sprite2D" parent="." unique_id=849084645]
texture = SubResource("PlaceholderTexture2D_1vivr")

[node name="CollisionShape2D" type="CollisionShape2D" parent="." unique_id=965678025]
shape = SubResource("CapsuleShape2D_1vivr")

[node name="LightTarget" type="Marker2D" parent="." unique_id=977592966]

[node name="EdgeCheck" type="RayCast2D" parent="." unique_id=1927600979]
position = Vector2(12, 0)
target_position = Vector2(0, 24)
collision_mask = 5

[node name="LightReaction" type="Node" parent="." unique_id=460887896]
script = ExtResource("1_8kge8")
````

## File: monsters/test_monster.tscn
````
[gd_scene format=3 uid="uid://djgmjfk10auwf"]

[ext_resource type="Script" uid="uid://c4qufcd4kvb2k" path="res://test_monster.gd" id="1_htkhs"]
[ext_resource type="Script" uid="uid://bixs38nuvfboy" path="res://monsters/light_reaction.gd" id="2_cxurq"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_1vivr"]
size = Vector2(24, 24)

[sub_resource type="Gradient" id="Gradient_6lc6j"]
offsets = PackedFloat32Array(0, 0.12259615)
colors = PackedColorArray(1, 1, 1, 1, 1, 1, 1, 1)

[sub_resource type="GradientTexture2D" id="GradientTexture2D_1vivr"]
gradient = SubResource("Gradient_6lc6j")
width = 24
height = 24
fill_to = Vector2(0, 0.019097222)

[node name="TestMonster" type="StaticBody2D" unique_id=843288793]
collision_layer = 5
collision_mask = 5
script = ExtResource("1_htkhs")

[node name="CollisionShape2D" type="CollisionShape2D" parent="." unique_id=1867148294]
shape = SubResource("RectangleShape2D_1vivr")

[node name="Sprite2D" type="Sprite2D" parent="." unique_id=839644075]
texture = SubResource("GradientTexture2D_1vivr")

[node name="LightReaction" type="Node" parent="." unique_id=472425451]
script = ExtResource("2_cxurq")
````

## File: monsters/threat_config.gd
````
class_name ThreatConfig
extends Resource

@export_group("Tăng threat (điểm / giây)")
@export var dark_gain: float = 8.0
@export var light_off_gain: float = 10.0
@export var low_battery_gain: float = 5.0
@export var idle_gain: float = 4.0
@export var monster_near_gain: float = 18.0
@export var monster_detect_radius: float = 260.0
@export var idle_speed_threshold: float = 8.0

@export_group("Giảm threat (điểm / giây)")
@export var lit_area_decay: float = 14.0
@export var near_ally_decay: float = 6.0
@export var ally_radius: float = 180.0
@export var passive_decay: float = 3.0

@export_group("Đột biến (cộng thẳng)")
@export var damage_spike: float = 25.0
@export var graze_spike: float = 15.0

@export_group("Intensity (làm mượt)")
@export var intensity_rise_speed: float = 1.2
@export var intensity_fall_speed: float = 0.6
````

## File: monsters/threat_config.gd.uid
````
uid://cdoc2vftgxh6t
````

## File: player/ambient_light.gd
````
extends PointLight2D
# Ánh sáng môi trường hình elip quanh người chơi, luôn bật.

@export var radius_x: float = 180.0
@export var radius_y: float = 130.0


func _ready() -> void:
	var gradient := Gradient.new()
	gradient.offsets = PackedFloat32Array([0.0, 1.0])
	gradient.colors = PackedColorArray([Color.WHITE, Color.BLACK])

	var tex := GradientTexture2D.new()
	tex.gradient = gradient
	tex.fill = GradientTexture2D.FILL_RADIAL
	tex.fill_from = Vector2(0.5, 0.5)
	tex.fill_to = Vector2(1.0, 0.5)
	tex.width = int(radius_x * 2.0)
	tex.height = int(radius_y * 2.0)
	texture = tex
````

## File: player/ambient_light.gd.uid
````
uid://b1io6bjiygokk
````

## File: player/flashlight.tscn
````
[gd_scene format=3 uid="uid://durxrld4g2tqi"]

[node name="Flashlight" type="Node2D" unique_id=522694762]

[node name="Light" type="PointLight2D" parent="." unique_id=848524556]
texture_filter = 2
enabled = false
color = Color(1, 0.9490196, 0.8392157, 1)
energy = 1.2
shadow_enabled = true
````

## File: player/player.gd
````
class_name Player
extends CharacterBody2D

@export var move_speed: float = 110.0
@export var acceleration: float = 900.0
@export var friction: float = 1100.0
@export var jump_velocity: float = -300.0

var facing: int = 1  # 1 = phải, -1 = trái

var _gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var visuals: Node2D = $Visuals
@onready var camera: Camera2D = $Camera2D


func _ready() -> void:
	# Chỉ camera của người điều khiển nhân vật này mới hoạt động
	camera.enabled = is_multiplayer_authority()


func _physics_process(delta: float) -> void:
	# Máy khác chỉ nhận vị trí qua đồng bộ, không tự chạy logic
	if not is_multiplayer_authority():
		return

	_apply_gravity(delta)
	_handle_jump()
	_handle_horizontal_move(delta)
	move_and_slide()


func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += _gravity * delta


func _handle_jump() -> void:
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity


func _handle_horizontal_move(delta: float) -> void:
	var dir: float = Input.get_axis("move_left", "move_right")
	if dir != 0.0:
		velocity.x = move_toward(velocity.x, dir * move_speed, acceleration * delta)
		facing = 1 if dir > 0.0 else -1
		visuals.scale.x = facing
	else:
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)
````

## File: player/player.gd.uid
````
uid://dn2rweh0klpmx
````

## File: player/threat_system.gd
````
class_name ThreatSystem
extends Node

signal threat_changed(value: float, max_value: float)
signal intensity_changed(value: float, max_value: float)

const MAX_THREAT: float = 100.0

@export var config: ThreatConfig
@export var flashlight_path: NodePath = NodePath("../Flashlight")
@export var los_mask: int = 32  # layer 6 Light Block

var threat: float = 0.0
var intensity: float = 0.0

var _player: Node
var _flashlight: Node


func _ready() -> void:
	if config == null:
		config = ThreatConfig.new()
	_player = get_parent() as Node
	if _player != null and not _player.is_in_group("players"):
		_player.add_to_group("players")
	if not flashlight_path.is_empty():
		_flashlight = get_node_or_null(flashlight_path)
	elif _player != null:
		_flashlight = _player.get_node_or_null("Flashlight")

	threat_changed.emit(threat, MAX_THREAT)
	intensity_changed.emit(intensity, MAX_THREAT)


func _physics_process(delta: float) -> void:
	if _player == null:
		return

	var delta_threat := _calc_threat_rate() * delta
	var next_threat := clampf(threat + delta_threat, 0.0, MAX_THREAT)
	if not is_equal_approx(next_threat, threat):
		threat = next_threat
		threat_changed.emit(threat, MAX_THREAT)

	var target_intensity := _get_team_max_threat()
	var smooth_speed := config.intensity_rise_speed if target_intensity > intensity else config.intensity_fall_speed
	var next_intensity := move_toward(intensity, target_intensity, smooth_speed * MAX_THREAT * delta * 0.1)
	if not is_equal_approx(next_intensity, intensity):
		intensity = next_intensity
		intensity_changed.emit(intensity, MAX_THREAT)


func add_spike(amount: float) -> void:
	threat = clampf(threat + amount, 0.0, MAX_THREAT)
	threat_changed.emit(threat, MAX_THREAT)


func _calc_threat_rate() -> float:
	var rate := -config.passive_decay

	var light_on := false
	var low_battery := false
	if _flashlight != null:
		if "is_on" in _flashlight:
			light_on = bool(_flashlight.is_on)
		if "battery" in _flashlight and "max_battery" in _flashlight and float(_flashlight.max_battery) > 0.0:
			low_battery = (float(_flashlight.battery) / float(_flashlight.max_battery)) <= 0.2

	if light_on:
		rate -= config.lit_area_decay
	else:
		rate += config.light_off_gain
		rate += config.dark_gain

	if low_battery:
		rate += config.low_battery_gain

	if _is_player_idle():
		rate += config.idle_gain

	if _has_visible_monster_nearby():
		rate += config.monster_near_gain

	if _has_ally_nearby():
		rate -= config.near_ally_decay

	return rate


func _is_player_idle() -> bool:
	if _player is CharacterBody2D:
		return (_player as CharacterBody2D).velocity.length() <= config.idle_speed_threshold
	return false


func _has_visible_monster_nearby() -> bool:
	if _player == null:
		return false
	var world: World2D = _player.get_world_2d()
	if world == null:
		return false
	var space: PhysicsDirectSpaceState2D = world.direct_space_state
	for node in get_tree().get_nodes_in_group("monsters"):
		var m := node as Node2D
		if m == null or not is_instance_valid(m):
			continue
		var dist: float = _player.global_position.distance_to(m.global_position)
		if dist > config.monster_detect_radius:
			continue
		var query := PhysicsRayQueryParameters2D.create(m.global_position, _player.global_position, los_mask)
		var hit: Dictionary = space.intersect_ray(query)
		if hit.is_empty():
			return true
	return false


func _has_ally_nearby() -> bool:
	for node in get_tree().get_nodes_in_group("players"):
		var ally := node as Node2D
		if ally == null or ally == _player or not is_instance_valid(ally):
			continue
		if _player.global_position.distance_to(ally.global_position) <= config.ally_radius:
			return true
	return false


func _get_team_max_threat() -> float:
	var max_val := threat
	for node in get_tree().get_nodes_in_group("players"):
		var p := node as Node2D
		if p == null or not is_instance_valid(p):
			continue
		var ts := p.get_node_or_null("ThreatSystem") as ThreatSystem
		if ts != null:
			max_val = maxf(max_val, ts.threat)
	return max_val
````

## File: player/threat_system.gd.uid
````
uid://df2t5uxp3ge0y
````

## File: project.godot
````
; Engine configuration file.
; It's best edited using the editor UI and not directly,
; since the parameters that go here are not all obvious.
;
; Format:
;   [section] ; section goes between []
;   param=value ; assign values to parameters

config_version=5

[application]

config/name="The Sight"
run/main_scene="uid://b3n18hq1gxyay"
config/features=PackedStringArray("4.7", "GL Compatibility")
config/icon="res://icon.svg"

[autoload]

Net="*uid://cufdcdhc8qvjo"
GameState="*uid://cd3ktkcsptjwt"

[display]

window/size/viewport_width=1920
window/size/viewport_height=1080
window/stretch/mode="canvas_items"

[dotnet]

project/assembly_name="The Sight"

[input]

move_left={
"deadzone": 0.2,
"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":16,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":0,"physical_keycode":65,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
, Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":16,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":0,"physical_keycode":4194319,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
]
}
move_right={
"deadzone": 0.2,
"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":16,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":0,"physical_keycode":68,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
, Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":16,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":0,"physical_keycode":4194321,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
]
}
interact={
"deadzone": 0.2,
"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":16,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":0,"physical_keycode":69,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
]
}
flashlight_toggle={
"deadzone": 0.2,
"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":16,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":0,"physical_keycode":70,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
]
}
use_item={
"deadzone": 0.2,
"events": []
}
drop_item={
"deadzone": 0.2,
"events": []
}
slot_1={
"deadzone": 0.2,
"events": []
}
slot_2={
"deadzone": 0.2,
"events": []
}
slot_3={
"deadzone": 0.2,
"events": []
}
shoot={
"deadzone": 0.2,
"events": []
}
push_to_talk={
"deadzone": 0.2,
"events": []
}
jump={
"deadzone": 0.2,
"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":16,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":0,"physical_keycode":87,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
, Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":16,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":0,"physical_keycode":4194320,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
]
}

[layer_names]

2d_physics/layer_1="World"
2d_physics/layer_2="Player"
2d_physics/layer_3="Monster"
2d_physics/layer_4="Interactable"
2d_physics/layer_5="Item"
2d_physics/layer_6="Light Block"

[physics]

3d/physics_engine="Jolt Physics"

[rendering]

textures/canvas_textures/default_texture_filter=0
rendering_device/driver.windows="d3d12"
renderer/rendering_method="gl_compatibility"
renderer/rendering_method.mobile="gl_compatibility"
environment/defaults/default_clear_color=Color(0, 0, 0, 1)
2d/snap/snap_2d_transforms_to_pixel=true
````

## File: test_monster.gd
````
extends StaticBody2D

@export var base_color: Color = Color(0.0, 1.0, 1.0)
@export var lit_color: Color = Color(1.0, 0.0, 0.0)
@export var dazzled_color: Color = Color(1.0, 0.65, 0.0)

@onready var sprite: Sprite2D = $Sprite2D
@onready var light_reaction: LightReaction = $LightReaction


func _ready() -> void:
	add_to_group("monsters")
	sprite.modulate = base_color

	if light_reaction != null:
		light_reaction.exposure_changed.connect(_on_exposure_changed)
		light_reaction.dazzled.connect(_on_dazzled)
		light_reaction.recovered.connect(_on_recovered)


func set_lit(value: bool) -> void:
	if light_reaction != null:
		light_reaction.set_lit(value)
	else:
		# Fallback nếu chưa gắn LightReaction
		sprite.modulate = lit_color if value else base_color


func _on_exposure_changed(ratio: float) -> void:
	if light_reaction != null and light_reaction.state == LightReaction.State.DAZZLED:
		return
	# Đỏ dần theo mức exposure (0..1) từ base_color sang lit_color
	sprite.modulate = base_color.lerp(lit_color, clampf(ratio, 0.0, 1.0))


func _on_dazzled() -> void:
	sprite.modulate = dazzled_color


func _on_recovered() -> void:
	sprite.modulate = base_color
````

## File: test_monster.gd.uid
````
uid://c4qufcd4kvb2k
````

## File: ui/debug_hud.tscn
````
[gd_scene format=3 uid="uid://bo1yp7q5eunak"]

[ext_resource type="Script" uid="uid://3m13c3ld35ba" path="res://debug_hud.gd" id="1_6xdpc"]

[node name="Debug Overlay" type="CanvasLayer" unique_id=1652832491]
layer = 10
script = ExtResource("1_6xdpc")

[node name="PanelContainer" type="PanelContainer" parent="." unique_id=805686966]
offset_right = 40.0
offset_bottom = 40.0

[node name="VBoxContainer" type="VBoxContainer" parent="PanelContainer" unique_id=1667817406]
layout_mode = 2

[node name="ThreatLabel" type="Label" parent="PanelContainer/VBoxContainer" unique_id=1913833214]
layout_mode = 2

[node name="ThreatBar" type="ProgressBar" parent="PanelContainer/VBoxContainer" unique_id=1002850928]
layout_mode = 2

[node name="IntensityLabel" type="Label" parent="PanelContainer/VBoxContainer" unique_id=1091995226]
layout_mode = 2

[node name="IntensityBar" type="ProgressBar" parent="PanelContainer/VBoxContainer" unique_id=614503545]
layout_mode = 2

[node name="StalkerStateLabel" type="Label" parent="PanelContainer/VBoxContainer" unique_id=1039767070]
layout_mode = 2
````

## File: flashlight.gd
````
class_name Flashlight
extends Node2D

signal battery_changed(ratio: float)
signal toggled(is_on: bool)
signal monster_lit(monster: Node2D)
signal monster_unlit(monster: Node2D)

@export_group("Pin")
@export var max_battery: float = 20.0
@export var drain_per_second: float = 0.4
@export var lit_drain_multiplier: float = 2.2
@export var flicker_threshold: float = 0.2

@export_group("Chùm sáng")
## Chiều dài chùm (pixel thế giới). Ảnh mẫu: chùm dài ~2/3 chiều rộng màn hình.
@export var cone_range: float = 320.0
## Nửa bề rộng lớn nhất, tính theo tỉ lệ cone_range (ảnh mẫu ~0.24).
@export_range(0.05, 0.5) var max_half_width: float = 0.24
## 1 = nón thẳng. 2 = phình nhanh rồi dẹt dần (giống ảnh mẫu).
@export_range(1.0, 4.0) var body_curve: float = 2.0
## Vị trí (0..1 dọc chùm) bắt đầu bo tròn đầu chùm.
@export_range(0.3, 0.95) var cap_start: float = 0.7
## Bề dày lớp ngoài (halo), tính bằng pixel thế giới từ mép chùm vào trong.
@export var halo_px: float = 12.0
## Độ sáng lớp ngoài so với lớp trong (ảnh mẫu: lớp ngoài nhạt hơn, khoảng 0.5).
@export_range(0.1, 0.9) var halo_brightness: float = 0.5
## Độ phân giải texture ánh sáng. Thấp = khối to hơn (pixel art hơn).
@export var light_resolution: int = 128
@export var light_color: Color = Color(1.0, 0.92, 0.75)
@export var hard_shadows: bool = true

@export_group("Thân chùm (fill trong không khí)")
@export var show_beam_body: bool = true
@export var beam_body_color: Color = Color(1.0, 0.95, 0.8)
## Độ đậm của lõi (lớp trong). Lớp ngoài = alpha này x halo_brightness.
@export_range(0.0, 0.6) var beam_body_alpha: float = 0.18
## Số điểm lấy mẫu dọc mỗi mép chùm (nhiều = mép tròn hơn, tốn raycast hơn).
@export_range(8, 64) var beam_samples: int = 32
## Bật 2 lớp như ảnh mẫu (halo ngoài nhạt + lõi trong sáng hơn). Tắt = fill phẳng một lớp.
@export var beam_body_two_layers: bool = true

@export_group("Điều khiển")
@export var aim_with_mouse: bool = true
## Chỉ layer 6 "light block" mới chặn đèn (trần, vật che, cửa...). World (1), player (2),
## monster (3), interactable (4), item (5) KHÔNG chặn. Dùng chung cho cắt thân chùm và kiểm tra quái bị chiếu.
@export_flags_2d_physics var los_mask: int = 32

var battery: float
var is_on: bool = false

var _lit: Dictionary = {}
var _flicker_time: float = 0.0
var _base_energy: float
var _beam_pts := PackedVector2Array()

@onready var light: PointLight2D = $Light


func _ready() -> void:
	battery = max_battery
	_base_energy = light.energy
	light.enabled = false
	light.color = light_color
	# Bóng đổ cứng để tường/cột thật sự chặn chùm sáng (cần LightOccluder2D trên tường)
	light.shadow_enabled = true
	light.shadow_filter = Light2D.SHADOW_FILTER_NONE if hard_shadows else Light2D.SHADOW_FILTER_PCF5
	_build_cone()
	# Thân chùm: cộng sáng (additive) và không bị Light2D/CanvasModulate làm tối
	var mat := CanvasItemMaterial.new()
	mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	mat.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
	material = mat
	battery_changed.emit.call_deferred(1.0)


func _physics_process(delta: float) -> void:
	if is_multiplayer_authority():
		_handle_input()
		_aim()
		_drain_battery(delta)
	_update_flicker(delta)
	_update_beam_shape()
	_update_lit_monsters()


func set_on(value: bool) -> void:
	if value and battery <= 0.0:
		value = false
	if value == is_on:
		return
	is_on = value
	light.enabled = is_on
	if not is_on:
		_beam_pts.clear()
	queue_redraw()
	toggled.emit(is_on)


func recharge(amount: float) -> void:
	battery = minf(battery + amount, max_battery)
	battery_changed.emit(battery / max_battery)


# Nửa bề rộng chùm (tỉ lệ cone_range) tại vị trí t (0..1) dọc trục chùm.
# Dùng chung cho texture ánh sáng và kiểm tra quái bị chiếu -> luôn khớp nhau.
func beam_half_width(t: float) -> float:
	if t <= 0.0 or t >= 1.0:
		return 0.0
	var body := max_half_width * (1.0 - pow(1.0 - t, body_curve))
	var cap := 1.0
	if t > cap_start:
		var s := (t - cap_start) / (1.0 - cap_start)
		cap = sqrt(maxf(1.0 - s * s, 0.0))
	return body * cap


func _build_cone() -> void:
	var res := light_resolution
	var c := res / 2.0
	var img := Image.create_empty(res, res, false, Image.FORMAT_RGBA8)
	for y in res:
		for x in res:
			var t := (x + 0.5 - c) / c
			var u := (y + 0.5 - c) / c
			var v := 0.0
			var w := beam_half_width(t)
			if w > 0.0 and absf(u) < w:
				# Khoảng cách tới mép (pixel thế giới): trong halo_px = lớp ngoài nhạt, còn lại = lõi sáng
				var edge_dist := (w - absf(u)) * cone_range
				v = halo_brightness if edge_dist < halo_px else 1.0
			img.set_pixel(x, y, Color(v, v, v, 1.0))

	light.texture = ImageTexture.create_from_image(img)
	light.texture_scale = cone_range / c
	# Giữ mép răng cưa kiểu pixel. Nếu mép vẫn mịn, đặt Project Settings >
	# Rendering > Textures > Canvas Textures > Default Texture Filter = Nearest.
	light.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST


# Thân chùm nhìn thấy trong không khí: polygon theo hình giọt nước, bị tường cắt bằng raycast.
# Light2D chỉ làm sáng bề mặt nên không khí giữa đèn và đích sẽ không thấy gì nếu thiếu phần này.
func _update_beam_shape() -> void:
	if not show_beam_body or not is_on:
		return
	var space := get_world_2d().direct_space_state
	var upper := PackedVector2Array()
	var lower := PackedVector2Array()
	for i in range(1, beam_samples + 1):
		var t := float(i) / beam_samples
		var w := beam_half_width(t) * cone_range
		upper.append(_clip_to_wall(space, Vector2(t * cone_range, -w)))
		if i < beam_samples:
			lower.append(_clip_to_wall(space, Vector2(t * cone_range, w)))
	lower.reverse()
	_beam_pts = PackedVector2Array([Vector2.ZERO])
	_beam_pts.append_array(upper)
	_beam_pts.append_array(lower)
	queue_redraw()


func _clip_to_wall(space: PhysicsDirectSpaceState2D, local_target: Vector2) -> Vector2:
	var query := PhysicsRayQueryParameters2D.create(
		global_position, to_global(local_target), los_mask)
	var hit: Dictionary = space.intersect_ray(query)
	if hit.is_empty():
		return local_target
	return to_local(hit["position"])


# Hai lớp như ảnh mẫu: halo ngoài nhạt + lõi trong sáng hơn (thu vào đều halo_px), mép cứng, không gradient.
func _draw() -> void:
	if not is_on or not show_beam_body or _beam_pts.size() < 3:
		return
	var energy_scale := clampf(light.energy / maxf(_base_energy, 0.01), 0.0, 1.0)
	if energy_scale <= 0.01:
		return
	var total := beam_body_alpha * energy_scale
	var c := beam_body_color
	# Cộng dồn (additive): ngoài = total*halo_brightness, lõi = ngoài + total*(1 - halo_brightness) = total
	var outer_a := total * halo_brightness if beam_body_two_layers else total
	_draw_layer(_beam_pts, Color(c.r, c.g, c.b, outer_a))
	if beam_body_two_layers:
		var inner_a := total * (1.0 - halo_brightness)
		for item in Geometry2D.offset_polygon(_beam_pts, -halo_px, Geometry2D.JOIN_ROUND):
			_draw_layer(item, Color(c.r, c.g, c.b, inner_a))


func _draw_layer(poly: PackedVector2Array, col: Color) -> void:
	# Tránh lỗi triangulation khi chùm bị tường ép sát (polygon suy biến)
	if poly.size() < 3 or Geometry2D.triangulate_polygon(poly).is_empty():
		return
	draw_colored_polygon(poly, col)


func _handle_input() -> void:
	if Input.is_action_just_pressed("flashlight_toggle"):
		set_on(not is_on)


func _aim() -> void:
	if aim_with_mouse:
		global_rotation = (get_global_mouse_position() - global_position).angle()
	else:
		var player := get_parent() as Player
		rotation = 0.0 if player == null or player.facing == 1 else PI


func _drain_battery(delta: float) -> void:
	if not is_on:
		return
	var mult: float = lit_drain_multiplier if not _lit.is_empty() else 1.0
	battery = maxf(battery - drain_per_second * mult * delta, 0.0)
	battery_changed.emit(battery / max_battery)
	if battery <= 0.0:
		set_on(false)


func _update_flicker(delta: float) -> void:
	if not is_on:
		light.energy = 0.0
		return
	if battery / max_battery < flicker_threshold:
		_flicker_time -= delta
		if _flicker_time <= 0.0:
			_flicker_time = randf_range(0.03, 0.16)
			if randf() < 0.22:
				light.energy = 0.0
			else:
				light.energy = _base_energy * randf_range(0.25, 1.0)
	else:
		light.energy = _base_energy


# Điểm dùng để kiểm tra chiếu sáng, ưu tiên: Marker2D "LightTarget" -> tâm CollisionShape2D -> gốc quái.
# Phải là giữa thân, không phải chân: sàn chặn đèn nên tia tới chân quái sẽ trúng sàn và quái không bao giờ bị chiếu.
func _target_point(m: Node2D) -> Vector2:
	var marker := m.get_node_or_null("LightTarget") as Node2D
	if marker != null:
		return marker.global_position
	for child in m.get_children():
		if child is CollisionShape2D:
			return (child as CollisionShape2D).global_position
	return m.global_position


func _is_in_beam(point: Vector2) -> bool:
	var local := to_local(point)
	var t := local.x / cone_range
	if t <= 0.0 or t >= 1.0:
		return false
	return absf(local.y) <= beam_half_width(t) * cone_range


# Quái bị chiếu = nằm trong hình chùm (cùng hình với texture) + không bị tường chắn
func _update_lit_monsters() -> void:
	var now: Dictionary = {}
	if is_on and light.energy > _base_energy * 0.3:
		var space := get_world_2d().direct_space_state
		for node in get_tree().get_nodes_in_group("monsters"):
			var m := node as Node2D
			if m == null:
				continue
			var p := _target_point(m)
			if not _is_in_beam(p):
				continue
			var query := PhysicsRayQueryParameters2D.create(global_position, p, los_mask)
			var hit: Dictionary = space.intersect_ray(query)
			# Ray trúng chính quái = quái là đích, không phải vật chắn -> được chiếu sáng
			if hit.is_empty() or hit["collider"] == m:
				now[m.get_instance_id()] = m

	for id in now:
		if not _lit.has(id):
			_notify(now[id], true)
	for id in _lit:
		if not now.has(id) and is_instance_valid(_lit[id]):
			_notify(_lit[id], false)
	_lit = now


func _notify(monster: Node2D, lit: bool) -> void:
	if lit:
		monster_lit.emit(monster)
	else:
		monster_unlit.emit(monster)
	if monster.has_method("set_lit"):
		monster.set_lit(lit)
````

## File: levels/factory/test_level.tscn
````
[gd_scene format=3 uid="uid://b3n18hq1gxyay"]

[ext_resource type="PackedScene" uid="uid://wmgt0mrl13cl" path="res://player/player.tscn" id="1_oismg"]
[ext_resource type="Script" uid="uid://buvqhvot56b54" path="res://auto_occluder.gd" id="2_0btsk"]
[ext_resource type="PackedScene" uid="uid://djgmjfk10auwf" path="res://monsters/test_monster.tscn" id="2_dspah"]
[ext_resource type="PackedScene" uid="uid://bo1yp7q5eunak" path="res://ui/debug_hud.tscn" id="4_0btsk"]
[ext_resource type="PackedScene" uid="uid://bmloutsgwvhem" path="res://monsters/stalker.tscn" id="5_3gsvw"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_8vrlf"]
size = Vector2(1280, 32)

[sub_resource type="RectangleShape2D" id="RectangleShape2D_oismg"]
size = Vector2(96, 16)

[sub_resource type="RectangleShape2D" id="RectangleShape2D_0btsk"]
size = Vector2(120, 25)

[sub_resource type="RectangleShape2D" id="RectangleShape2D_3gsvw"]
size = Vector2(120, 25)

[node name="Level" type="Node2D" unique_id=138857823]

[node name="Player" parent="." unique_id=65805963 instance=ExtResource("1_oismg")]
position = Vector2(100, 250)

[node name="Floor" type="StaticBody2D" parent="." unique_id=1013315882]
position = Vector2(320, 316)
collision_layer = 33
collision_mask = 0
script = ExtResource("2_0btsk")

[node name="CollisionShape2D" type="CollisionShape2D" parent="Floor" unique_id=521294899]
shape = SubResource("RectangleShape2D_8vrlf")

[node name="ColorRect" type="ColorRect" parent="Floor" unique_id=46743924]
offset_left = -640.0
offset_top = -16.0
offset_right = 640.0
offset_bottom = 16.0
color = Color(0.788015, 0.31983626, 0.75488293, 1)

[node name="PlatformA" type="StaticBody2D" parent="." unique_id=355361057]
position = Vector2(203, 275)
collision_mask = 0
script = ExtResource("2_0btsk")

[node name="CollisionShape2D" type="CollisionShape2D" parent="PlatformA" unique_id=333987241]
shape = SubResource("RectangleShape2D_oismg")

[node name="ColorRect" type="ColorRect" parent="PlatformA" unique_id=665070418]
offset_left = -48.0
offset_top = -7.0
offset_right = 48.0
offset_bottom = 9.0
color = Color(0.38219717, 0.60730124, 0.32466212, 1)
metadata/_edit_use_anchors_ = true

[node name="WallA" type="StaticBody2D" parent="PlatformA" unique_id=645646021]
position = Vector2(-510, -35)
rotation = 1.5707964
collision_mask = 0
script = ExtResource("2_0btsk")

[node name="CollisionShape2D" type="CollisionShape2D" parent="PlatformA/WallA" unique_id=1459537076]
shape = SubResource("RectangleShape2D_0btsk")

[node name="ColorRect" type="ColorRect" parent="PlatformA/WallA" unique_id=24446821]
anchors_preset = 8
anchor_left = 0.5
anchor_top = 0.5
anchor_right = 0.5
anchor_bottom = 0.5
offset_left = -58.58
offset_top = -12.064209
offset_right = 59.03157
offset_bottom = 11.61261
grow_horizontal = 2
grow_vertical = 2
color = Color(0.38219717, 0.60730124, 0.32466212, 1)
metadata/_edit_use_anchors_ = true

[node name="WallB" type="StaticBody2D" parent="PlatformA" unique_id=2079758691]
position = Vector2(718, -34)
rotation = 1.5707964
collision_mask = 0
script = ExtResource("2_0btsk")

[node name="CollisionShape2D" type="CollisionShape2D" parent="PlatformA/WallB" unique_id=436748334]
shape = SubResource("RectangleShape2D_3gsvw")

[node name="ColorRect" type="ColorRect" parent="PlatformA/WallB" unique_id=1365592893]
anchors_preset = 8
anchor_left = 0.5
anchor_top = 0.5
anchor_right = 0.5
anchor_bottom = 0.5
offset_left = -59.0
offset_top = -13.0
offset_right = 58.611572
offset_bottom = 10.676819
grow_horizontal = 2
grow_vertical = 2
color = Color(0.38219717, 0.60730124, 0.32466212, 1)
metadata/_edit_use_anchors_ = true

[node name="CanvasModulate" type="CanvasModulate" parent="." unique_id=2005463738]
color = Color(0.05882353, 0.07058824, 0.101960786, 1)

[node name="TestMonster" parent="." unique_id=843288793 instance=ExtResource("2_dspah")]
position = Vector2(175, 253)

[node name="TestMonster2" parent="." unique_id=969970693 instance=ExtResource("2_dspah")]
position = Vector2(946, 286)

[node name="Debug Overlay" parent="." unique_id=1652832491 instance=ExtResource("4_0btsk")]

[node name="Stalker" parent="." unique_id=739252174 instance=ExtResource("5_3gsvw")]
position = Vector2(328, 226)
````

## File: player/player.tscn
````
[gd_scene format=3 uid="uid://wmgt0mrl13cl"]

[ext_resource type="Script" uid="uid://dn2rweh0klpmx" path="res://player/player.gd" id="1_oul6g"]
[ext_resource type="PackedScene" uid="uid://durxrld4g2tqi" path="res://player/flashlight.tscn" id="2_rkbax"]
[ext_resource type="Script" uid="uid://bnvgpxe0yos56" path="res://flashlight.gd" id="3_g1dw6"]
[ext_resource type="Script" uid="uid://b1io6bjiygokk" path="res://player/ambient_light.gd" id="4_yw30f"]
[ext_resource type="Script" uid="uid://df2t5uxp3ge0y" path="res://player/threat_system.gd" id="5_qjkh3"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_1vivr"]
size = Vector2(12, 30)

[sub_resource type="PlaceholderTexture2D" id="PlaceholderTexture2D_8vrlf"]
size = Vector2(16, 32)

[node name="Player" type="CharacterBody2D" unique_id=65805963]
position = Vector2(-1, 0)
collision_layer = 2
script = ExtResource("1_oul6g")

[node name="CollisionShape2D" type="CollisionShape2D" parent="." unique_id=357122467]
shape = SubResource("RectangleShape2D_1vivr")

[node name="Visuals" type="Node2D" parent="." unique_id=1021790011]

[node name="Sprite2D" type="Sprite2D" parent="Visuals" unique_id=638206537]
texture = SubResource("PlaceholderTexture2D_8vrlf")

[node name="Camera2D" type="Camera2D" parent="." unique_id=1487583702]
process_callback = 0
position_smoothing_enabled = true
position_smoothing_speed = 6.0

[node name="Flashlight" parent="." unique_id=522694762 instance=ExtResource("2_rkbax")]
position = Vector2(4, -6)
script = ExtResource("3_g1dw6")

[node name="AmbientLight" type="PointLight2D" parent="." unique_id=1795769079]
texture_filter = 2
color = Color(0.56078434, 0.6431373, 0.78431374, 1)
shadow_enabled = true
script = ExtResource("4_yw30f")

[node name="ThreatSystem" type="Node" parent="." unique_id=1895889504]
script = ExtResource("5_qjkh3")
````
