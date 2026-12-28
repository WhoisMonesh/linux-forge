```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/ha.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: ha-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
