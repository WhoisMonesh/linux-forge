```bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/inv.yaml
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  name: enforce-inv
spec:
  validationFailureAction: Enforce
EOF
```
