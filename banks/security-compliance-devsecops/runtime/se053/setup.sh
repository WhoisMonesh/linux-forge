#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/ing.rego
# OPA / Gatekeeper Policy (ing.rego | se053)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "ing-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se053"
}
EOF
