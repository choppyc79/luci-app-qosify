#!/bin/sh
# Runs inside the OpenWrt SDK container: build luci-app-qosify, sign the index
# and copy bin/packages to /out. The package is copied into package/ and its
# dependencies are runtime only (EXTRA_DEPENDS), so no feeds are needed.
# Env: FORMAT (apk|ipk), KEY (private signing key, PEM for apk, usign for ipk).
# Mounts: /pkgsrc (the package, read-only), /out (writable).

set -eu

cd /builder

# Some SDK images only ship setup.sh, which downloads and unpacks the SDK.
[ ! -f setup.sh ] || bash setup.sh

[ -n "${KEY:-}" ] || { echo "KEY is empty: add the signing secret" >&2; exit 1; }

case "$FORMAT" in
apk)
	# A secret pasted on one line loses its PEM line breaks; rebuild them.
	label=$(printf '%s' "$KEY" | sed -n 's/.*-----BEGIN \([A-Z ]*\)-----.*/\1/p' | head -n 1)
	body=$(printf '%s' "$KEY" | sed 's/-----[A-Z ]*-----//g' | tr -d ' \r\n')
	{
		printf -- '-----BEGIN %s-----\n' "$label"
		printf '%s\n' "$body" | fold -w 64
		printf -- '-----END %s-----\n' "$label"
	} > private-key.pem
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

cp -R /pkgsrc package/luci-app-qosify

id
pwd
ls -la

make defconfig
make package/luci-app-qosify/compile V=s
make package/index V=s

mkdir -p /out
cp -R bin/packages /out/
