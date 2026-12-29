#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/chat.rego
# OPA / Gatekeeper Policy (chat.rego | se020)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "chat-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se020"
}
EOF
