#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/grpc.rego
# OPA / Gatekeeper Policy (grpc.rego | se045)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "grpc-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se045"
}
EOF
