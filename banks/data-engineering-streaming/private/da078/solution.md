```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-calc.sh
#!/usr/bin/env bash
echo spark-submit --name calc-job /opt/jobs/calc.py
EOF
chmod +x /opt/data/spark/run-calc.sh
```
