#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/mesh.rego
# OPA / Gatekeeper Policy (mesh.rego | se061)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "mesh-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se061"
}
EOF
