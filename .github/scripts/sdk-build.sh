#!/bin/sh
# Runs inside the OpenWrt SDK container: build luci-app-qosify, sign the index
# and copy bin/packages to /out. The package is mounted at package/ and its
# dependencies are runtime only (EXTRA_DEPENDS), so no feeds are needed.
# Env: FORMAT (apk|ipk), KEY (private signing key, PEM for apk, usign for ipk).

set -eu

cd /builder

case "$FORMAT" in
apk)
	printf '%s\n' "$KEY" > private-key.pem
	openssl ec -in private-key.pem -pubout -out public-key.pem
	;;
ipk)
	printf '%s\n' "$KEY" > key-build
	;;
*)
	echo "unknown FORMAT: $FORMAT" >&2
	exit 1
	;;
esac

make defconfig
make package/luci-app-qosify/compile V=s
make package/index V=s

mkdir -p /out
cp -R bin/packages /out/
