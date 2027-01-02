#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/fw.js
// Production JS/k6/Node script: fw.js (k6-performance-script-fw-k6 / sr103)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 50, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
