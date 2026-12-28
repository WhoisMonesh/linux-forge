```bash
grep -n 'LEGACY_DRIFT_TC108' /opt/tomcat-legal/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC108|-Xmx2304m|g' /opt/tomcat-legal/bin/setenv.sh
chmod +x /opt/tomcat-legal/bin/setenv.sh
ls -l /opt/tomcat-legal/bin/setenv.sh && head -n 25 /opt/tomcat-legal/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-legal/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
