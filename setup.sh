#!/bin/bash
#
# Usage:
#   git clone git@github.com:shotasenga/.dotfiles.git
#   bash ./.dotfiles/install.sh

set -ex

DOT_DIR=$(realpath $(dirname "${BASH_SOURCE[0]}"))

case $(uname -s) in
    Darwin)
        bash "$DOT_DIR/macos.sh" "$@"
        ;;
    *)
        echo Unknown system
        uname -s
        exit 1
        ;;
esac

git -C "$DOT_DIR" config --local core.hooksPath .githooks
