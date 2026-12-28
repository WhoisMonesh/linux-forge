```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/chat.rego
package chat.authz
default allow = false
allow {
  input.role == "chat-admin"
}
EOF
```
