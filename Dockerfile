# Usa la imagen oficial de Keycloak
FROM quay.io/keycloak/keycloak:26.0.0

# Configura modo de inicio
ENV KC_HEALTH_ENABLED=true
ENV KC_METRICS_ENABLED=true
ENV KC_DB=dev-mem

# Crea un admin por defecto
ENV KEYCLOAK_ADMIN=admin
ENV KEYCLOAK_ADMIN_PASSWORD=admin123

# Expone el puerto
EXPOSE 8080

# Comando para iniciar Keycloak
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev"]
