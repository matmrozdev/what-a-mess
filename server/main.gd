extends SceneTree

const MovementServerScript = preload("res://server/features/movement/movement_server.gd")

var server: MovementServer

func _initialize() -> void:
	server = MovementServerScript.new()
	var port := int(OS.get_environment("CO_ZA_SZPONT_PORT"))
	if port <= 0:
		port = 8080
	server.port = port
	var accounts := _configured_accounts()
	if accounts.is_empty():
		push_warning("No account allowlist configured; local development mode accepts unauthenticated handshakes")
	else:
		server.configure_accounts(accounts)
	root.add_child(server)
	print("Co za szpont server listening on port %d" % port)

func _configured_accounts() -> Dictionary:
	var configured := OS.get_environment("CO_ZA_SZPONT_ACCOUNTS")
	var accounts := {}
	for entry in configured.split(",", false):
		var pair := entry.split(":", false, 1)
		if pair.size() == 2 and not pair[0].is_empty() and not pair[1].is_empty():
			accounts[pair[0]] = pair[1]
	return accounts
