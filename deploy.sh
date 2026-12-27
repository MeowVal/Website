#!/bin/bash
set -euo pipefail

cd /home/catkatny/website

export PATH="/home/catkatny/nodevenv/nodeapp/22/bin:$PATH"

NPM=/home/catkatny/nodevenv/nodeapp/22/bin/npm
DEPLOYPATH=/home/catkatny/public_html/
STAGE=/home/catkatny/.deploy-tmp

"$NPM" install --include=dev 2>&1 | tee npm-install.log
"$NPM" run build 2>&1 | tee npm-build.log

mkdir -p "$STAGE"
rsync -av dist/ "$STAGE/" 2>&1 | tee deploy-stage.log
rsync -av --delete "$STAGE/" "$DEPLOYPATH" 2>&1 | tee deploy.log
rm -rf "$STAGE"