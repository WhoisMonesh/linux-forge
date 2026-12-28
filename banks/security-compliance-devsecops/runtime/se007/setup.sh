#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/auth.rego
# OPA / Gatekeeper Policy (auth.rego | se007)
# Environment: production | Owner: security-platform
package legacy_se007
default allow = false
allow {
  input.role == "auth-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se007"
}
EOF
