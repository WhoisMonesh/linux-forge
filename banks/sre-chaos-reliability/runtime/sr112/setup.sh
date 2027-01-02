#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/iam.js
// Production JS/k6/Node script: iam.js (k6-performance-script-iam-k6 / sr112)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 59, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
