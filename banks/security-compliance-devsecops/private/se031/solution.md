```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/edge.rego
package edge.authz
default allow = false
allow {
  input.role == "edge-admin"
}
EOF
```
