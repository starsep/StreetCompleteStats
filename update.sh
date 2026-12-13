#!/usr/bin/env bash
date=$(/bin/date '+%Y%m%d')
# FORGEJO_DEPLOY_KEY: base64 encoded private SSH deploy key with write access to this repo
key_file=$(mktemp)
echo "$FORGEJO_DEPLOY_KEY" | base64 -d >"$key_file"
chmod 600 "$key_file"
export GIT_SSH_COMMAND="ssh -i $key_file -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new"
git clone "ssh://git@$FORGEJO_HOST/starsep/StreetCompleteStats.git" --depth 1 output --branch generated
java -jar StreetCompleteStats-all.jar
cd output || exit 1
git config user.name "StreetCompleteStats Bot"
git config user.email "<>"
git add *
git commit -m "Update $date"
# pushing to generated triggers .forgejo/workflows/deploy.yml (sync to Bunny S3)
git push origin generated
