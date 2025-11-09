# Imagen oficial de Keycloak (última versión estable)
FROM quay.io/keycloak/keycloak:26.0.0

# Activar características útiles
ENV KC_HEALTH_ENABLED=true
ENV KC_METRICS_ENABLED=true
ENV KC_DB=dev-mem

# Credenciales del administrador
ENV KEYCLOAK_ADMIN=admin
ENV KEYCLOAK_ADMIN_PASSWORD=admin123

# Exponer el puerto 8080
EXPOSE 8080

# Iniciar Keycloak en modo desarrollo
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev"]
