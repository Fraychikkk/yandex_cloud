# Используемые компоненты
Frontend (React)
Microservices: Go, Python, Java
PostgreSQL (Managed или VM)
Monitoring: Prometheus + Grafana + Alertmanager
Logs: Loki/ELK (концептуально)

# Поток запросов
Users -> Load Balancer / Ingress -> Frontend -> API services -> PostgreSQL

# Аналитика
Prod PostgreSQL -> Read Replica / DWH -> Analysts (read-only)

# CI/CD
GitHub -> CI -> Build images -> Registry -> Deploy (K8s/Ansible)