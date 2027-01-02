#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/exp.js
// Production JS/k6/Node script: exp.js (k6-performance-script-exp-k6 / sr096)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 43, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
