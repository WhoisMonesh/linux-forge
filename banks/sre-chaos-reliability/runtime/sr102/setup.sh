#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/form.js
// Production JS/k6/Node script: form.js (k6-performance-script-form-k / sr102)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 49, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
