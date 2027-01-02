#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/flag.js
// Production JS/k6/Node script: flag.js (k6-performance-script-flag-k / sr100)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 47, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
