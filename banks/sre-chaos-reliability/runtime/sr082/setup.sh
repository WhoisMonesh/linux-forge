#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/chat.js
// Production JS/k6/Node script: chat.js (k6-performance-script-chat-k / sr082)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 29, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
