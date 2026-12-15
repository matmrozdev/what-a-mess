extends TestCase

func run() -> Array[String]:
	var script := FileAccess.get_file_as_string("res://scripts/mvp_release_repro_check.sh")
	expect_true(script.contains("--exclude=.git"), "repro check excludes source repository metadata")
	expect_true(script.contains("tar -C \"${PROJECT_ROOT}\""), "repro check snapshots the current working tree")
	expect_true(script.contains("mktemp -d"), "repro check isolates its temporary project")
	expect_true(script.contains("XDG_DATA_HOME"), "repro check isolates Godot user data")
	expect_true(script.contains("mvp_release_check.sh"), "repro check delegates to the existing release gate")
	expect_true(script.contains("git -C \"${SNAPSHOT_ROOT}\" init"), "repro check gives static validation a disposable git repository")
	expect_true(script.contains("The project snapshot intentionally excludes"), "repro check documents external pinned Godot executable")
	expect_true(script.contains("GODOT_BIN=\"$(cd"), "repro check normalizes a relative Godot executable path")
	return failures
