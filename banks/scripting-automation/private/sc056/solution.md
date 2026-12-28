```bash
grep -n 'LEGACY_PROBE_CMD_sc056' /opt/scripts/healthcheck/onyx.sh
sed -i 's|LEGACY_PROBE_CMD_sc056|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/onyx.sh
chmod +x /opt/scripts/healthcheck/onyx.sh
ls -l /opt/scripts/healthcheck/onyx.sh && head -n 25 /opt/scripts/healthcheck/onyx.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/onyx.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
