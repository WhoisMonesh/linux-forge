```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-mesh.sh
#!/usr/bin/env bash
echo spark-submit --name mesh-job /opt/jobs/mesh.py
EOF
chmod +x /opt/data/spark/run-mesh.sh
```
