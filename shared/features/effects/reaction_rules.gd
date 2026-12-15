extends RefCounted
class_name ReactionRules

const REACTIONS := {
	"fire+gas": "explosion",
	"fire+lightning": "overload",
	"ice+impact": "shatter"
}

static func reaction_for(first_element: String, second_element: String) -> String:
	var key_a := "%s+%s" % [first_element, second_element]
	var key_b := "%s+%s" % [second_element, first_element]
	return REACTIONS.get(key_a, REACTIONS.get(key_b, ""))

