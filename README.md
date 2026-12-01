# sg-vul-app-gateway

Gateway: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-platform`
- Version: 2.5.0

## Build

```
docker build -t gateway .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.

## Operations

Helm values live in `deploy/values.yaml`. Page `team-platform` for incidents.
