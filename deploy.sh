#!/bin/bash
set -euo pipefail

cd /home/catkatny/website

export PATH="/home/catkatny/nodevenv/nodeapp/22/bin:$PATH"
{
    echo "=== Deployment environment ==="
    date
    id
    pwd
    echo "PATH=$PATH"
    echo "NODE_OPTIONS=${NODE_OPTIONS:-unset}"
    echo "HOME=$HOME"
    command -v node || true
    command -v npm || true
    node --version || true
    npm --version || true
    cat /proc/self/cgroup
    cat /proc/self/limits
} > /home/catkatny/deploy-environment.log 2>&1
NPM=/home/catkatny/nodevenv/nodeapp/22/bin/npm
DEPLOYPATH=/home/catkatny/public_html/
STAGE=/home/catkatny/.deploy-tmp

"$NPM" ci --include=dev 2>&1 | tee npm-install.log
"$NPM" run build 2>&1 | tee npm-build.log

mkdir -p "$STAGE"
rsync -av dist/ "$STAGE/" 2>&1 | tee deploy-stage.log
rsync -av --delete "$STAGE/" "$DEPLOYPATH" 2>&1 | tee deploy.log
rm -rf "$STAGE"