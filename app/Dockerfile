FROM nginx:alpine
ARG VERSION=v1
COPY index.html /opt/index.html.template
COPY render.sh /docker-entrypoint.d/40-render.sh
RUN sed -i "s/__VERSION__/${VERSION}/g" /opt/index.html.template \
 && sed -i 's/\r$//' /docker-entrypoint.d/40-render.sh \
 && chmod +x /docker-entrypoint.d/40-render.sh
EXPOSE 80
