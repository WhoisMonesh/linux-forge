# Fix Apache Invalid Directive Syntax (grpc)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-grpc.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
