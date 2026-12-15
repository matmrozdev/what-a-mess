extends RefCounted
class_name TestCase

var failures: Array[String] = []

func expect_true(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func expect_equal(actual: Variant, expected: Variant, message: String) -> void:
	if actual != expected:
		failures.append("%s (actual=%s expected=%s)" % [message, actual, expected])

func expect_approx(actual: float, expected: float, message: String, tolerance := 0.0001) -> void:
	if not is_equal_approx(actual, expected) or absf(actual - expected) > tolerance:
		failures.append("%s (actual=%s expected=%s)" % [message, actual, expected])

