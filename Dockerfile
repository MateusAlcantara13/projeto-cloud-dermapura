# Imagem da one-page DermaPura Cosmeticos (Case 3)
# Servidor web leve: Nginx sobre Alpine Linux
FROM nginx:1.27-alpine

LABEL projeto="Projeto Cloud - SENAI ADS" \
      case="Case 3 - DermaPura Cosmeticos" \
      autores="Mateus de Alcantara Silva e Natalia Bastazini Duraes dos Santos"

# Rotulo exibido no rodape da pagina (o pipeline troca pelo ID da instancia EC2)
ENV INSTANCE_LABEL=web-srv-01

# Copia a pagina e o script que grava o rotulo na inicializacao do container
COPY index.html /usr/share/nginx/html/index.html
COPY docker/40-instance-label.sh /docker-entrypoint.d/40-instance-label.sh
RUN chmod +x /docker-entrypoint.d/40-instance-label.sh

EXPOSE 80

# Verifica se o Nginx esta respondendo
HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -qO- http://localhost/ > /dev/null || exit 1
