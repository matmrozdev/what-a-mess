# Continuous integration

The repository validation workflow runs two layers of checks:

- static checks verify required project files, shell-script syntax, whitespace errors, and accidental secret or generated files;
- the Godot job installs the pinned Godot 4.8 editor and Web export templates, runs `./scripts/test.sh`, and creates the Web export through `./scripts/export_web.sh`.

Run the same checks locally with:

```text
./scripts/ci_validate.sh --godot
```

Use `./scripts/ci_validate.sh --static` when Godot or the export templates are unavailable. Runtime WebSocket/browser smoke tests remain separate because they require local sockets and a browser environment.

For read-only local prerequisite diagnostics, run:

```text
./scripts/local_dev_diagnostics.sh
```

It checks the Godot 4.8 executable, project/export/test files, discoverable Web templates, and whether the configured WebSocket/HTTP ports are already listening. Missing templates are reported as a non-blocking warning because the pinned Godot binary may provide export capability without a separately discoverable template directory.

The repository test wrapper also isolates Godot's `user://` data and logs under a temporary directory for the lifetime of the command, then removes that directory. Direct invocations such as `godot --headless --path . --script res://tests/test_runner.gd` do not receive this isolation and use Godot's normal user-data location.

For a read-only prerequisite report that never installs dependencies or changes project, Git, Godot user, or build state, run:

```text
./scripts/local_dev_diagnostics.sh
```

The diagnostics report the pinned Godot executable/version, expected export-template directory, required repository files, and whether the development TCP port is listening. Missing export templates or an unavailable `ss` command are warnings; missing required tools/files or Godot are failures.

For a reproducible local release check that leaves the working tree, build output, and Godot user data untouched, run:

```text
./scripts/mvp_release_repro_check.sh
```

The wrapper copies the current working tree (excluding repository metadata, tools, and build output) into a temporary directory, creates a disposable Git metadata layer for repository checks, isolates HOME/XDG directories, and delegates to the existing `mvp_release_check.sh` gate. It requires the pinned Godot binary and leaves uncommitted changes untouched; the local `.godot` script-class cache is copied only into the disposable snapshot.
