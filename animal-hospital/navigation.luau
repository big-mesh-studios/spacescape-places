local WAY_POINTS: { { id: string, atXZ: { number }, } } = {
  { id = "corridor-junction", atXZ = { -267, -62, }, },
  { id = "right-room-pair-1", atXZ = { -203, -62, }, },
  { id = "right-room-pair-2", atXZ = { -132, -62, }, },
  { id = "left-room-pair",    atXZ = { -405, -62, }, },
  -- right-room-pair-1: first room
  { id = "in-room-1-1", atXZ = { -203, -110, }, },
  { id = "in-room-1-2", atXZ = { -182, -110, }, },
  { id = "in-room-1-bed", atXZ = { -182, -97, }, },
  -- right-room-pair-1: second room
  { id = "in-room-2-1", atXZ = { -203, -8, }, },
  { id = "in-room-2-2", atXZ = { -184, -8, }, },
  { id = "in-room-2-bed", atXZ = { -184, -24, }, },
  -- right-room-pair-2: third room
  { id = "in-room-3-1", atXZ = { -132. -112, }, },
  { id = "in-room-3-2", atXZ = { -108, -112, }, },
  { id = "in-room-3-bed", atXZ = { -108, -97, }, },
  -- right-room-pair-2: fourth room
  { id = "in-room-4-1", atXZ = { -132, -9, }, },
  { id = "in-room-4-2", atXZ = { -113, -9, }, },
  { id = "in-room-4-bed", atXZ = { -113, -25, }, },
  -- far-right-room: fifth room
  { id = "in-room-5-1", atXZ = { -84, -62, }, },
  { id = "in-room-5-2", atXZ = { -84, -79, }, },
  { id = "in-room-5-3", atXZ = { -65, -79, }, },
  { id = "in-room-5-bed", atXZ = { -65, -60,  }, },
  -- left-room-pair: sixth room
  { id = "in-room-6-1", atXZ = { -405, -29, }, },
  { id = "in-room-6-2", atXZ = { -439, -29, }, },
  -- { ... } sixth room is missing a bed
  -- left-room-pair: seventh room
  { id = "in-room-7-1", atXZ = { -405, -90, }, },
  { id = "in-room-7-1", atXZ = { -339, -90, }, },
  -- { ... } seventh room is missing a bed
  -- far-left-room: eighth room (operating room)
  { id = "in-room-8-bed", atXZ = { -510, -60, }, },
}
