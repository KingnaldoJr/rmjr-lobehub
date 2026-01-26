# LobeChat Cloud Run Deployment

Português | [English](./README.md)

Uma implantação Docker personalizada para [LobeChat](https://github.com/lobehub/lobe-chat) com proxy reverso OpenResty (Nginx) e suporte MCP (Model Context Protocol), para GCP Cloud Run.

## 🚀 Funcionalidades

- **LobeChat Database Edition**: Aplicação de chat completa com persistência em banco de dados
- **Proxy OpenResty/Nginx**: Gerencia problemas de codificação de URL para compatibilidade com Google Cloud Run
- **Proxy MCP**: Suporte integrado ao servidor MCP Notion
- **Google Cloud Storage (S3)**: Integração de armazenamento de arquivos
- **Google OAuth**: Autenticação via Google SSO

## 📁 Estrutura do Projeto

```
├── Dockerfile       # Configuração de build Docker multi-estágio
├── nginx.conf       # Configuração do proxy reverso OpenResty/Nginx
├── start.sh         # Script de inicialização do container
```

## 🛠️ Pré-requisitos

- Docker
- Um banco de dados PostgreSQL
- Bucket do Google Cloud Storage (para armazenamento de arquivos)
- Credenciais do Google OAuth (para autenticação)

## ⚙️ Configuração

### Variáveis de Ambiente

Crie um arquivo lobe.env e configure as seguintes variáveis:

| Variável | Descrição |
|----------|-----------|
| `APP_URL` | URL da aplicação |
| `NEXTAUTH_URL` | URL de callback do NextAuth (mesma que APP_URL) |
| `KEY_VAULTS_SECRET` | Chave de criptografia para vaults |
| `DATABASE_URL` | String de conexão PostgreSQL |
| `AUTH_SECRET` | Chave secreta de autenticação |
| `JWKS_KEY` | JSON Web Key Set para assinatura de tokens |
| `S3_ACCESS_KEY_ID` | Chave de acesso do Google Cloud Storage |
| `S3_SECRET_ACCESS_KEY` | Chave secreta do Google Cloud Storage |
| `S3_ENDPOINT` | Endpoint de armazenamento (ex: https://storage.googleapis.com) |
| `S3_BUCKET` | Nome do bucket de armazenamento |
| `S3_REGION` | Região de armazenamento |
| `S3_PUBLIC_DOMAIN` | URL pública para arquivos armazenados |
| `NEXT_AUTH_SSO_PROVIDERS` | Provedores SSO (ex: google) |
| `NEXT_AUTH_SECRET` | Chave secreta do NextAuth |
| `AUTH_GOOGLE_ID` | ID do cliente Google OAuth |
| `AUTH_GOOGLE_SECRET` | Segredo do cliente Google OAuth |
| `NOTION_TOKEN` | Chave API do Notion para integração MCP |

## 🐳 Build e Execução Docker

### Construir a imagem

```bash
docker build -t rmjr-lobechat .
```

### Executar localmente

```bash
docker run -p 8080:8080 -p 8081:8081 --env-file lobe.env rmjr-lobechat
```

## 🌐 Portas Expostas

| Porta | Serviço |
|-------|---------|
| 8080 | Aplicação Web LobeChat (via Nginx) |
| 8081 | Servidor Proxy MCP |

## 📝 Licença

Este projeto usa [LobeChat](https://github.com/lobehub/lobe-chat) que é licenciado sob uma licença personalizada, baseada na [Apache License 2.0](./LICENSE).
