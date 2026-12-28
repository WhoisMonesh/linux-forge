```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/networkpolicy-deny-all.yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: deny-all
  namespace: prod
EOF
```
