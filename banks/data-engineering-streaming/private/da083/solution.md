```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-ci.sh
#!/usr/bin/env bash
echo spark-submit --name ci-job /opt/jobs/ci.py
EOF
chmod +x /opt/data/spark/run-ci.sh
```
