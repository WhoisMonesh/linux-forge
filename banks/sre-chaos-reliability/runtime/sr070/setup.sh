#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/auto.js
// Production JS/k6/Node script: auto.js (k6-performance-script-auto-k / sr070)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 17, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
