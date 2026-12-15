extends TestCase

const Presenter = preload("res://client/features/session/connection_state_presenter.gd")

func run() -> Array[String]:
	var loading := Presenter.describe("loading")
	expect_equal(loading["title"], "Loading", "loading state has a clear title")
	expect_true(loading["is_blocking"] and not loading["can_retry"], "loading state does not offer a premature retry")

	var reconnecting := Presenter.describe("reconnecting")
	expect_equal(reconnecting["action"], "Retry now", "reconnecting state exposes recovery action")
	expect_true(reconnecting["can_retry"], "reconnecting state is recoverable")

	var empty := Presenter.describe("empty", {"message": "No teammates are online."})
	expect_true(empty["message"].contains("No teammates"), "empty state preserves safe contextual copy")
	expect_equal(empty["action"], "Refresh", "empty state offers refresh")

	var error := Presenter.describe("server-error", {"reason": "Request timed out"})
	expect_true(error["id"] == Presenter.STATE_ERROR and error["message"].contains("timed out") and error["can_retry"], "server error keeps recovery feedback")
	expect_equal(Presenter.describe("unknown")["id"], Presenter.STATE_READY, "unknown state falls back to ready")

	var unavailable := Presenter.describe("unavailable")
	expect_true(unavailable["is_blocking"] and not unavailable["can_retry"], "unavailable state avoids a misleading retry")
	return failures
