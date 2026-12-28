```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/calc.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: calc-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
