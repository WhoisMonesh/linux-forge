#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/flag.rego
# OPA / Gatekeeper Policy (flag.rego | se038)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "flag-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se038"
}
EOF
