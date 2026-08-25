# OpenSSL & SSL/TLS Certificates

> **Objective:** Learn the fundamentals of cryptography, Public Key Infrastructure (PKI), SSL/TLS certificates, and how to use OpenSSL to generate keys, create Certificate Signing Requests (CSRs), generate self-signed certificates, verify certificates, and understand certificate formats. This knowledge is essential for Linux Administration, DevOps, Cloud Computing, Web Servers, and Kubernetes.

---

# Table of Contents

1. What is OpenSSL?
2. Symmetric vs Asymmetric Encryption
3. Public Key Infrastructure (PKI)
4. Private Key
5. Public Key
6. Certificate Signing Request (CSR)
7. Self-Signed Certificates
8. Generating Private Keys
9. Generating CSRs
10. Creating Self-Signed Certificates
11. Viewing Certificate Details
12. Verifying Certificates
13. Certificate Formats (PEM, CRT, DER, PFX)
14. Enterprise Use Cases
15. Hands-on Labs
16. Interview Questions
17. Quick Revision

---

# 1. What is OpenSSL?

**OpenSSL** is an open-source toolkit used to implement **SSL (Secure Sockets Layer)** and **TLS (Transport Layer Security)** protocols. It provides powerful cryptographic functions for generating keys, creating certificates, encrypting data, and testing secure connections.

OpenSSL is commonly used for:

- Generating private and public keys
- Creating Certificate Signing Requests (CSR)
- Creating self-signed certificates
- Managing SSL/TLS certificates
- Verifying certificates
- Encrypting and decrypting files
- Testing HTTPS connections

Check the installed version:

```bash
openssl version
```

Example:

```text
OpenSSL 3.2.2 4 Jun 2024
```

---

# 2. Symmetric vs Asymmetric Encryption

Encryption protects data from unauthorized access.

## Symmetric Encryption

Symmetric encryption uses **one secret key** for both encryption and decryption.

```text
Plain Text
     │
Secret Key
     │
Encrypted Data
     │
Secret Key
     │
Plain Text
```

Examples:

- AES
- DES
- 3DES

### Advantages

- Very fast
- Efficient for large amounts of data

### Disadvantages

- Secure key sharing is difficult

---

## Asymmetric Encryption

Asymmetric encryption uses **two keys**:

- Public Key
- Private Key

```text
Public Key
     │
Encrypt
     │
Encrypted Data
     │
Decrypt
     │
Private Key
```

Examples:

- RSA
- ECC

### Advantages

- Secure key exchange
- Digital signatures
- Used by HTTPS

### Disadvantages

- Slower than symmetric encryption

---

## Comparison

| Symmetric | Asymmetric |
|------------|------------|
| One key | Two keys |
| Fast | Slower |
| AES | RSA |
| Data encryption | Authentication & Key Exchange |

---

# 3. Public Key Infrastructure (PKI)

**PKI (Public Key Infrastructure)** is a framework used to issue, manage, verify, and revoke digital certificates.

A PKI consists of:

- Certificate Authority (CA)
- Registration Authority (RA)
- Digital Certificates
- Public Keys
- Private Keys
- Certificate Revocation Lists (CRL)

Workflow:

```text
Certificate Authority
        │
Signs Certificate
        │
        ▼
Server Certificate
        │
Installed on Server
        │
Verified by Client
```

---

# 4. Private Key

A **Private Key** is a secret cryptographic key.

Characteristics:

- Never shared
- Stored securely
- Used to decrypt encrypted data
- Used to digitally sign certificates

Example:

```text
server.key
```

Protect it:

```bash
chmod 600 server.key
```

---

# 5. Public Key

A **Public Key** is shared openly.

It is used to:

- Encrypt data
- Verify digital signatures

The public key is mathematically derived from the private key.

Example:

```text
server.pub
```

---

# 6. Certificate Signing Request (CSR)

