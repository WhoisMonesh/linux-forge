```bash
grep -n 'LEGACY_DRIFT_TC116' /opt/tomcat-mobile/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC116|-Xmx2304m|g' /opt/tomcat-mobile/bin/setenv.sh
chmod +x /opt/tomcat-mobile/bin/setenv.sh
ls -l /opt/tomcat-mobile/bin/setenv.sh && head -n 25 /opt/tomcat-mobile/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-mobile/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
