#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/mesh.js
// Production JS/k6/Node script: mesh.js (k6-performance-script-mesh-k / sr123)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 70, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
