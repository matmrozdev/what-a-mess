extends RefCounted
class_name DeterministicRng

static func roll_int(seed_value: int, sequence_index: int, minimum: int, maximum: int) -> int:
	if minimum >= maximum:
		return minimum
	var generator := RandomNumberGenerator.new()
	generator.seed = seed_value + sequence_index * 1103515245
	return generator.randi_range(minimum, maximum)

static func roll_float(seed_value: int, sequence_index: int) -> float:
	var generator := RandomNumberGenerator.new()
	generator.seed = seed_value + sequence_index * 1103515245
	return generator.randf()

