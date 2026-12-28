```bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/core.js
import http from 'k6/http';
export const options = { vus: 33, duration: '30s' };
export default function () { http.get('http://localhost/core'); }
EOF
```
