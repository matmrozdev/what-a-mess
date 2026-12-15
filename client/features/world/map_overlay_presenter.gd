extends RefCounted
class_name MapOverlayPresenter

const MAX_MARKERS := 8

static func snapshot_from_message(message: Dictionary, fallback := {}) -> Dictionary:
	var landmarks: Array = message.get("landmarks", fallback.get("landmarks", [])) if message.get("landmarks", fallback.get("landmarks", [])) is Array else []
	var visible: Array[Dictionary] = []
	for landmark in landmarks:
		if landmark is Dictionary and bool(landmark.get("discovered", landmark.get("known", false))):
			visible.append(landmark.duplicate(true))
	visible = visible.slice(0, MAX_MARKERS)
	return {
		"title": str(message.get("title", fallback.get("title", "Forest map"))),
		"landmarks": visible,
		"objective_name": str(message.get("objective_name", fallback.get("objective_name", "")))
	}

static func format_overlay(snapshot: Dictionary) -> String:
	var lines: Array[String] = [str(snapshot.get("title", "Forest map"))]
	var objective_name := str(snapshot.get("objective_name", ""))
	if not objective_name.is_empty():
		lines.append("Objective: %s" % objective_name)
	var landmarks: Array = snapshot.get("landmarks", [])
	if landmarks.is_empty():
		lines.append("No discovered landmarks")
		return "\n".join(lines)
	for landmark in landmarks:
		lines.append("• %s" % str(landmark.get("name", landmark.get("id", "Landmark"))))
	return "\n".join(lines)
