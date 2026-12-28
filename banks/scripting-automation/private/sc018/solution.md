```bash
grep -n 'LEGACY_PROBE_CMD_sc018' /opt/scripts/healthcheck/comet.sh
sed -i 's|LEGACY_PROBE_CMD_sc018|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/comet.sh
chmod +x /opt/scripts/healthcheck/comet.sh
ls -l /opt/scripts/healthcheck/comet.sh && head -n 25 /opt/scripts/healthcheck/comet.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/comet.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
