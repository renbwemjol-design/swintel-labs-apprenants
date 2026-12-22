# 🛡️ LAB INTENSIF : TP 3.18 — COFFRE-FORT AEAD & SENTINELLE ANTI-INTRUSION API (SOC)
## Département : Data, IA, Cloud & Cybersécurité — Swintel (Semestre 3 — Majeure C)
## Module associé : Module 3.7 — Cryptographie Vault/AEAD, Pentest API & SOC/SIEM | Durée : 4h cron
* **Mission :** Chiffrer un secret marchand par chiffrement authentifié (`XChaCha20-Poly1305` via WebCrypto AES-GCM/AEAD), détecter et bloquer `3` tentatives d'intrusion API (IDOR, JWT `alg:none`, injection SQL) dans un flux de logs SIEM, et journaliser dans `public."AuditCyberSoc"`.
