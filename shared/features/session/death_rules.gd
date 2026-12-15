extends RefCounted
class_name DeathRules

const STATE_ALIVE := "alive"
const STATE_DOWNED := "downed"
const STATE_SPECTATING := "spectating"
const DOWNED_DURATION_SECONDS := 20.0

static func should_enter_spectator(downed_at: float, now: float) -> bool:
	return now >= downed_at + DOWNED_DURATION_SECONDS

