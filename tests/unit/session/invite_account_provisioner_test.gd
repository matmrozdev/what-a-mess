extends TestCase

const ProvisionerScript = preload("res://server/features/session/invite_account_provisioner.gd")

func run() -> Array[String]:
	var parsed := ProvisionerScript.parse_entries("friend-1:local-token,friend_2:another-token", "test")
	expect_true(parsed["valid"], "valid invite entries are accepted")
	expect_equal(parsed["accounts"]["friend-1"], "local-token", "token is mapped to account")

	var duplicate := ProvisionerScript.parse_entries("friend-1:local-token,friend-1:other-token", "test")
	expect_true(not duplicate["valid"], "duplicate account IDs are rejected")
	var malformed := ProvisionerScript.parse_entries("friend 1:local-token", "test")
	expect_true(not malformed["valid"], "unsafe account IDs are rejected")
	var short_token := ProvisionerScript.parse_entries("friend-1:short", "test")
	expect_true(not short_token["valid"], "short invite tokens are rejected")

	var seed := ProvisionerScript.parse_seed_text("# local accounts\nfriend-1:local-token\n\nfriend-2:another-token\n")
	expect_true(seed["valid"], "seed files support comments and blank lines")
	expect_equal(seed["accounts"].size(), 2, "seed file returns both accounts")
	return failures
