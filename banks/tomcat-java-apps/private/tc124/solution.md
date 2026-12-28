```bash
mkdir -p /opt/tomcat-api/conf
cat <<'EOF' > /opt/tomcat-api/conf/context.xml
<Context>
  <Resource name="jdbc/apiDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/api" />
</Context>
EOF
```
