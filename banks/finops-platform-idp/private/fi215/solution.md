```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/dns.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-dns
spec:
  limits:
    cpu: "100"
EOF
```
