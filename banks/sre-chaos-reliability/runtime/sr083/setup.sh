#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/ci.js
// Production JS/k6/Node script: ci.js (k6-performance-script-ci-k6 / sr083)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 30, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
