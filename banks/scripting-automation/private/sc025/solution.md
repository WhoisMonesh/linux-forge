```bash
grep -n 'LEGACY_PROBE_CMD_sc025' /opt/scripts/healthcheck/falcon.sh
sed -i 's|LEGACY_PROBE_CMD_sc025|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/falcon.sh
chmod +x /opt/scripts/healthcheck/falcon.sh
ls -l /opt/scripts/healthcheck/falcon.sh && head -n 25 /opt/scripts/healthcheck/falcon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/falcon.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
