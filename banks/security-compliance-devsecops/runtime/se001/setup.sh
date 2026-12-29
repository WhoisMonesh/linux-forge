#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/acct.rego
# OPA / Gatekeeper Policy (acct.rego | se001)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "acct-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se001"
}
EOF
