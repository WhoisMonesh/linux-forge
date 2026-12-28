```bash
grep -n 'LEGACY_PROBE_CMD_sc015' /opt/scripts/healthcheck/cipher.sh
sed -i 's|LEGACY_PROBE_CMD_sc015|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/cipher.sh
chmod +x /opt/scripts/healthcheck/cipher.sh
ls -l /opt/scripts/healthcheck/cipher.sh && head -n 25 /opt/scripts/healthcheck/cipher.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/cipher.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
