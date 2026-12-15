extends TestCase

const ConnectionBootstrapScript = preload("res://client/features/network/connection_bootstrap.gd")
const HandshakeServiceScript = preload("res://server/features/network/handshake_service.gd")
const NetworkProtocolScript = preload("res://shared/features/network/protocol.gd")

func run() -> Array[String]:
	var client := ConnectionBootstrapScript.new("0.1.1")
	var server := HandshakeServiceScript.new()
	var accepted := server.handle_hello(client.create_hello("request-42"))
	var authenticated_server := HandshakeServiceScript.new(1, {"friend-1": "token-1"})
	var authenticated := authenticated_server.handle_hello(client.create_hello("request-auth", "friend-1", "token-1"))
	var invalid_credentials := authenticated_server.handle_hello(client.create_hello("request-bad", "stranger", "wrong"))
	var rejected := server.handle_hello({
		"type": NetworkProtocolScript.MESSAGE_HELLO,
		"protocol_version": 999,
		"client_version": "0.1.1",
		"request_id": "request-43"
	})

	expect_true(accepted["accepted"], "compatible client is accepted")
	expect_equal(accepted["request_id"], "request-42", "accepted request id is preserved")
	expect_true(authenticated["accepted"], "allowlisted credentials are accepted")
	expect_true(not invalid_credentials["accepted"], "invalid credentials are rejected")
	expect_equal(invalid_credentials["reason"], "invalid_credentials", "invalid credentials reason")
	expect_true(not rejected["accepted"], "incompatible protocol is rejected")
	expect_equal(rejected["reason"], "unsupported_protocol", "incompatible protocol reason")
	return failures
