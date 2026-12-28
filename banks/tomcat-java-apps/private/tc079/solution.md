```bash
grep -n 'LEGACY_DRIFT_TC079' /opt/tomcat-dashboard/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC079|-Xmx1024m|g' /opt/tomcat-dashboard/bin/setenv.sh
chmod +x /opt/tomcat-dashboard/bin/setenv.sh
ls -l /opt/tomcat-dashboard/bin/setenv.sh && head -n 25 /opt/tomcat-dashboard/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-dashboard/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
