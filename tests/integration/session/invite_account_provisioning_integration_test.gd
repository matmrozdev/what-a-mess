extends TestCase

const ProvisionerScript = preload("res://server/features/session/invite_account_provisioner.gd")
const HandshakeServiceScript = preload("res://server/features/network/handshake_service.gd")
const ProtocolScript = preload("res://shared/features/network/protocol.gd")

func run() -> Array[String]:
	var result := ProvisionerScript.from_environment({
		"CO_ZA_SZPONT_ACCOUNTS": "friend-1:local-token,friend-2:another-token"
	})
	expect_true(result["valid"], "environment provisioning is accepted")
	var service := HandshakeServiceScript.new(1, result["accounts"])
	var accepted := service.handle_hello(ProtocolScript.build_hello("web", "request-1", "friend-1", "local-token"))
	expect_true(accepted["accepted"], "provisioned friend can authenticate")
	var rejected := service.handle_hello(ProtocolScript.build_hello("web", "request-2", "stranger", "local-token"))
	expect_true(not rejected["accepted"], "non-provisioned account cannot authenticate")
	return failures
