# herdr-tidy

Open [Herdr](https://herdr.dev) with only the spaces and tabs you touched in the last two days.

Herdr restores every saved space when its server starts, and resumes the agent in every pane that reported a session. Open it after a week away and every abandoned project comes back with its agent running. `herdr-tidy` trims the saved session first, so only recent work returns.

## Install

```sh
git clone https://github.com/kamalbuilds/herdr-tidy
cd herdr-tidy
./install.sh
```

This installs two files into `~/.local/bin` (override with `PREFIX=/some/bin`):

- `herdr-tidy`, the CLI
- `herdr`, a wrapper that must resolve before the real binary in `PATH`

If the install directory is not already in `PATH`, the script prints the line to add. Check the order with `command -v herdr`: it should print the wrapper path, not `/opt/homebrew/bin/herdr`.

Requires Python 3.9 or newer and Herdr 0.9 or newer.

## Use

```sh
herdr                        # cold start: trim stale, then launch
herdr-tidy list              # what stays and what drops, per space and tab
herdr-tidy trim --dry-run    # preview the drop list
herdr-tidy days 1            # change the window (default 2 days)
herdr-tidy pin near          # never drop this space
herdr-tidy unpin near
herdr-tidy prune             # close stale spaces while a server is running
```

Any argument is passed straight through to the real binary, so `herdr tab list`, `herdr --session work` and `herdr update` behave normally.

## How activity is measured

For every pane working directory:

- the newest non-hidden file modification time, two levels deep
- the newest git commit time

A tab survives when any of its panes is inside the window. A space survives when any tab survives. Pinned spaces always survive. If every space is stale, the most recent one is kept so a launch never lands on an empty session.

Directories such as `~/Desktop`, `~/Documents` and `~/Projects` are treated as containers: only files directly inside them count, so editing one project does not mark every tab pointed at the parent folder as active.

## Safety

- Only `session.json` is edited, with a timestamped backup written next to it.
- The wrapper never trims while a Herdr server is running, so live panes and agents are untouched.
- Arguments always pass through; trimming only happens for a bare `herdr` on a cold start.

## Limits

- Activity is filesystem and git based. An agent conversation that writes no files does not register.
- Work done inside a git worktree registers on the worktree path, not the main checkout.

## License

MIT
