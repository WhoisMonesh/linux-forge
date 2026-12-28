```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/map.rego
package map.authz
default allow = false
allow {
  input.role == "map-admin"
}
EOF
```
