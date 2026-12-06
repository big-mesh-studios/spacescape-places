-- Analysis-only module shim generated from `spacescape.d.luau`.
-- Not part of the place: `manifest.json` does not name it, and the place resolver
-- maps `require("spacescape")` to the guest library before it looks at files.
-- It exists so luau-lsp can type `require("spacescape")` without a `require`
-- declaration, which would make every place-local module `any`.
-- Regenerate with: python3 generate-vscode-decls.py

--[[
  Type definitions for a spacescape place script's `spacescape` module.

  Luau counterpart to `spacescape.d.ts`, for places migrating from TypeScript.
  The module is the guest library spacescape bundles into the place's interpreter,
  so a place writes `local M = require("spacescape")`.

  This declaration is a hand-maintained snapshot of that library (see
  apps/spacescape/src/places/guest/place-api.ts in the spacescape repository).
  It is not generated, and it will need updating when the guest library changes.
]]

-- ------------------------------------------------------------------- geometry

--- A position as three numbers: { x, y, z } in array form.
export type Vec3Like = { number }

--- A shape's dimensions as a vector object (not the same as Vec3Like).
export type PlaceVec3 = {
	x: number,
	y: number,
	z: number,
}

--- One vertex of a polygon outline on the XZ plane.
export type PlaceVec2 = {
	x: number,
	z: number,
}

--- How a shape changes the field.
export type Combine = "Add" | "Subtract" | "Paint"

--- An RGB colour, 0 to 255 per channel.
export type Colour = {
	r: number,
	g: number,
	b: number,
}

--- A unit quaternion as it crosses the wire: { x, y, z, w }.
export type QuaternionLike = { number }

--- One SDF primitive a place may add.
export type PlaceShape =
	{ type: "Sphere", radius: number }
	| { type: "Ellipsoid", radius: PlaceVec3 }
	| { type: "Box", len: PlaceVec3 }
	| { type: "RoundBox", len: PlaceVec3, radius: number }
	| { type: "Capsule", len: number, radius: number }
	| { type: "Cone", len: number, radius: number }
	| { type: "Cylinder", len: number, radius: number }
	| { type: "Torus", majorRadius: number, minorRadius: number }
	| { type: "HexPrism", len: number, radius: number }
	| { type: "Polygon", points: { PlaceVec2 }, len: number }

export type CreateShapeOptions = {
	--- Which place it belongs to. Created if it does not exist.
	place: string,
	--- Its name within that place. Never optional and never generated.
	id: string,
	--- Where it is.
	at: Vec3Like,
	shape: PlaceShape,
	combine: Combine,
	--- How far the edge blends. Above 0.25 the stored box is smaller than the shape's reach.
	softness: number?,
	--- A unit quaternion.
	orientation: QuaternionLike?,
	--- A colour, 0 to 255 per channel.
	colour: Colour?,
	--- The procedural material, by name (one of MATERIAL_NAMES).
	material: string?,
}

-- ---------------------------------------------------------------------- items

-- defineItem(item), giveItem(item, count?), takeItem(item, count?) declared below.

-- ------------------------------------------------------------------------ talk

export type OpenDialogOptions = {
	--- Who is asking, by the id createNpc gave them.
	entityId: string,
	--- The question.
	prompt: string,
	--- The answers, in the order they should be offered.
	options: { string },
}

export type EndGameOptions = {
	--- What to call it.
	title: string,
	--- What to say about it.
	text: string,
}

-- ---------------------------------------------------------------------- hands

-- holdItem(item?) declared below.

-- -------------------------------------------------------------------- figures

