```bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/job.yaml
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: job-scale
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
```
