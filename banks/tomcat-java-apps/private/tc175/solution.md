```bash
mkdir -p /opt/tomcat-metrics/conf
cat <<'EOF' > /opt/tomcat-metrics/conf/context.xml
<Context>
  <Resource name="jdbc/metricsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/metrics" />
</Context>
EOF
```