A **CSR (Certificate Signing Request)** is a file sent to a Certificate Authority (CA) to request a trusted SSL/TLS certificate.

A CSR contains:

- Public Key
- Common Name (Domain)
- Organization
- Organizational Unit
- City
- State
- Country
- Email Address

Example file:

```text
server.csr
```

---

# 7. Self-Signed Certificates

A **Self-Signed Certificate** is signed using its own private key instead of a trusted Certificate Authority.

Suitable for:

- Development
- Testing
- Internal Applications
- Lab Environments

Not recommended for public websites because browsers will display security warnings.

---

# 8. Generating Private Keys

Generate a 2048-bit RSA private key:

```bash
openssl genrsa -out server.key 2048
```

Generate a stronger 4096-bit RSA key:

```bash
openssl genrsa -out server.key 4096
```

Generate an Elliptic Curve key:

```bash
openssl ecparam -genkey -name prime256v1 -out server.key
```

Verify:

```bash
ls -l server.key
```

Secure the key:

```bash
chmod 600 server.key
```

---

# 9. Generating CSRs

Generate a CSR:

```bash
openssl req -new -key server.key -out server.csr
```

You will be prompted for:

```text
Country Name
State
Locality
Organization
Organizational Unit
Common Name (Domain)
Email Address
```

Verify the CSR:

```bash
openssl req -text -noout -verify -in server.csr
```

---

# 10. Creating Self-Signed Certificates

Create a certificate valid for one year:

```bash
openssl req -x509 \
-new \
-nodes \
-key server.key \
-sha256 \
-days 365 \
-out server.crt
```

Generated files:

```text
server.key
server.crt
```

---

# 11. Viewing Certificate Details

View complete certificate details:

```bash
openssl x509 -text -noout -in server.crt
```

View certificate issuer:

```bash
openssl x509 -issuer -noout -in server.crt
```

View certificate subject:

```bash
openssl x509 -subject -noout -in server.crt
```

View expiration date:

```bash
openssl x509 -enddate -noout -in server.crt
```

---

# 12. Verifying Certificates

Verify a certificate against a CA certificate:

```bash
openssl verify -CAfile ca.crt server.crt
```

Verify a CSR:

```bash
openssl req -verify -in server.csr
```

Test an HTTPS server:

```bash
openssl s_client -connect google.com:443
```

---

# 13. Certificate Formats (PEM, CRT, DER, PFX)

| Format | Description |
|----------|-------------|
| PEM | Base64 encoded certificate (most common on Linux) |
| CRT | Certificate file (may be PEM or DER) |
| CER | Windows certificate format |
| DER | Binary certificate format |
| KEY | Private key |
| CSR | Certificate Signing Request |
| PFX / PKCS#12 | Certificate + Private Key |
| P12 | Same as PFX |

### Convert PEM to DER

```bash
openssl x509 -outform der -in server.crt -out server.der
```

### Convert to PFX

```bash
openssl pkcs12 -export \
-out server.pfx \
-inkey server.key \
-in server.crt
```

---

# 14. Enterprise Use Cases

## Apache HTTPS

```apache
SSLCertificateFile /etc/pki/tls/certs/server.crt
SSLCertificateKeyFile /etc/pki/tls/private/server.key
```

---

## Nginx HTTPS

```nginx
ssl_certificate     /etc/nginx/server.crt;
ssl_certificate_key /etc/nginx/server.key;
```

---

## Kubernetes TLS Secret

```bash
kubectl create secret tls web-tls \
--cert=server.crt \
--key=server.key
```

---

## Jenkins HTTPS

Configure Jenkins to use:

- server.crt
- server.key

---

## Internal Company CA

Organizations generate:

- Private Keys
- CSRs
- Internal SSL Certificates

without purchasing public certificates.

---

# 15. Hands-on Labs

## Lab 1

Check the installed OpenSSL version.

```bash
openssl version
```

---

## Lab 2

