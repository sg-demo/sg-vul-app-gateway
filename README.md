# sg-vul-app-gateway

Gateway: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-platform`
- Version: 2.5.0
- Release branch: `release/2.4`

## Build

```
docker build -t gateway .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.
