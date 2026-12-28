```bash
mkdir -p /opt/tomcat-accounts/conf
cat <<'EOF' > /opt/tomcat-accounts/conf/context.xml
<Context>
  <Resource name="jdbc/accountsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/accounts" />
</Context>
EOF
```
