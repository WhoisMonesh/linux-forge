```bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/acct.js
import http from 'k6/http';
export const options = { vus: 10, duration: '30s' };
export default function () { http.get('http://localhost/acct'); }
EOF
```
