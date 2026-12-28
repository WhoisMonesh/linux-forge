```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/ci.rego
package ci.authz
default allow = false
allow {
  input.role == "ci-admin"
}
EOF
```
