extends TestCase

const NetworkProtocolScript = preload("res://shared/features/network/protocol.gd")

func run() -> Array[String]:
	var hello := NetworkProtocolScript.build_hello("0.1.1", "request-1")
	var encoded := NetworkProtocolScript.encode(hello)
	var decoded := NetworkProtocolScript.decode(encoded)

	expect_equal(decoded["type"], NetworkProtocolScript.MESSAGE_HELLO, "hello message type")
	expect_equal(decoded["protocol_version"], 1, "hello protocol version")
	expect_equal(decoded["request_id"], "request-1", "hello request id")
	expect_true(NetworkProtocolScript.is_supported_message(decoded), "hello is supported")
	expect_equal(NetworkProtocolScript.decode("not-json"), {}, "invalid JSON is rejected")
	return failures

