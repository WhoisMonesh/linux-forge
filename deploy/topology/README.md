# Multi-Node Production Topology (`deploy/topology`)

A real 4-container Linux lab mesh running locally via Docker / OrbStack / Podman:

- **`lb-01`** (`nginx:1.27-alpine`, `127.0.0.1:18080 -> 80`) — reverse proxy + `/healthz`
- **`web-01`** (`httpd:2.4-alpine`, port `80`) — Apache VirtualHost backend
- **`db-01`** (`postgres:16-alpine`, port `5432`) — PostgreSQL `appdb` seeded with `health_checks`
- **`ansible-ctrl`** (`ubuntu:24.04`) — mounted `/workspace/ansible` (`inventory.ini`, `ansible.cfg`, `site.yml`)

## Usage

```bash
./lf topology-up       # start the 4-node mesh
./lf topology-status   # inspect container health & endpoints
./lf topology-down     # tear down containers, networks & orphans
```

## Example Troubleshooting Drills
1. Stop `web-01` (`docker stop lf-topo-web-01`) and diagnose the `502 Bad Gateway` at `http://127.0.0.1:18080/`.
2. Query `health_checks` inside `db-01` (`docker exec lf-topo-db-01 psql -U postgres -d appdb -c "SELECT * FROM health_checks;"`).
3. Verify reverse proxy headers (`curl -i http://127.0.0.1:18080/healthz`).
