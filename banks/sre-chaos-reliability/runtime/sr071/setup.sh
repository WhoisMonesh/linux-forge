#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/bak.js
// Production JS/k6/Node script: bak.js (k6-performance-script-bak-k6 / sr071)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 18, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
