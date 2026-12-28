```bash
mkdir -p /opt/tomcat-audit/conf
cat <<'EOF' > /opt/tomcat-audit/conf/context.xml
<Context>
  <Resource name="jdbc/auditDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/audit" />
</Context>
EOF
```
