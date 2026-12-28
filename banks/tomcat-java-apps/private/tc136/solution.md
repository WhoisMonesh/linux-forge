```bash
mkdir -p /opt/tomcat-cms/conf
cat <<'EOF' > /opt/tomcat-cms/conf/context.xml
<Context>
  <Resource name="jdbc/cmsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/cms" />
</Context>
EOF
```
