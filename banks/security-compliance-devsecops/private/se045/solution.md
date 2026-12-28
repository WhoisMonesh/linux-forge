```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/grpc.rego
package grpc.authz
default allow = false
allow {
  input.role == "grpc-admin"
}
EOF
```
