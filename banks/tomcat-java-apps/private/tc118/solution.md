```bash
grep -n 'LEGACY_DRIFT_TC118' /opt/tomcat-oauth/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC118|-Xmx768m|g' /opt/tomcat-oauth/bin/setenv.sh
chmod +x /opt/tomcat-oauth/bin/setenv.sh
ls -l /opt/tomcat-oauth/bin/setenv.sh && head -n 25 /opt/tomcat-oauth/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-oauth/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
