Inspect `/opt/tomcat-ledger/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/ledgerDS"` without deleting the rest of the file.
