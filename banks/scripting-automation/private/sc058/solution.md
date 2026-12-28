```bash
grep -n 'LEGACY_PROBE_CMD_sc058' /opt/scripts/healthcheck/origin.sh
sed -i 's|LEGACY_PROBE_CMD_sc058|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/origin.sh
chmod +x /opt/scripts/healthcheck/origin.sh
ls -l /opt/scripts/healthcheck/origin.sh && head -n 25 /opt/scripts/healthcheck/origin.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/origin.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
