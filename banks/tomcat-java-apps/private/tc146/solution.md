```bash
mkdir -p /opt/tomcat-export/conf
cat <<'EOF' > /opt/tomcat-export/conf/context.xml
<Context>
  <Resource name="jdbc/exportDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/export" />
</Context>
EOF
```
