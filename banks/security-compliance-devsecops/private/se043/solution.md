```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/git.rego
package git.authz
default allow = false
allow {
  input.role == "git-admin"
}
EOF
```
