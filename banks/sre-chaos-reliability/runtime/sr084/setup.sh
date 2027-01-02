#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/cli.js
// Production JS/k6/Node script: cli.js (k6-performance-script-cli-k6 / sr084)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 31, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
