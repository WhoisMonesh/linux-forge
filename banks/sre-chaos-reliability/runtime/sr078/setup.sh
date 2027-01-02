#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/calc.js
// Production JS/k6/Node script: calc.js (k6-performance-script-calc-k / sr078)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 25, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
