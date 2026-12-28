```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/data.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: data-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
