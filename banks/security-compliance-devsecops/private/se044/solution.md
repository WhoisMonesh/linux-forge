```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/gql.rego
package gql.authz
default allow = false
allow {
  input.role == "gql-admin"
}
EOF
```
