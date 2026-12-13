[StreetComplete](https://github.com/streetcomplete/StreetComplete) Stats.
Hosted at https://starsep.com/StreetCompleteStats

Inspired by https://streetcompleteness.haukauntrie.de

# Docker
```
docker build -t streetcompletestats .
docker run --rm \
    -v "$(pwd)/data:/app/data" \
    --env FORGEJO_USERNAME=example \
    --env FORGEJO_TOKEN=12345 \
    --env FORGEJO_HOST=git.example.com \
    --env TZ=Europe/Warsaw \
    -t streetcompletestats
```