Generate a private key.

```bash
openssl genrsa -out server.key 2048
```

---

## Lab 3

Generate a CSR.

```bash
openssl req -new -key server.key -out server.csr
```

---

## Lab 4

Create a self-signed certificate.

```bash
openssl req -x509 \
-new \
-key server.key \
-out server.crt \
-days 365
```

---

## Lab 5

View certificate information.

```bash
openssl x509 -text -noout -in server.crt
```

---

## Lab 6

Check certificate expiration.

```bash
openssl x509 -enddate -noout -in server.crt
```

---

## Lab 7

Verify the CSR.

```bash
openssl req -verify -in server.csr
```

---

## Lab 8

Verify a certificate.

```bash
openssl verify -CAfile ca.crt server.crt
```

---

## Lab 9

Test an HTTPS server.

```bash
openssl s_client -connect google.com:443
```

---

# 16. Interview Questions

### What is OpenSSL?

OpenSSL is an open-source toolkit used for SSL/TLS encryption, cryptographic operations, and certificate management.

---

### Difference between Symmetric and Asymmetric Encryption?

| Symmetric | Asymmetric |
|------------|------------|
| One Key | Two Keys |
| Fast | Slower |
| AES | RSA |

---

### What is PKI?

PKI (Public Key Infrastructure) is a framework that manages digital certificates, certificate authorities, and public/private keys.

---

### Difference between Public Key and Private Key?

| Public Key | Private Key |
|------------|-------------|
| Shared openly | Kept secret |
| Encrypts data | Decrypts data |
| Verifies signatures | Creates signatures |

---

### What is a CSR?

A Certificate Signing Request is a file containing identity information and a public key, submitted to a Certificate Authority to obtain a signed certificate.

---

### What is a Self-Signed Certificate?

A certificate signed using its own private key rather than a trusted Certificate Authority. Commonly used for testing and internal environments.

---

### Generate a Private Key.

```bash
openssl genrsa -out server.key 2048
```

---

### Generate a CSR.

```bash
openssl req -new -key server.key -out server.csr
```

---

### View Certificate Details.

```bash
openssl x509 -text -noout -in server.crt
```

---

### Verify a Certificate.

```bash
openssl verify -CAfile ca.crt server.crt
```

---

### Name Common Certificate Formats.

- PEM
- CRT
- DER
- CSR
- KEY
- PFX / P12

---

# 17. Quick Revision

| Task | Command |
|------|---------|
| Check OpenSSL Version | `openssl version` |
| Generate RSA Key | `openssl genrsa -out server.key 2048` |
| Generate CSR | `openssl req -new -key server.key -out server.csr` |
| Generate Self-Signed Certificate | `openssl req -x509 -new -key server.key -out server.crt -days 365` |
| View Certificate | `openssl x509 -text -noout -in server.crt` |
| View Expiry | `openssl x509 -enddate -noout -in server.crt` |
| Verify CSR | `openssl req -verify -in server.csr` |
| Verify Certificate | `openssl verify -CAfile ca.crt server.crt` |
| Test HTTPS | `openssl s_client -connect host:443` |
| Convert PEM → DER | `openssl x509 -outform der -in server.crt -out server.der` |

---

# Summary

- **OpenSSL** is the standard Linux toolkit for managing SSL/TLS certificates and performing cryptographic operations.
- It supports **symmetric** and **asymmetric encryption**, key generation, CSR creation, certificate issuance, and certificate verification.
- **PKI** provides the trust model for digital certificates using Certificate Authorities (CAs), public keys, and private keys.
- Understanding certificate formats such as **PEM**, **CRT**, **DER**, **CSR**, and **PFX** is essential for configuring secure services.
- OpenSSL is widely used with **Apache**, **Nginx**, **Kubernetes**, **Docker**, **Jenkins**, cloud platforms, and enterprise Linux servers, making it a core skill for Linux administrators and DevOps engineers.