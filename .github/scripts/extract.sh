#!/bin/sh
# Extract the app files embedded in qosify-luci.sh into a staging directory,
# the same way the package Makefile does, so they can be linted.
# Usage: extract.sh <outdir>

set -eu

out=${1:?usage: extract.sh <outdir>}
mkdir -p "$out"
out=$(cd "$out" && pwd)

# shellcheck disable=SC1091
. ./qosify-luci.sh >/dev/null

MENU_DIR=$out/usr/share/luci/menu.d
ACL_DIR=$out/usr/share/rpcd/acl.d
RPC_DIR=$out/usr/share/rpcd/ucode
VIEW_DIR=$out/www/luci-static/resources/view/qosify
STATUS_DIR=$out/www/luci-static/resources/view/status/include
TPL_DIR=$out/usr/share/qosify-luci

install_templates >/dev/null
install_menu >/dev/null
install_acl >/dev/null
install_rpc >/dev/null
install_zip >/dev/null
install_view >/dev/null
install_status >/dev/null
