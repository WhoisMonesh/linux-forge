```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/fed.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: fed-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
