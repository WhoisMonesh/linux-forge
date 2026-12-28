```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/iam.rego
package iam.authz
default allow = false
allow {
  input.role == "iam-admin"
}
EOF
```
