```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/mesh.rego
package mesh.authz
default allow = false
allow {
  input.role == "mesh-admin"
}
EOF
```
