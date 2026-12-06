local Nav = {}

export type WayPointId =
  | "corridor-junction"
  | "right-room-pair-1"
  | "right-room-pair-2"
  | "left-room-pair"
  | "in-room-1-1"
  | "in-room-1-2"
  | "in-room-1-bed"
  | "in-room-2-1"
  | "in-room-2-2"
  | "in-room-2-bed"
  | "in-room-3-1"
  | "in-room-3-2"
  | "in-room-3-bed"
  | "in-room-4-1"
  | "in-room-4-2"
  | "in-room-4-bed"
  | "in-room-5-1"
  | "in-room-5-2"
  | "in-room-5-3"
  | "in-room-5-bed"
  | "in-room-6-1"
  | "in-room-6-2"
  | "in-room-7-1"
  | "in-room-7-2"
  | "in-room-8-bed"

export type WayPoints = { [WayPointId]: { number } }

local WayPoints: WayPoints = {
  ["corridor-junction"] = { -267, -62 },
  ["right-room-pair-1"] = { -203, -62 },
  ["right-room-pair-2"] = { -132, -62 },
  ["left-room-pair"] = { -405, -62 },

  -- right-room-pair-1: first room
  ["in-room-1-1"] = { -203, -110 },
  ["in-room-1-2"] = { -182, -110 },
  ["in-room-1-bed"] = { -182, -97 },

  -- right-room-pair-1: second room
  ["in-room-2-1"] = { -203, -8 },
  ["in-room-2-2"] = { -184, -8 },
  ["in-room-2-bed"] = { -184, -24 },

  -- right-room-pair-2: third room
  ["in-room-3-1"] = { -132, -112 },
  ["in-room-3-2"] = { -108, -112 },
  ["in-room-3-bed"] = { -108, -97 },

  -- right-room-pair-2: fourth room
  ["in-room-4-1"] = { -132, -9 },
  ["in-room-4-2"] = { -113, -9 },
  ["in-room-4-bed"] = { -113, -25 },

  -- far-right-room: fifth room
  ["in-room-5-1"] = { -84, -62 },
  ["in-room-5-2"] = { -84, -79 },
  ["in-room-5-3"] = { -65, -79 },
  ["in-room-5-bed"] = { -65, -60 },

  -- left-room-pair: sixth room
  ["in-room-6-1"] = { -405, -29 },
  ["in-room-6-2"] = { -439, -29 },
  -- { ... } sixth room is missing a bed

  -- left-room-pair: seventh room
  ["in-room-7-1"] = { -405, -90 },
  ["in-room-7-2"] = { -339, -90 },
  -- { ... } seventh room is missing a bed

  -- far-left-room: eighth room (operating room)
  ["in-room-8-bed"] = { -510, -60 },
}

export type RoomId =
  | "bed-1"
  | "bed-2"
  | "bed-3"
  | "bed-4"
  | "bed-5"
  | "bed-6"
  | "bed-7"
  | "operation-room"

local Rooms: { RoomId } = {
  "bed-1",
  "bed-2",
  "bed-3",
  "bed-4",
  "bed-5",
  "bed-6",
  "bed-7",
  "operation-room",
}

local WayPointMap: { [RoomId]: { WayPointId } } = {
  ["bed-1"] = {
    "corridor-junction",
    "right-room-pair-1",
    "in-room-1-1",
    "in-room-1-2",
    "in-room-1-bed",
  },
  ["bed-2"] = {
    "corridor-junction",
    "right-room-pair-1",
    "in-room-2-1",
    "in-room-2-2",
    "in-room-2-bed",
  },
  ["bed-3"] = {
    "corridor-junction",
    "right-room-pair-2",
    "in-room-3-1",
    "in-room-3-2",
    "in-room-3-bed",
  },
  ["bed-4"] = {
    "corridor-junction",
    "right-room-pair-2",
    "in-room-4-1",
    "in-room-4-2",
    "in-room-4-bed",
  },
  ["bed-5"] = {
    "corridor-junction",
    "right-room-pair-2",
    "in-room-5-1",
    "in-room-5-2",
    "in-room-5-3",
    "in-room-5-bed",
  },
  ["bed-6"] = {
    "corridor-junction",
    "left-room-pair",
    "in-room-6-1",
    "in-room-6-2",
  },
  ["bed-7"] = {
    "corridor-junction",
    "left-room-pair",
    "in-room-7-1",
    "in-room-7-2",
  },
  ["operation-room"] = {
    "corridor-junction",
    "left-room-pair",
    "in-room-8-bed",
  },
}

Nav.WayPoints = WayPoints
Nav.Rooms = Rooms
Nav.WayPointMap = WayPointMap

return Nav
