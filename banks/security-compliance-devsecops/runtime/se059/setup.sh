#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/mail.rego
# OPA / Gatekeeper Policy (mail.rego | se059)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "mail-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se059"
}
EOF
