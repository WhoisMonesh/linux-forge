```bash
mkdir -p /opt/tomcat-admin/conf
cat <<'EOF' > /opt/tomcat-admin/conf/context.xml
<Context>
  <Resource name="jdbc/adminDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/admin" />
</Context>
EOF
```
