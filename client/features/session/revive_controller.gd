extends Node
class_name ReviveController

const NetworkProtocolScript = preload("res://shared/features/network/protocol.gd")
const RevivePromptPresenterScript = preload("res://client/features/session/revive_prompt_presenter.gd")

var network_transport: WebSocketClientTransport
var downed_accounts: Dictionary = {}
var local_state := "alive"
var local_tokens := 0
var _help_label: Label
var _binding := false

func _ready() -> void:
	_bind_transport.call_deferred()

func _bind_transport() -> void:
	if _binding or network_transport != null:
		return
	_binding = true
	await get_tree().process_frame
	network_transport = get_tree().root.find_child("WebSocketClientTransport", true, false) as WebSocketClientTransport
	if network_transport == null:
		_binding = false
		_bind_transport.call_deferred()
		return
	network_transport.message_received.connect(_on_message_received)
	_help_label = get_parent().get_node_or_null("HUD/Help") as Label
	_binding = false

func _unhandled_input(event: InputEvent) -> void:
	if network_transport == null or not event is InputEventKey:
		return
	var key_event := event as InputEventKey
	if not key_event.pressed or key_event.echo or key_event.keycode != KEY_R:
		return
	for account_id in downed_accounts.keys():
		if str(account_id) == network_transport.local_account_id:
			continue
		network_transport.send_revive_intent(str(account_id))
		break

func _on_message_received(message: Dictionary) -> void:
	if message.get("type", "") != NetworkProtocolScript.MESSAGE_PLAYER_STATE:
		return
	var account_id := str(message.get("account_id", ""))
	if account_id.is_empty():
		return
	if network_transport != null and account_id == network_transport.local_account_id:
		local_state = str(message.get("state", local_state))
		local_tokens = int(message.get("tokens", local_tokens))
	if str(message.get("state", "")) == "downed":
		downed_accounts[account_id] = true
	else:
		downed_accounts.erase(account_id)
	_update_help()

func _update_help() -> void:
	if _help_label == null:
		return
	var downed_teammates := 0
	if network_transport != null:
		for account_id in downed_accounts:
			if str(account_id) != network_transport.local_account_id:
				downed_teammates += 1
	_help_label.text = RevivePromptPresenterScript.prompt(local_state, local_tokens, downed_teammates)
