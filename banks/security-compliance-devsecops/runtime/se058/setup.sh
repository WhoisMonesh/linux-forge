#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/log.rego
# OPA / Gatekeeper Policy (log.rego | se058)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "log-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se058"
}
EOF
