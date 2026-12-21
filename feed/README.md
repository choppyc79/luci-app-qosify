# Package feed signing keys

The `Package feed` workflow builds `luci-app-qosify` and publishes signed apk and opkg feeds to
the `gh-pages` branch. Public keys go in this folder. Private keys go in repository secrets
and never in git. `index.html` is the feed page, published at the root of `gh-pages`.
Each publish replaces `gh-pages` with a single commit, so old packages do not build up there.

## One-time setup

Generate the keys on any machine (Linux, or the router itself):

```sh
# apk (25.12 and snapshots): EC key, public half is what users trust
openssl ecparam -name prime256v1 -genkey -noout -out qosify-feed-apk.pem
openssl ec -in qosify-feed-apk.pem -pubout -out feed/keys/qosify-feed-apk.pem

# opkg (24.10 and older): usign key, install the usign package for the tool
usign -G -s qosify-feed-usign.sec -p feed/keys/qosify-feed-usign.pub -c "luci-app-qosify feed"
```

Then:

1. Add the contents of `qosify-feed-apk.pem` as the secret `APK_SIGNING_KEY`
   and `qosify-feed-usign.sec` as the secret `USIGN_SECRET_KEY`
   (Settings, Secrets and variables, Actions).
2. Commit the two public files in `feed/keys/`.
3. Settings, Pages: source "Deploy from a branch", branch `gh-pages`, folder `/`.

Without the signing key for a format the workflow skips that build and publishes nothing.
