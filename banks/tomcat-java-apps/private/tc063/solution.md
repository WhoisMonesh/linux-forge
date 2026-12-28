```bash
grep -n 'LEGACY_DRIFT_TC063' /opt/tomcat-analytics/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC063|-Xmx1024m|g' /opt/tomcat-analytics/bin/setenv.sh
chmod +x /opt/tomcat-analytics/bin/setenv.sh
ls -l /opt/tomcat-analytics/bin/setenv.sh && head -n 25 /opt/tomcat-analytics/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-analytics/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
