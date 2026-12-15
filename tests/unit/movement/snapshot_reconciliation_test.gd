extends TestCase

const SnapshotReconciliationScript = preload("res://client/features/movement/snapshot_reconciliation.gd")

func run() -> Array[String]:
	var reconciliation = SnapshotReconciliationScript.new(4.0)
	expect_true(reconciliation.apply_snapshot(10, Vector3(0.0, 0.0, 0.0)), "first snapshot initializes the render position")
	expect_true(reconciliation.apply_snapshot(11, Vector3(10.0, 0.0, 0.0)), "newer snapshot updates the target")
	expect_true(not reconciliation.apply_snapshot(10, Vector3(-10.0, 0.0, 0.0)), "stale snapshot is rejected")
	expect_equal(reconciliation.advance(0.25), Vector3(10.0, 0.0, 0.0), "smoothing reaches target at a full blend")

	reconciliation.mark_disconnected()
	expect_true(not reconciliation.apply_snapshot(12, Vector3(20.0, 0.0, 0.0)), "disconnected client ignores snapshots")
	expect_true(reconciliation.reconcile_after_reconnect(12, Vector3(3.0, 0.0, 4.0)), "reconnect accepts a current authoritative snapshot")
	expect_equal(reconciliation.current_position, Vector3(3.0, 0.0, 4.0), "reconnect hard-reconciles the render position")
	expect_true(not reconciliation.reconcile_after_reconnect(11, Vector3.ZERO), "older reconnect snapshot is rejected")
	expect_approx(reconciliation.distance_from_server(), 0.0, "reconciled position has no correction error")
	return failures
