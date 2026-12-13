[StreetComplete](https://github.com/streetcomplete/StreetComplete) Stats.
Hosted at https://starsep.com/StreetCompleteStats

Inspired by https://streetcompleteness.haukauntrie.de

# Docker
```
docker build -t streetcompletestats .
docker run --rm \
    -v "$(pwd)/data:/app/data" \
    --env FORGEJO_HOST=git.example.com:22 \
    --env FORGEJO_DEPLOY_KEY="$(base64 -w0 deploy_key)" \
    --env TZ=Europe/Warsaw \
    -t streetcompletestats
```

