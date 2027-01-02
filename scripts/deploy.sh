#!/bin/sh
# args: account container build client_id
set -eu
export HOME=/root
command -v az >/dev/null || curl -sL https://aka.ms/InstallAzureCLIDeb | bash
ACC=$1; CON=$2; BUILD=$3; CID=$4
BASE=/var/www/parcelpoint; ZIP=parcelpoint-$BUILD.zip
az login --identity --client-id "$CID" >/dev/null
TMP=$(mktemp -d); cd "$TMP"
for f in "$ZIP" "$BUILD.sha256"; do
  az storage blob download --auth-mode login --account-name "$ACC" -c "$CON" -n "$f" -f "$f" >/dev/null
done
sha256sum -c "$BUILD.sha256"
mkdir -p "$BASE/releases/$BUILD"
unzip -oq "$ZIP" -d "$BASE/releases/$BUILD"
chmod -R a+rX "$BASE"
PREV=$(readlink "$BASE/current" || true)
switch() { ln -sfn "$1" "$BASE/next" && mv -T "$BASE/next" "$BASE/current"; }
switch "$BASE/releases/$BUILD"
sed -i "s#root /var/www/html;#root $BASE/current;#" /etc/nginx/sites-available/default
smoke() {
  nginx -t && systemctl reload nginx && sleep 2 &&
  curl -fsS http://127.0.0.1/ >/dev/null &&
  curl -fsS http://127.0.0.1/health.json &&
  curl -fsS http://127.0.0.1/version.json | grep "$BUILD" &&
  (cd "$BASE/current" && find . -type f | while read -r p; do
    curl -fsS "http://127.0.0.1/${p#./}" >/dev/null || exit 1; done)
}
if smoke; then echo DEPLOY_OK
else
  [ -n "$PREV" ] && switch "$PREV" && systemctl reload nginx && echo ROLLED_BACK
  echo DEPLOY_FAILED; exit 1
fi
