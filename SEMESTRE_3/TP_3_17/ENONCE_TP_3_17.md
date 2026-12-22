# ☁️ LAB INTENSIF : TP 3.17 — PROVISIONNEUR IAC TERRAFORM & SENTINELLE OPENTELEMETRY
## Département : Data, IA, Cloud & Cybersécurité — Swintel (Semestre 3 — Majeure B)
## Module associé : Module 3.6 — DAGs, Terraform IaC, OpenTelemetry & FinOps | Durée : 4h cron
* **Mission :** Valider un plan Terraform déclarant `4` ressources (`vpc`, `subnet`, `iam_role`, `s3_bucket`), contrôler que la trace OpenTelemetry affiche une latence `p99 < 150 ms` (`84.5 ms`) et un coût mensuel sous plafond FinOps (`<= 50 USD`), puis journaliser dans `public."AuditIacOtel"`.
