```bash
mkdir -p /opt/data/spark
cat <<'EOF' > /opt/data/spark/run-git.sh
#!/usr/bin/env bash
echo spark-submit --name git-job /opt/jobs/git.py
EOF
chmod +x /opt/data/spark/run-git.sh
```
