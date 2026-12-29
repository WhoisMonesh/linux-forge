#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cdn.rego
# OPA / Gatekeeper Policy (cdn.rego | se018)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "cdn-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se018"
}
EOF
