```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-geo.sh
#!/usr/bin/env bash
echo spark-submit --name geo-job /opt/jobs/geo.py
EOF
chmod +x /opt/data/spark/run-geo.sh
```
