#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/ing.js
// Production JS/k6/Node script: ing.js (k6-performance-script-ing-k6 / sr115)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 62, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
