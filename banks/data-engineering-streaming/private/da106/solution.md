```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-gql.sh
#!/usr/bin/env bash
echo spark-submit --name gql-job /opt/jobs/gql.py
EOF
chmod +x /opt/data/spark/run-gql.sh
```
