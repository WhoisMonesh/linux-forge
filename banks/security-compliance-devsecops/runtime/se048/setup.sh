#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/hook.rego
# OPA / Gatekeeper Policy (hook.rego | se048)
# Environment: production | Owner: security-platform
package legacy_se048
default allow = false
allow {
  input.role == "hook-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se048"
}
EOF
