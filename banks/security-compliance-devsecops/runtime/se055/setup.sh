#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/job.rego
# OPA / Gatekeeper Policy (job.rego | se055)
# Environment: production | Owner: security-platform
package legacy_se055
default allow = false
allow {
  input.role == "job-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se055"
}
EOF
