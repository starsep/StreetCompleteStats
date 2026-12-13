#!/usr/bin/env bash
date=$(/bin/date '+%Y%m%d')
git clone "https://$FORGEJO_USERNAME:$FORGEJO_TOKEN@$FORGEJO_HOST/starsep/StreetCompleteStats.git" --depth 1 output --branch generated
java -jar StreetCompleteStats-all.jar
cd output || exit 1
git config user.name "StreetCompleteStats Bot"
git config user.email "<>"
git add *
git commit -m "Update $date"
# pushing to generated triggers .forgejo/workflows/deploy.yml (sync to Bunny S3)
git push origin generated
