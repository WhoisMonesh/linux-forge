```bash
mkdir -p /opt/tomcat-accounts/conf
cat <<'EOF' > /opt/tomcat-accounts/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-accounts" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-accounts/conf/tomcat-users.xml
```
