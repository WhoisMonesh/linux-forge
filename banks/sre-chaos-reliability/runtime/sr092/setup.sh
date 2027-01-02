#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/docs.js
// Production JS/k6/Node script: docs.js (k6-performance-script-docs-k / sr092)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 39, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
