#!/bin/sh
set -eu
here=$(cd "$(dirname "$0")" && pwd)
prefix=${PREFIX:-$HOME/.local/bin}
mkdir -p "$prefix"
install -m 755 "$here/herdr-tidy" "$prefix/herdr-tidy"
install -m 755 "$here/herdr" "$prefix/herdr"
echo "installed herdr-tidy and the herdr wrapper into $prefix"
case ":$PATH:" in
  *":$prefix:"*) ;;
  *) echo "add this to your shell profile: export PATH=\"$prefix:\$PATH\"" ;;
esac
echo "run 'command -v herdr' and confirm it prints $prefix/herdr"
