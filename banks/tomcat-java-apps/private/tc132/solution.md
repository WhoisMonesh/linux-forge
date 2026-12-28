```bash
mkdir -p /opt/tomcat-catalog/conf
cat <<'EOF' > /opt/tomcat-catalog/conf/context.xml
<Context>
  <Resource name="jdbc/catalogDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/catalog" />
</Context>
EOF
```
