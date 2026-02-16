# 🔐 PFX to Nginx/Apache Certificate Converter

[![GitHub stars](https://img.shields.io/github/stars/yourusername/your-repo-name?style=social)](https://github.com/yourusername/your-repo-name)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
![OpenSSL](https://img.shields.io/badge/OpenSSL-Supported-blue.svg)
![Bash](https://img.shields.io/badge/Shell-Bash-4eaa25.svg)

**The fastest way to convert PKCS#12 (`.pfx` / `.p12`) SSL certificates into production-ready Nginx and Apache formats.**

> **Search Keywords:** Convert PFX to Nginx, SSL Certificate Extraction, PKCS12 to CRT, PFX to PEM, IIS to Nginx SSL migration, OpenSSL Automation Script.

---

## 🎯 Purpose

Managing SSL certificates manually is a recipe for downtime. This script automates the entire **SSL conversion** process, eliminating inconsistencies and reducing deployment time from **20 minutes to under 60 seconds**.

---

## 🔥 Features

* ✅ **Automated Extraction** – Private key, certificate, and CA bundle in one command.
* ✅ **Complete Chains** – Automatically generates `fullchain.crt` for Nginx.
* ✅ **Consistent Naming** – Predictable file structures for CI/CD pipelines.
* ✅ **Error-Free** – Eliminates manual OpenSSL syntax mistakes.
* ✅ **Universal Compatibility** – Works with Linux, macOS, and WSL.

---

## 🛠 Quick Start

### Requirements
* `openssl` installed and in your PATH.
* A `.pfx` or `.p12` certificate file.

### Usage
```bash
# Make the script executable
chmod +x pfx.sh

# Run the converter
./pfx.sh certificate.pfx your_password
```

**Output Structure:**  
The script creates a directory (e.g., `nginx_certs_myapp/`):

```text
├── myapp.key                # Private key (PKCS#8)
├── myapp.crt                # Server certificate
├── myapp-ca-bundle.crt      # CA bundle (intermediate + root)
└── myapp.fullchain.crt      # Full chain (server + CA bundle)
```

---

## 📂 File Mapping & Configuration

| File | Purpose | Web Server Directive |
| --- | --- | --- |
| `*.key` | Private key | Nginx: `ssl_certificate_key` / Apache: `SSLCertificateKeyFile` |
| `*.crt` | Server cert | Apache: `SSLCertificateFile` |
| `*-ca-bundle.crt` | CA Bundle | Nginx: `ssl_trusted_certificate` / Apache: `SSLCertificateChainFile` |
| `*.fullchain.crt` | Combined Chain | Nginx: `ssl_certificate` |

### 💡 Configuration Examples

**Nginx:**
```nginx
ssl_certificate     /etc/nginx/certs/myapp.fullchain.crt;
ssl_certificate_key /etc/nginx/certs/myapp.key;
```

**Apache:**
```apache
SSLCertificateFile      /etc/apache2/certs/myapp.crt
SSLCertificateKeyFile   /etc/apache2/certs/myapp.key
SSLCertificateChainFile /etc/apache2/certs/myapp-ca-bundle.crt
```

---

## 📈 Operational Benefits

| Metric | Manual Command Line | This Script |
| --- | --- | --- |
| **Speed** | 10-20 Minutes | **< 1 Minute** |
| **Complexity** | Multiple OpenSSL flags | **Single Command** |
| **Consistency** | Inconsistent naming | **Standardized** |
| **Reliability** | Risk of incomplete chains | **Guaranteed valid** |

---

## 🤝 Contributing

**We want your help!** This tool is built for the community. You can contribute by:

1. **Reporting Bugs:** Open an issue if something isn't working.
2. **Feature Requests:** Want support for HAProxy or Docker? Let us know.
3. **Pull Requests:** Feel free to fork the repo and submit improvements to the Bash logic or documentation.

**Step to contribute:**

* Fork the Repo.
* Create your Feature Branch (`git checkout -b feature/AmazingFeature`).
* Commit your Changes (`git commit -m 'Add AmazingFeature'`).
* Push to the Branch (`git push origin feature/AmazingFeature`).
* Open a Pull Request.

---

## ⭐ Support & License

If this tool saved you a headache, please **Star the Repo**! It helps the project grow and helps other developers find it.

**License:** MIT – Use freely in your organization.
