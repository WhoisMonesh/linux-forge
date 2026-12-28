#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/meta.rego
# OPA / Gatekeeper Policy (meta.rego | se062)
# Environment: production | Owner: security-platform
package legacy_se062
default allow = false
allow {
  input.role == "meta-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se062"
}
EOF
