```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/job.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-job
spec:
  limits:
    cpu: "100"
EOF
```
