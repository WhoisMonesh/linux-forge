```bash
mkdir -p /opt/tomcat-data/conf
cat <<'EOF' > /opt/tomcat-data/conf/context.xml
<Context>
  <Resource name="jdbc/dataDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/data" />
</Context>
EOF
```
