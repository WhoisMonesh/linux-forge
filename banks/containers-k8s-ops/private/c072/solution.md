```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/cronjob-nightly-bkp.yaml
apiVersion: batch/v1
kind: CronJob
metadata:
  name: nightly-bkp
  namespace: prod
EOF
```
