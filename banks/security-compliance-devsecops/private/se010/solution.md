```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/batch.rego
package batch.authz
default allow = false
allow {
  input.role == "batch-admin"
}
EOF
```
