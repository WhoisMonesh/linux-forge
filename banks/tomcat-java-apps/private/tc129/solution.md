```bash
mkdir -p /opt/tomcat-blog/conf
cat <<'EOF' > /opt/tomcat-blog/conf/context.xml
<Context>
  <Resource name="jdbc/blogDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/blog" />
</Context>
EOF
```
