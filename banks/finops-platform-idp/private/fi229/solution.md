```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/git.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-git
spec:
  limits:
    cpu: "100"
EOF
```
