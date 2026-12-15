extends RefCounted
class_name PersistenceService

const SCHEMA_VERSION := 1
const DEFAULT_STORAGE_PATH := "user://co_za_szpont_state.json"

var storage_path: String

func _init(path := DEFAULT_STORAGE_PATH) -> void:
	storage_path = path

func save_account_snapshot(account_id: String, payload: Dictionary) -> bool:
	return _save_snapshot("accounts", account_id, payload)

func load_account_snapshot(account_id: String) -> Dictionary:
	return _load_snapshot("accounts", account_id)

func save_session_snapshot(session_id: String, payload: Dictionary) -> bool:
	return _save_snapshot("sessions", session_id, payload)

func load_session_snapshot(session_id: String) -> Dictionary:
	return _load_snapshot("sessions", session_id)

func delete_account_snapshot(account_id: String) -> bool:
	return _delete_snapshot("accounts", account_id)

func delete_session_snapshot(session_id: String) -> bool:
	return _delete_snapshot("sessions", session_id)

func _save_snapshot(bucket_name: String, snapshot_id: String, payload: Dictionary) -> bool:
	if not _valid_namespace(bucket_name) or not _valid_id(snapshot_id):
		return false
	var store := _read_store()
	if not store["valid"]:
		return false
	var data: Dictionary = store["data"]
	var bucket: Dictionary = data[bucket_name]
	bucket[snapshot_id] = payload.duplicate(true)
	data[bucket_name] = bucket
	return _write_store(data)

func _load_snapshot(bucket_name: String, snapshot_id: String) -> Dictionary:
	if not _valid_namespace(bucket_name) or not _valid_id(snapshot_id):
		return {}
	var store := _read_store()
	if not store["valid"]:
		return {}
	var bucket: Dictionary = store["data"][bucket_name]
	if not bucket.has(snapshot_id):
		return {}
	return bucket[snapshot_id].duplicate(true)

func _delete_snapshot(bucket_name: String, snapshot_id: String) -> bool:
	if not _valid_namespace(bucket_name) or not _valid_id(snapshot_id):
		return false
	var store := _read_store()
	if not store["valid"]:
		return false
	var data: Dictionary = store["data"]
	var bucket: Dictionary = data[bucket_name]
	if not bucket.has(snapshot_id):
		return false
	bucket.erase(snapshot_id)
	data[bucket_name] = bucket
	return _write_store(data)

func _read_store() -> Dictionary:
	if not FileAccess.file_exists(storage_path):
		return {"valid": true, "data": _empty_store()}
	var file := FileAccess.open(storage_path, FileAccess.READ)
	if file == null:
		return {"valid": false, "data": {}}
	var parser := JSON.new()
	var parse_error := parser.parse(file.get_as_text())
	file.close()
	if parse_error != OK:
		return {"valid": false, "data": {}}
	var parsed: Variant = parser.data
	if not (parsed is Dictionary) or int(parsed.get("schema_version", -1)) != SCHEMA_VERSION:
		return {"valid": false, "data": {}}
	if not (parsed.get("accounts", {}) is Dictionary) or not (parsed.get("sessions", {}) is Dictionary):
		return {"valid": false, "data": {}}
	return {"valid": true, "data": {
		"accounts": parsed["accounts"].duplicate(true),
		"sessions": parsed["sessions"].duplicate(true)
	}}

func _write_store(data: Dictionary) -> bool:
	var payload := {
		"schema_version": SCHEMA_VERSION,
		"accounts": data.get("accounts", {}).duplicate(true),
		"sessions": data.get("sessions", {}).duplicate(true)
	}
	var temporary_path := storage_path + ".tmp"
	var file := FileAccess.open(temporary_path, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify(payload))
	file.close()
	if FileAccess.file_exists(storage_path):
		DirAccess.remove_absolute(storage_path)
	return DirAccess.rename_absolute(temporary_path, storage_path) == OK

func _empty_store() -> Dictionary:
	return {"accounts": {}, "sessions": {}}

func _valid_namespace(bucket_name: String) -> bool:
	return bucket_name == "accounts" or bucket_name == "sessions"

func _valid_id(snapshot_id: String) -> bool:
	return not snapshot_id.is_empty() and not snapshot_id.contains("/") and not snapshot_id.contains("\\") and snapshot_id != "." and snapshot_id != ".."
