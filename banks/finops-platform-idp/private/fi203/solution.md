```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cart.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-cart
spec:
  limits:
    cpu: "100"
EOF
```
