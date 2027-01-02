#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/file.js
// Production JS/k6/Node script: file.js (k6-performance-script-file-k / sr098)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 45, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
