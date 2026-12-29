```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/env-guard.sh
sed -i 's|deprecated_sre_opt|set -euo pipefail|g' /usr/local/bin/env-guard.sh
chmod +x /usr/local/bin/env-guard.sh
ls -l /usr/local/bin/env-guard.sh && head -n 25 /usr/local/bin/env-guard.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/env-guard.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
