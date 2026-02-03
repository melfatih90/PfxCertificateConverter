# PFX to Nginx/Apache Certificate Converter

A streamlined Bash script for converting PKCS#12 (`.pfx`/`.p12`) SSL certificates into Nginx and Apache compatible formats.
if tools is helping you dont forget to Start the Repo
## Purpose

Managing SSL certificates is error-prone when done manually. This script automates the entire conversion process, eliminating inconsistencies and reducing deployment time from 10-20 minutes to under 1 minute.

## Features

 **Automated conversion** – Extract private key, certificate, and CA bundle in one command  
 **Consistent naming** – Predictable file structure across all environments  
 **Complete chains** – Automatically generate full certificate chains  
 **Error-free** – Eliminates manual OpenSSL command mistakes  
 **Team-friendly** – Simplifies onboarding and reduces operational risk  

## Quick Start

### Requirements
- `openssl` installed and in PATH
- `.pfx`/`.p12` certificate file
- Certificate password

### Usage

```bash
./pfx.sh certificate.pfx your_password
```

You'll be prompted to enter an export name (e.g., `myapp` or `elfatih`). The script generates:

```
nginx_certs_myapp/
├── myapp.key                # Private key
├── myapp.crt                # Server certificate
├── myapp-ca-bundle.crt      # CA bundle (intermediate + root)
└── myapp.fullchain.crt      # Full chain (server + CA)
```

## Output Files Explained

| File | Purpose | Use With |
|------|---------|----------|
| `*.key` | Private key | Nginx `ssl_certificate_key`, Apache `SSLCertificateKeyFile` |
| `*.crt` | Server certificate | Nginx `ssl_certificate`, Apache `SSLCertificateFile` |
| `*-ca-bundle.crt` | Intermediate + Root CA | Nginx `ssl_trusted_certificate`, Apache `SSLCertificateChainFile` |
| `*.fullchain.crt` | Complete chain (server + CA) | Some load balancers and proxies |

## Use Cases

-  New SSL certificate deployment
-  Certificate renewal and rotation
-  Environment replication (DEV/UAT/PROD)
-  IIS/Windows to Nginx/Apache migration
-  Automated certificate provisioning pipelines

## Nginx Configuration Example

```nginx
server {
    listen 443 ssl;
    server_name example.com;
    
    ssl_certificate /etc/nginx/certs/myapp.fullchain.crt;
    ssl_certificate_key /etc/nginx/certs/myapp.key;
}
```

## Apache Configuration Example

```apache
<VirtualHost *:443>
    ServerName example.com
    
    SSLCertificateFile /etc/apache2/certs/myapp.crt
    SSLCertificateKeyFile /etc/apache2/certs/myapp.key
    SSLCertificateChainFile /etc/apache2/certs/myapp-ca-bundle.crt
</VirtualHost>
```

## Operational Benefits

| Before | After |
|--------|-------|
| 10-20 minutes per environment | <1 minute conversion |
| Manual OpenSSL commands | Single command execution |
| Inconsistent file naming | Standardized structure |
| Risk of incomplete chains | Guaranteed valid output |
| High error rate | Zero-touch automation |

## Troubleshooting

**Error: "wrong password"**  
- Verify the PFX password is correct (watch for special characters)

**Missing CA bundle**  
- Some certificates only include the server cert; CA bundle will be empty but created

**Private key in wrong format**  
- Output is in PKCS#8 format (unencrypted). Most servers accept this.

## Requirements & Compatibility

- **Bash** 3.0+
- **OpenSSL** 1.0.0+
- **Unix-like OS** (Linux, macOS, WSL on Windows)

## Thanks for using this script. dont forget to star the repo!
## License

MIT – Use freely in your organization.