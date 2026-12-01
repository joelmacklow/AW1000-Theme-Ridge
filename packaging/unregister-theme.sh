#!/bin/sh

set -eu

[ -z "${IPKG_INSTROOT:-}" ] || exit 0

if [ "$(uci -q get luci.main.mediaurlbase || true)" = /luci-static/ridge ]; then
	fallback="$(uci -q get luci.themes.NoobWrt || true)"
	uci set "luci.main.mediaurlbase=${fallback:-/luci-static/bootstrap}"
fi

uci -q delete luci.themes.Ridge || true
uci commit luci
