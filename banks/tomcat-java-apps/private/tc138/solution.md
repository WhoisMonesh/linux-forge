```bash
mkdir -p /opt/tomcat-crm/conf
cat <<'EOF' > /opt/tomcat-crm/conf/context.xml
<Context>
  <Resource name="jdbc/crmDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/crm" />
</Context>
EOF
```
