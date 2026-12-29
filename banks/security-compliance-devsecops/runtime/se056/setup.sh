#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/key.rego
# OPA / Gatekeeper Policy (key.rego | se056)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "key-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se056"
}
EOF
