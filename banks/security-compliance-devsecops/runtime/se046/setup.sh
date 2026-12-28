#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/gw.rego
# OPA / Gatekeeper Policy (gw.rego | se046)
# Environment: production | Owner: security-platform
package legacy_se046
default allow = false
allow {
  input.role == "gw-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se046"
}
EOF
