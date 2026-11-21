#!/bin/sh
# Executado pelo Nginx ao iniciar o container:
# troca o marcador __INSTANCE_LABEL__ do index.html pelo valor da variavel INSTANCE_LABEL
sed -i "s|__INSTANCE_LABEL__|${INSTANCE_LABEL}|g" /usr/share/nginx/html/index.html
echo "Rotulo da instancia: ${INSTANCE_LABEL}"