export type CreateEntityOptions = {
	--- What the script calls it. Never generated.
	id: string,
	--- One of the place's attached models, by the name in its manifest.
	model: string,
	--- Where it is (the model's own origin).
	at: Vec3Like,
	--- A turn about up, in radians. Omitted means no turn.
	yaw: number?,
	--- A tip forward or back, in radians; with `roll`, Euler sugar for `orientation`.
	pitch: number?,
	--- A lean left or right, in radians.
	roll: number?,
	--- A unit quaternion. The general form; exclusive with yaw/pitch/roll.
	orientation: (QuaternionLike | Quaternion)?,
	--- Uniform scale about its own origin. Omitted means the model's own size.
	scale: number?,
	--- Voxel size to mesh this model at, in world units.
	meshResolution: number?,
}

export type CreatePropOptions = {
	id: string,
	model: string,
	at: Vec3Like,
	yaw: number?,
	--- A tip forward or back, in radians; with `roll`, Euler sugar for `orientation`.
	pitch: number?,
	--- A lean left or right, in radians.
	roll: number?,
	--- A unit quaternion. The general form; exclusive with yaw/pitch/roll.
	orientation: (QuaternionLike | Quaternion)?,
	scale: number?,
	meshResolution: number?,
	--- Whether the player walks into it. True unless a script says otherwise.
	solid: boolean?,
}

export type CreateNpcOptions = {
	id: string,
	model: string,
	at: Vec3Like,
	yaw: number?,
	--- A tip forward or back, in radians; with `roll`, Euler sugar for `orientation`.
	pitch: number?,
	--- A lean left or right, in radians.
	roll: number?,
	--- A unit quaternion. The general form; exclusive with yaw/pitch/roll.
	orientation: (QuaternionLike | Quaternion)?,
	scale: number?,
	meshResolution: number?,
	--- What to call it, in narration and dialog.
	name: string,
}

--- The table form of `moveEntity`: a position and either a turn or a full orientation.
export type MoveEntityOptions = {
	id: string,
	at: Vec3Like,
	yaw: number?,
	pitch: number?,
	roll: number?,
	orientation: (QuaternionLike | Quaternion)?,
}

--- The table form of `setEntityOrientation`.
export type SetEntityOrientationOptions = {
	id: string,
	orientation: QuaternionLike | Quaternion,
}

-- ---------------------------------------------------------------------- zones

export type CreateZoneOptions = {
	--- Its name. Never generated.
	id: string,
	label: string?,
	box: { Vec3Like },
}

-- --------------------------------------------------------------------- lights

export type LightHandle = {
	id: string,
	remove: (self: LightHandle) -> (),
}

export type CreateLightOptions = {
	--- Its name. Never generated.
	id: string,
	--- Where it is, in world units.
	at: Vec3Like,
	--- Its colour, each channel 0 to 255.
	colour: Colour,
	--- How far it reaches, in world units.
	radius: number,
	--- How bright, up to 10.
	intensity: number,
}

-- --------------------------------------------------------------------- sounds

export type PlaySoundOptions = {
	--- A name for stopping this playback later. Required when looping.
	id: string?,
	--- Playback volume, zero to one.
	volume: number?,
	--- Playback rate, 0.25 to four.
	pitch: number?,
	--- Keep playing until the handle is stopped.
	loop: boolean?,
}

export type SoundHandle = {
	id: string,
	stop: (self: SoundHandle) -> (),
}

-- ----------------------------------------------------- shared visual effects

export type CreateBeamOptions = {
	id: string,
	--- Linear RGB, zero to one.
	color: { number }?,
	width: number?,
	fromEntity: string?,
	from: Vec3Like?,
	toEntity: string?,
	to: Vec3Like?,
}

export type BeamHandle = {
	id: string,
	remove: (self: BeamHandle) -> (),
}

export type ParticleKind = "spark" | "flame" | "smoke" | "dust"

export type CreateParticleOptions = {
	id: string,
	kind: ParticleKind?,
	entityId: string?,
	x: number?,
	y: number?,
	z: number?,
	--- Linear RGB, zero to one.
	color: { number }?,
	size: number?,
	spread: number?,
	lifeMs: number?,
	--- Continue emitting until the handle is removed.
	loop: boolean?,
}

export type ParticleHandle = {
	id: string,
	remove: (self: ParticleHandle) -> (),
}

-- --------------------------------------------------------------------- fields

export type CreateMediumOptions = {
	--- Its name. Never generated.
	id: string,
	--- Two opposite corners, in any order.
	box: { Vec3Like },
	pushVx: number,
	pushVz: number,
	--- Upward pull, positive is up. Omit to not affect falling.
	pushVy: number?,
	--- What walking speed becomes while inside.
	speedScale: number,
	--- Fastest fall speed allowed inside. Omit or zero for no limit.
	sink: number?,
}

export type Medium = {
	pushVx: number,
	pushVz: number,
	--- nil when the field does not touch falling.
	pushVy: number?,
	speedScale: number,
	sink: number,
}

-- ------------------------------------------------------------ virtual cameras

export type CreateCameraOptions = {
	--- A name the caller chose. Never generated.
	id: string,
	--- Where the camera is.
	at: Vec3Like,
	--- The point it looks at.
	target: Vec3Like,
	--- Vertical field of view in degrees, 1 to 179.
	fov: number?,
}

export type MoveCameraOptions = {
	at: Vec3Like?,
	target: Vec3Like?,
	fov: number?,
}

-- --------------------------------------------------------------------- photos

export type Photo = {
	id: string,
	width: number,
	height: number,
}

export type TakePhotoOptions = {
	id: string,
	camera: string?,
	width: number?,
	height: number?,
}

-- ----------------------------------------------------- screens and HUD images

export type ImageSource = { camera: string } | { photo: string }

export type HudCorner = "top-left" | "top-right" | "bottom-left" | "bottom-right"

export type CreateScreenOptions = {
	id: string,
	source: ImageSource,
	at: Vec3Like,
	--- A turn about up, in radians.
	yaw: number,
	--- How wide, in world units.
	width: number,
	--- How tall, in world units.
	height: number,
}

export type MoveScreenOptions = {
	source: ImageSource?,
	at: Vec3Like?,
	yaw: number?,
	width: number?,
	height: number?,
}

export type ShowImageOptions = {
	id: string,
	source: ImageSource,
	corner: HudCorner?,
	width: number,
	height: number,
}

-- -------------------------------------------------------- HUD meters and labels

export type CreateHudMeterOptions = {
	id: string,
	label: string,
	value: number,
	max: number,
}

export type HudMeterHandle = {
	id: string,
	setValue: (self: HudMeterHandle, value: number) -> (),
	setLabel: (self: HudMeterHandle, label: string) -> (),
	remove: (self: HudMeterHandle) -> (),
}

export type CreateHudLabelOptions = {
	id: string,
	text: string,
}

export type HudLabelHandle = {
	id: string,
	setText: (self: HudLabelHandle, text: string) -> (),
	remove: (self: HudLabelHandle) -> (),
}

-- ------------------------------------------------------------------ HUD panels

export type CreateHudPanelOptions = {
	id: string,
	--- Attach to this entity; omitted means world-space.
	entityId: string?,
	--- Local offset when attached, otherwise world-space.
	position: Vec3Like,
	--- Turn about up, in radians.
	yaw: number?,
	--- Tilt from upright, in radians.
	pitch: number?,
	width: number,
	height: number,
	label: string,
	value: number,
	max: number,
}

export type HudPanelHandle = {
	id: string,
	setValue: (self: HudPanelHandle, value: number) -> (),
	setLabel: (self: HudPanelHandle, label: string) -> (),
	remove: (self: HudPanelHandle) -> (),
}

-- ---------------------------------------------------------------------- world

export type RayHit = {
	kind: "shape" | "terrain" | "water",
	point: Vec3Like,
	--- Surface normal as a unit vector.
	normal: Vec3Like,
	distance: number,
}

-- --------------------------------------------------------------------- events

export type PlaceEvent =
	{ kind: "player-joined", producer: string, player: string }
	| { kind: "player-left", producer: string, player: string }
	| { kind: "player-died", producer: string, player: string, cause: string }
	| { kind: "zone-entered", producer: string, zoneId: string }
	| { kind: "zone-left", producer: string, zoneId: string }
	| { kind: "entity-used", producer: string, entityId: string, item: string? }
	| { kind: "item-used", producer: string, item: string }
	| { kind: "npc-talk", producer: string, entityId: string }
	| { kind: "npc-choose", producer: string, entityId: string, option: number }
	| { kind: "timer", producer: string, timerId: string }
	| {
		kind: "data-changed",
		producer: string,
		scope: string,
		player: string,
		key: string,
		deleted: boolean,
		value: string?,
	}

export type TickInfo = {
	now: number,
	events: { PlaceEvent },
}

-- --------------------------------------------------------------- small maths / Vector3

export type Vector3 = {
	x: number,
	y: number,
	z: number,
	add: (self: Vector3, other: Vector3) -> Vector3,
	subtract: (self: Vector3, other: Vector3) -> Vector3,
	scale: (self: Vector3, factor: number) -> Vector3,
	dot: (self: Vector3, other: Vector3) -> number,
	cross: (self: Vector3, other: Vector3) -> Vector3,
	length: number,
	unit: (self: Vector3) -> Vector3,
	lerp: (self: Vector3, other: Vector3, t: number) -> Vector3,
	toArray: (self: Vector3) -> Vec3Like,
	equals: (self: Vector3, other: Vector3) -> boolean,
}

export type Vector3Class = {
	zero: () -> Vector3,
	one: () -> Vector3,
	fromArray: (values: Vec3Like) -> Vector3,
	new: (x: number, y: number, z: number) -> Vector3,
}

--- A unit quaternion, guest-side. Y-then-X-then-Z, matching the engine.
export type Quaternion = {
	x: number,
	y: number,
	z: number,
	w: number,
	length: number,
	conjugate: (self: Quaternion) -> Quaternion,
	normalize: (self: Quaternion) -> Quaternion,
	rotate: (self: Quaternion, vector: Vector3) -> Vector3,
	slerp: (self: Quaternion, other: Quaternion, t: number) -> Quaternion,
	multiply: (self: Quaternion, other: Quaternion) -> Quaternion,
	toEuler: (self: Quaternion) -> (number, number, number),
	toArray: (self: Quaternion) -> QuaternionLike,
	equals: (self: Quaternion, other: Quaternion) -> boolean,
}

export type QuaternionClass = {
	identity: () -> Quaternion,
	fromArray: (values: QuaternionLike) -> Quaternion,
	fromAxisAngle: (axis: Vector3, radians: number) -> Quaternion,
	fromEuler: (yaw: number, pitch: number, roll: number) -> Quaternion,
	multiply: (a: Quaternion, b: Quaternion) -> Quaternion,
	new: (x: number?, y: number?, z: number?, w: number?) -> Quaternion,
}

-- ---------------------------------------------------------------------- module

export type Spacescape = {
	-- geometry / shapes
	createShape: (options: CreateShapeOptions) -> (),
	removeShape: (place: string, id: string) -> (),
	removePlace: (place: string) -> (),
	clearPlace: (place: string) -> (),

	-- items
	defineItem: (item: string) -> (),
	giveItem: (item: string, count: number?) -> (),
	takeItem: (item: string, count: number?) -> (),

	-- talk
	narrate: (who: string, text: string) -> (),
	openDialog: (options: OpenDialogOptions) -> (),
	closeDialog: () -> (),
	endGame: (options: EndGameOptions) -> (),

	-- hands
	holdItem: (item: string?) -> (),

	-- figures
	createProp: (options: CreatePropOptions) -> (),
	createNpc: (options: CreateNpcOptions) -> (),
	moveEntity: (idOrSpec: string | MoveEntityOptions, at: Vec3Like?, yaw: number?) -> (),
	setEntityOrientation: (idOrSpec: string | SetEntityOrientationOptions, orientation: (QuaternionLike | Quaternion)?) -> (),
	setEntityUseDuration: (id: string, seconds: number) -> (),
	removeEntity: (id: string) -> (),

	-- zones
	createZone: (options: CreateZoneOptions) -> (),
	removeZone: (id: string) -> (),

	-- lights
	createLight: (options: CreateLightOptions) -> LightHandle,
	removeLight: (id: string) -> (),

	-- sounds
	playSound: (name: string, options: PlaySoundOptions?) -> SoundHandle,
	stopSound: (id: string) -> (),

	-- shared visual effects
	createBeam: (options: CreateBeamOptions) -> BeamHandle,
	createParticle: (options: CreateParticleOptions) -> ParticleHandle,

	-- fields
	createMedium: (options: CreateMediumOptions) -> (),
	removeMedium: (id: string) -> (),
	getMediumAt: (x: number, y: number, z: number) -> Medium?,

	-- clock
	setTime: (seconds: number) -> (),
	setTimeSpeed: (multiplier: number) -> (),

	-- player
	movePlayer: (x: number, y: number, z: number, yaw: number?) -> (),
	setPlayerSpeed: (multiplier: number) -> (),
	setPlayerJump: (multiplier: number) -> (),
	setFlying: (on: boolean) -> (),

	-- camera
	lookAt: (x: number, y: number, z: number, fov: number?) -> (),
	clearCamera: () -> (),
	createCamera: (options: CreateCameraOptions) -> (),
	moveCamera: (id: string, options: MoveCameraOptions) -> (),
	removeCamera: (id: string) -> (),
	watchCamera: (id: string) -> (),

	-- photos
	takePhoto: (options: TakePhotoOptions) -> Photo,
	removePhoto: (id: string) -> (),

	-- screens and HUD images
	createScreen: (options: CreateScreenOptions) -> (),
	moveScreen: (id: string, options: MoveScreenOptions) -> (),
	removeScreen: (id: string) -> (),
	showImage: (options: ShowImageOptions) -> (),
	hideImage: (id: string) -> (),

	-- HUD meters and labels
	createHudMeter: (options: CreateHudMeterOptions) -> HudMeterHandle,
	createHudLabel: (options: CreateHudLabelOptions) -> HudLabelHandle,

	-- HUD panels
	createHudPanel: (options: CreateHudPanelOptions) -> HudPanelHandle,
	removeHudPanel: (id: string) -> (),

	-- output
	log: (text: string) -> (),
	toast: (text: string) -> (),
	after: (id: string, delayMs: number) -> (),

	-- data
	saveData: (key: string, value: string) -> (),
	loadData: (key: string) -> string?,
	deleteData: (key: string) -> (),

	-- world
	getSolidAt: (x: number, y: number, z: number) -> boolean,
	getHeightAt: (x: number, z: number) -> number,
	getWaterAt: (x: number, y: number, z: number) -> boolean,
	raycast: (origin: Vec3Like, direction: Vec3Like, maxDistance: number) -> RayHit?,

	-- events
	EVENT_KINDS: { string },
	onTick: (handler: (info: TickInfo) -> ()) -> (),

	-- small maths
	clamp: (value: number, low: number, high: number) -> number,
	lerp: (a: number, b: number, t: number) -> number,
	random: () -> number,
	randint: (low: number, high: number) -> number,
	randFloat: (low: number, high: number) -> number,
	choice: <T>(items: { T }) -> T?,

	-- Vector3 class
	Vector3: Vector3Class,

	-- Quaternion class
	Quaternion: QuaternionClass,

	-- level
	level: (name: string) -> string,
}

export type PlaceError = {
	message: string,
	new: (self: PlaceError, message: string) -> PlaceError,
}

local spacescape: Spacescape = nil
return spacescape
