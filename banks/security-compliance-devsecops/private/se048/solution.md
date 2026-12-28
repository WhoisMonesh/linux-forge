```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/hook.rego
package hook.authz
default allow = false
allow {
  input.role == "hook-admin"
}
EOF
```
