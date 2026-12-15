extends SceneTree

const MovementServerScript = preload("res://server/features/movement/movement_server.gd")
const InviteAccountProvisionerScript = preload("res://server/features/session/invite_account_provisioner.gd")

var server: MovementServer

func _initialize() -> void:
	server = MovementServerScript.new()
	var port := int(OS.get_environment("CO_ZA_SZPONT_PORT"))
	if port <= 0:
		port = 8080
	server.port = port
	var persistence_path := OS.get_environment("CO_ZA_SZPONT_PERSISTENCE_PATH")
	if not persistence_path.is_empty():
		server.configure_persistence(persistence_path)
	var account_result: Dictionary = InviteAccountProvisionerScript.from_environment()
	if not account_result["valid"]:
		push_error("Invalid invite-account configuration: %s" % "; ".join(account_result["errors"]))
		quit(1)
	var accounts: Dictionary = account_result["accounts"]
	if accounts.is_empty():
		push_warning("No account allowlist configured; local development mode accepts unauthenticated handshakes")
	else:
		server.configure_accounts(accounts)
	root.add_child(server)
	print("Co za szpont server listening on port %d" % port)
