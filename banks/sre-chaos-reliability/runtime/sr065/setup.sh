#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/alert.js
// Production JS/k6/Node script: alert.js (k6-performance-script-alert- / sr065)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 12, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
