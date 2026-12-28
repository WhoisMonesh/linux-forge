```bash
mkdir -p /opt/tomcat-flags/conf
cat <<'EOF' > /opt/tomcat-flags/conf/context.xml
<Context>
  <Resource name="jdbc/flagsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/flags" />
</Context>
EOF
```
