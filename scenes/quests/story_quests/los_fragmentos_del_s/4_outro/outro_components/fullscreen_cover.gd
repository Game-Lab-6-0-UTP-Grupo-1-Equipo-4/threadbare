# SPDX-FileCopyrightText: The Threadbare Authors
# SPDX-License-Identifier: MPL-2.0
class_name FullscreenCover
extends AnimatedSprite2D
## Scales this [AnimatedSprite2D] so its frames always cover the full viewport,
## keeping aspect ratio (no distortion) and cropping any overflow. Recomputes
## whenever the viewport size changes, so the outro fills the screen at any
## resolution. Expects the node to live inside a [CanvasLayer] (screen space).


func _ready() -> void:
	var viewport: Viewport = get_viewport()
	if viewport:
		viewport.size_changed.connect(_fit_to_viewport)
	_fit_to_viewport()


func _fit_to_viewport() -> void:
	if sprite_frames == null:
		return
	var frame_texture: Texture2D = sprite_frames.get_frame_texture(animation, frame)
	if frame_texture == null:
		return
	var frame_size: Vector2 = frame_texture.get_size()
	if frame_size.x <= 0.0 or frame_size.y <= 0.0:
		return
	var view_size: Vector2 = get_viewport_rect().size
	# "Cover" scale: the larger ratio fills both axes, cropping the overflow.
	var cover: float = maxf(view_size.x / frame_size.x, view_size.y / frame_size.y)
	scale = Vector2(cover, cover)
	# Center the (centered) sprite in screen space.
	position = view_size / 2.0
