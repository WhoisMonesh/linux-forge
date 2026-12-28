```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/grpc.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: grpc-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
