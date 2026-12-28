Inspect `/opt/tomcat-mail/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/mailDS"` without deleting the rest of the file.
