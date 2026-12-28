```bash
grep -n 'LEGACY_PROBE_CMD_sc024' /opt/scripts/healthcheck/ember.sh
sed -i 's|LEGACY_PROBE_CMD_sc024|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/ember.sh
chmod +x /opt/scripts/healthcheck/ember.sh
ls -l /opt/scripts/healthcheck/ember.sh && head -n 25 /opt/scripts/healthcheck/ember.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/ember.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
