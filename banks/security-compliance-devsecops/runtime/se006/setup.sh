#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/arch.rego
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# OPA / Gatekeeper Policy (arch.rego | se006)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "arch-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se006"
}
EOF
