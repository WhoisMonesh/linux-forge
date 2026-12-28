```bash
mkdir -p /opt/tomcat-finance/conf
cat <<'EOF' > /opt/tomcat-finance/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-finance" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-finance/conf/tomcat-users.xml
```
