#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/core.js
// Production JS/k6/Node script: core.js (k6-performance-script-core-k / sr086)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 33, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
