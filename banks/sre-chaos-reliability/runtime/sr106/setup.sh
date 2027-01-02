#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/gql.js
// Production JS/k6/Node script: gql.js (k6-performance-script-gql-k6 / sr106)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 53, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
