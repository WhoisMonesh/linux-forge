#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/boot.rego
# OPA / Gatekeeper Policy (boot.rego | se013)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "boot-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se013"
}
EOF
