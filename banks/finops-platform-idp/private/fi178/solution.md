```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/inv.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: inv-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
