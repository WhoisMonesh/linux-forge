```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/auth.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: auth-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
