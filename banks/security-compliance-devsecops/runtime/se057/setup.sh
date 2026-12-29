#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/kiosk.rego
# OPA / Gatekeeper Policy (kiosk.rego | se057)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "kiosk-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se057"
}
EOF
