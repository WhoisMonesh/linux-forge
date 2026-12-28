```bash
grep -n 'LEGACY_PROBE_CMD_sc044' /opt/scripts/healthcheck/lens.sh
sed -i 's|LEGACY_PROBE_CMD_sc044|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/lens.sh
chmod +x /opt/scripts/healthcheck/lens.sh
ls -l /opt/scripts/healthcheck/lens.sh && head -n 25 /opt/scripts/healthcheck/lens.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/lens.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
