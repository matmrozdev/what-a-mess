# Continuous integration

The repository validation workflow runs two layers of checks:

- static checks verify required project files, shell-script syntax, whitespace errors, and accidental secret or generated files;
- the Godot job installs the pinned Godot 4.8 editor and Web export templates, runs `./scripts/test.sh`, and creates the Web export through `./scripts/export_web.sh`.

Run the same checks locally with:

```text
./scripts/ci_validate.sh --godot
```

Use `./scripts/ci_validate.sh --static` when Godot or the export templates are unavailable. Runtime WebSocket/browser smoke tests remain separate because they require local sockets and a browser environment.
