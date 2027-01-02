#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/git.js
// Production JS/k6/Node script: git.js (k6-performance-script-git-k6 / sr105)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 52, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
