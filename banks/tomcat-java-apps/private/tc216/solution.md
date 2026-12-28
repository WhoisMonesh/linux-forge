```bash
mkdir -p /opt/tomcat-graphql/conf
cat <<'EOF' > /opt/tomcat-graphql/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-graphql" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-graphql/conf/tomcat-users.xml
```
