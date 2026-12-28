```bash
mkdir -p /opt/tomcat-analytics/conf
cat <<'EOF' > /opt/tomcat-analytics/conf/context.xml
<Context>
  <Resource name="jdbc/analyticsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/analytics" />
</Context>
EOF
```
