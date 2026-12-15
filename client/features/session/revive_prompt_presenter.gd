extends RefCounted
class_name RevivePromptPresenter

static func prompt(local_state: String, tokens: int, downed_teammates: int) -> String:
	var safe_tokens := maxi(tokens, 0)
	if local_state == "downed":
		if safe_tokens > 0:
			return "Downed — solo revive is in progress"
		return "Downed — no revive tokens remain"
	if downed_teammates > 0:
		if safe_tokens > 0:
			return "R revive teammate (%d token%s)" % [safe_tokens, "" if safe_tokens == 1 else "s"]
		return "Teammate down — no revive tokens remain"
	return "WASD move  |  Auto attack nearest enemy  |  Tab upgrades"
