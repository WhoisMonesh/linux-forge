#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/cms.js
// Production JS/k6/Node script: cms.js (k6-performance-script-cms-k6 / sr085)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 32, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
