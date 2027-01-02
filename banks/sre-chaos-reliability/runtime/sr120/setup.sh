#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/log.js
// Production JS/k6/Node script: log.js (k6-performance-script-log-k6 / sr120)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 67, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
