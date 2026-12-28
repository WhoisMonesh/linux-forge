```bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/hr.yaml
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  name: enforce-hr
spec:
  validationFailureAction: Enforce
EOF
```
