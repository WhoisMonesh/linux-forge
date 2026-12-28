#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/ha.rego
# OPA / Gatekeeper Policy (ha.rego | se047)
# Environment: production | Owner: security-platform
package legacy_se047
default allow = false
allow {
  input.role == "ha-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se047"
}
EOF
