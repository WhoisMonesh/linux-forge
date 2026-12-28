```bash
mkdir -p /opt/data/dbt/models
cat <<'EOF' > /opt/data/dbt/models/mesh.sql
{{ config(materialized='table') }}
SELECT * FROM raw.mesh_events;
EOF
```
