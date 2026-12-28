```bash
mkdir -p /opt/tomcat-config/conf
cat <<'EOF' > /opt/tomcat-config/conf/context.xml
<Context>
  <Resource name="jdbc/configDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/config" />
</Context>
EOF
```
