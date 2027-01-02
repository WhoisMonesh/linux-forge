#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/acct.js
// Production JS/k6/Node script: acct.js (k6-performance-script-acct-k / sr063)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 10, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
