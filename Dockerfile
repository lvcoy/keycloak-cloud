# Imagen oficial de Keycloak
FROM quay.io/keycloak/keycloak:26.0.0

# Variables de entorno
ENV KEYCLOAK_ADMIN=admin
ENV KEYCLOAK_ADMIN_PASSWORD=admin123
ENV KC_HEALTH_ENABLED=true
ENV KC_METRICS_ENABLED=true
ENV KC_DB=dev-mem

# Exponer el puerto 8080
EXPOSE 8080

# Ejecutar Keycloak
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8080", "--hostname-strict=false"]
