```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/flow.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: flow-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
