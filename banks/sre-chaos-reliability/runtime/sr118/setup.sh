#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/key.js
// Production JS/k6/Node script: key.js (k6-performance-script-key-k6 / sr118)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 65, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
