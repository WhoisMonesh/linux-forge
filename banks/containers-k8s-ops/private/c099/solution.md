```bash
mkdir -p /opt/helm/canary-chart
cat <<'EOF' > /opt/helm/canary-chart/Chart.yaml
apiVersion: v2
name: canary-chart
version: 1.0.0
appVersion: "1.0.0"
EOF
```
