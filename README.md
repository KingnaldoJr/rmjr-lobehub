# LobeChat Cloud Run Deployment

[Português](./README-pt.md) | English

A custom Docker deployment for [LobeChat](https://github.com/lobehub/lobe-chat) with OpenResty (Nginx) reverse proxy and MCP (Model Context Protocol) support, for GCP Cloud Run.

## 🚀 Features

- **LobeChat Database Edition**: Full-featured chat application with database persistence
- **OpenResty/Nginx Proxy**: Handles URL encoding issues for Google Cloud Run compatibility
- **MCP Proxy**: Integrated Notion MCP server support
- **Google Cloud Storage (S3)**: File storage integration
- **Google OAuth**: Authentication via Google SSO

## 📁 Project Structure

```
├── Dockerfile       # Multi-stage Docker build configuration
├── nginx.conf       # OpenResty/Nginx reverse proxy configuration
├── start.sh         # Container startup script
```

## 🛠️ Prerequisites

- Docker
- A PostgreSQL database
- Google Cloud Storage bucket (for file storage)
- Google OAuth credentials (for authentication)

## ⚙️ Configuration

### Environment Variables

Create a lobe.env file and configure the following variables:

| Variable | Description |
|----------|-------------|
| `APP_URL` | Application URL |
| `NEXTAUTH_URL` | NextAuth callback URL (same as APP_URL) |
| `KEY_VAULTS_SECRET` | Encryption key for vaults |
| `DATABASE_URL` | PostgreSQL connection string |
| `AUTH_SECRET` | Authentication secret key |
| `JWKS_KEY` | JSON Web Key Set for token signing |
| `S3_ACCESS_KEY_ID` | Google Cloud Storage access key |
| `S3_SECRET_ACCESS_KEY` | Google Cloud Storage secret key |
| `S3_ENDPOINT` | Storage endpoint (e.g., https://storage.googleapis.com) |
| `S3_BUCKET` | Storage bucket name |
| `S3_REGION` | Storage region |
| `S3_PUBLIC_DOMAIN` | Public URL for stored files |
| `NEXT_AUTH_SSO_PROVIDERS` | SSO providers (e.g., google) |
| `NEXT_AUTH_SECRET` | NextAuth secret key |
| `AUTH_GOOGLE_ID` | Google OAuth client ID |
| `AUTH_GOOGLE_SECRET` | Google OAuth client secret |
| `NOTION_TOKEN` | Notion API key for MCP integration |

## 🐳 Docker Build & Run

### Build the image

```bash
docker build -t rmjr-lobechat .
```

### Run locally

```bash
docker run -p 8080:8080 -p 8081:8081 --env-file lobe.env rmjr-lobechat
```

## 🌐 Exposed Ports

| Port | Service |
|------|---------|
| 8080 | LobeChat Web Application (via Nginx) |
| 8081 | MCP Proxy Server |

## 📝 License

This project uses [LobeChat](https://github.com/lobehub/lobe-chat) which is licensed under a custom license, based on [Apache License 2.0](./LICENSE).
