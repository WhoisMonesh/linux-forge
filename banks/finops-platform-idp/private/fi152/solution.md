```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/db.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: db-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
