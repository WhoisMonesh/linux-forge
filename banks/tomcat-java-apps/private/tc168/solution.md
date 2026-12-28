```bash
mkdir -p /opt/tomcat-legal/conf
cat <<'EOF' > /opt/tomcat-legal/conf/context.xml
<Context>
  <Resource name="jdbc/legalDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/legal" />
</Context>
EOF
```
