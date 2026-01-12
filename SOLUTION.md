# 1. Как улучшить
- Terraform + remote backend для state
- Ansible для конфигурации + динамический инвентарь + отказоустойчивость
- Контейнеризация сервисов (Docker)
- Оркестрация (Kubernetes)
- CI/CD: тесты - build - push - deploy + откаты.
- Secrets/Config: убрать пароли из файлов, использовать Secrets/Lockbox/Vault.
- Аналитика: read-replica/отдельный контур
- Наблюдаемость: Prometheus+Grafana + логи (Loki/ELK) + алерты

## Как проходит
Feature branch -> PR -> review  
CI: линтеры/тесты  
Build Docker images -> push в registry  
Deploy на staging + миграции  
Smoke/e2e тесты  
Прод: rolling update / canary, автооткат при проблемах  
Пост-релизный мониторинг

## 3. Схема инфраструктуры
Users -> LB/Ingress -> K8s (frontend + microservices) -> PostgreSQL  
Prometheus собирает метрики, Grafana показывает dashboards, Alertmanager шлет алерты.