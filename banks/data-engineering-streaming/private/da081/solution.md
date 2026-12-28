```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-cert.sh
#!/usr/bin/env bash
echo spark-submit --name cert-job /opt/jobs/cert.py
EOF
chmod +x /opt/data/spark/run-cert.sh
```
