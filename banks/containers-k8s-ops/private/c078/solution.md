```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/horizontalpodautoscaler-api-hpa.yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: api-hpa
  namespace: prod
EOF
```
