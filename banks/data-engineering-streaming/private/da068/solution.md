```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-arch.sh
#!/usr/bin/env bash
echo spark-submit --name arch-job /opt/jobs/arch.py
EOF
chmod +x /opt/data/spark/run-arch.sh
```
