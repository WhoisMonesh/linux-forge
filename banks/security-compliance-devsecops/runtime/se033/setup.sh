#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/evt.rego
# OPA / Gatekeeper Policy (evt.rego | se033)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "evt-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se033"
}
EOF
