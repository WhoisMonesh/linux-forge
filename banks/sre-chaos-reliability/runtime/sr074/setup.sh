#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/blob.js
// Production JS/k6/Node script: blob.js (k6-performance-script-blob-k / sr074)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 21, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
