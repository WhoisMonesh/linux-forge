```bash
grep -n 'LEGACY_PROBE_CMD_sc008' /opt/scripts/healthcheck/omega.sh
sed -i 's|LEGACY_PROBE_CMD_sc008|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/omega.sh
chmod +x /opt/scripts/healthcheck/omega.sh
ls -l /opt/scripts/healthcheck/omega.sh && head -n 25 /opt/scripts/healthcheck/omega.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/omega.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
