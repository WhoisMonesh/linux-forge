```bash
mkdir -p /opt/tomcat-images/conf
cat <<'EOF' > /opt/tomcat-images/conf/context.xml
<Context>
  <Resource name="jdbc/imagesDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/images" />
</Context>
EOF
```
