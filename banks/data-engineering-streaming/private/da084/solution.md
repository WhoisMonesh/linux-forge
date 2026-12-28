```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cli.sh
#!/usr/bin/env bash
echo spark-submit --name cli-job /opt/jobs/cli.py
EOF
chmod +x /opt/data/spark/run-cli.sh
```
