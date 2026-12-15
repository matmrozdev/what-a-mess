extends RefCounted
class_name StatResolver

static func resolve(base: Dictionary, flat_bonus: Dictionary, percent_bonus: Dictionary) -> Dictionary:
	var keys := {}
	for key in base:
		keys[key] = true
	for key in flat_bonus:
		keys[key] = true
	for key in percent_bonus:
		keys[key] = true

	var result := {}
	for key in keys:
		var base_value := float(base.get(key, 0.0))
		var flat_value := float(flat_bonus.get(key, 0.0))
		var percent_value := float(percent_bonus.get(key, 0.0))
		result[key] = (base_value + flat_value) * (1.0 + percent_value / 100.0)
	return result

