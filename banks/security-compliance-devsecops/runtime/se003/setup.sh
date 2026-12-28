#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/alert.rego
# OPA / Gatekeeper Policy (alert.rego | se003)
# Environment: production | Owner: security-platform
package legacy_se003
default allow = false
allow {
  input.role == "alert-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se003"
}
EOF
