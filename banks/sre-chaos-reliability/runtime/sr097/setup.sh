#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/fed.js
// Production JS/k6/Node script: fed.js (k6-performance-script-fed-k6 / sr097)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 44, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
