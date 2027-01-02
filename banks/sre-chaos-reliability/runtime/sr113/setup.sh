#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/idx.js
// Production JS/k6/Node script: idx.js (k6-performance-script-idx-k6 / sr113)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 60, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
