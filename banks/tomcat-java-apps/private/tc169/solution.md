```bash
mkdir -p /opt/tomcat-links/conf
cat <<'EOF' > /opt/tomcat-links/conf/context.xml
<Context>
  <Resource name="jdbc/linksDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/links" />
</Context>
EOF
```
