```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cli.rego
package cli.authz
default allow = false
allow {
  input.role == "cli-admin"
}
EOF
```
