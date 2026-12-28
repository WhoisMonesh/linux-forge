#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/fin.rego
# OPA / Gatekeeper Policy (fin.rego | se037)
# Environment: production | Owner: security-platform
package legacy_se037
default allow = false
allow {
  input.role == "fin-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se037"
}
EOF
