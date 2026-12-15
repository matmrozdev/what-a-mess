extends RefCounted
class_name InviteAccountProvisioner

const ACCOUNT_ID_PATTERN := "^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$"
const MIN_TOKEN_LENGTH := 8
const MAX_TOKEN_LENGTH := 256

static func from_environment(environment: Dictionary = {}) -> Dictionary:
	var configured := str(environment.get("CO_ZA_SZPONT_ACCOUNTS", OS.get_environment("CO_ZA_SZPONT_ACCOUNTS")))
	var account_file := str(environment.get("CO_ZA_SZPONT_ACCOUNT_FILE", OS.get_environment("CO_ZA_SZPONT_ACCOUNT_FILE")))
	var result := parse_entries(configured, "CO_ZA_SZPONT_ACCOUNTS")
	if not result["valid"]:
		return result
	if not account_file.is_empty():
		if not FileAccess.file_exists(account_file):
			return _invalid(["account seed file does not exist"])
		var file := FileAccess.open(account_file, FileAccess.READ)
		if file == null:
			return _invalid(["account seed file could not be opened"])
		var file_result := parse_seed_text(file.get_as_text())
		if not file_result["valid"]:
			return file_result
		for account_id in file_result["accounts"]:
			if result["accounts"].has(account_id):
				return _invalid(["duplicate account id across environment and seed file"])
			result["accounts"][account_id] = file_result["accounts"][account_id]
	return result

static func parse_seed_text(contents: String) -> Dictionary:
	var entries: Array[String] = []
	for raw_line in contents.split("\n"):
		var line := raw_line.strip_edges()
		if line.is_empty() or line.begins_with("#"):
			continue
		entries.append(line)
	return parse_entries(",".join(entries), "account seed file")

static func parse_entries(raw: String, source: String) -> Dictionary:
	var accounts := {}
	var errors: Array[String] = []
	for raw_entry in raw.split(",", false):
		var entry := raw_entry.strip_edges()
		if entry.is_empty():
			errors.append("%s contains an empty entry" % source)
			continue
		var pair := entry.split(":", false, 1)
		if pair.size() != 2:
			errors.append("%s entry must use account_id:invite_token" % source)
			continue
		var account_id := pair[0].strip_edges()
		var token := pair[1].strip_edges()
		if not _valid_account_id(account_id):
			errors.append("invalid account id in %s" % source)
			continue
		if token.length() < MIN_TOKEN_LENGTH or token.length() > MAX_TOKEN_LENGTH or token != pair[1]:
			errors.append("invalid invite token in %s" % source)
			continue
		if accounts.has(account_id):
			errors.append("duplicate account id in %s" % source)
			continue
		accounts[account_id] = token
	return {"valid": errors.is_empty(), "accounts": accounts, "errors": errors}

static func _valid_account_id(account_id: String) -> bool:
	var regex := RegEx.new()
	regex.compile(ACCOUNT_ID_PATTERN)
	return regex.search(account_id) != null

static func _invalid(errors: Array[String]) -> Dictionary:
	return {"valid": false, "accounts": {}, "errors": errors}
