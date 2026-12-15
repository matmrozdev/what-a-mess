extends RefCounted
class_name RequirementRules

static func meets_requirements(stats: Dictionary, requirements: Dictionary) -> bool:
	for stat_name in requirements:
		if float(stats.get(stat_name, 0.0)) < float(requirements[stat_name]):
			return false
	return true

