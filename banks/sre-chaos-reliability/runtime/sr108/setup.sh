#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/gw.js
// Production JS/k6/Node script: gw.js (k6-performance-script-gw-k6 / sr108)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 55, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
