```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/poddisruptionbudget-api-pdb.yaml
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: api-pdb
  namespace: prod
EOF
```
