# Loki setup notes

## How I started the stack
    docker compose -f monitoring/docker-compose.yaml up -d
Versions: Loki 3.3.2, Promtail 3.3.2, Grafana 11.4.0 (pinned in docker-compose.yaml).

## Labels applied (promtail-config.yaml)
- job: fixed value "docker"
- container: Docker container name
- stream: stdout or stderr
- service: Compose service name, or the Nomad task name parsed from the container name
- nomad_alloc_id: allocation UUID parsed from the Nomad container name

## LogQL queries I ran
    {service="nginx"}
    {service="nginx"} |= " 404 "
    {container=~"nginx.*"} != " 200 "

## Results
PASTE a few real log lines here, and say what you did to generate them (curl on the missing paths).

![Grafana Explore showing the 404 query](../docs/screenshots/loki-explore-404.png)

## Problems and fixes
- PROBLEM: ...  FIX: ...
