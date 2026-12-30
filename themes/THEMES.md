# ys

[`ys`](ys/ys.theme.sh) is the default and only bundled theme. It uses standard terminal colors and requires no special fonts.

```text
# ys @ laptop in ~/project on git:main o .venv [21:47:42]
$
```

The prompt shows the full working directory, with `~` for your home directory. It highlights the root username in black on yellow. For Git, Mercurial and Subversion, a green `o` marks a clean working tree and a red `x` marks changes. A failed command adds its exit code after the time.

Set `OSH_THEME="ys"` in `~/.bashrc` before loading Oh My Bash. Optional settings include the following.

| Setting | Effect |
| --- | --- |
| `SCM_CHECK=false` | Hide repository information. |
| `SCM_GIT_IGNORE_UNTRACKED=true` | Ignore untracked files when checking Git status. |
| `OMB_PROMPT_SHOW_PYTHON_VENV=false` | Hide the active Python virtual environment. |
