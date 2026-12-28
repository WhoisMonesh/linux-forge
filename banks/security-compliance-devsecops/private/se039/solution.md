```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/flow.rego
package flow.authz
default allow = false
allow {
  input.role == "flow-admin"
}
EOF
```
