#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cron.rego
# OPA / Gatekeeper Policy (cron.rego | se026)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "cron-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se026"
}
EOF
