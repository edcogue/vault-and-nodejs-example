# Vault and Node.js - Example Project

This is a basic project to learn and test HashiCorp Vault with a Node.js application using Express.

## 📋 Project Structure

```
.
├── src/
│   └── index.ts          # Express server with hello-world endpoint
├── docker-compose.yml    # Services configuration (Node.js + Vault)
├── Dockerfile            # Docker image for the Node.js app
├── tsconfig.json         # TypeScript configuration
└── package.json          # Project dependencies
```

## 🚀 Quick Start

### 1. Install dependencies locally (optional)

```bash
npm install
```

### 2. Start services with Docker Compose

```bash
docker-compose up -d
```

This will start:

- **Node.js App**: http://localhost:3000
- **Vault Server**: http://localhost:8200

### 3. Verify everything works

**Test the Node.js application:**

```bash
curl http://localhost:3000/hello
```

**Access Vault UI:**

- URL: http://localhost:8200/ui
- Token: `myroot`

## 🔐 Vault Information

The Vault server is configured in **development mode** to facilitate learning:

- **Root token**: `myroot`
- **URL**: http://localhost:8200
- **Mode**: Development (do not use in production)

### Useful Vault Commands

```bash
# Set environment variables
export VAULT_ADDR='http://localhost:8200'
export VAULT_TOKEN='myroot'

# Check Vault status
docker exec -it vault-server vault status

# List secrets engines
docker exec -it vault-server vault secrets list

# Write a secret
docker exec -it vault-server vault kv put secret/myapp password="supersecret"

# Read a secret
docker exec -it vault-server vault kv get secret/myapp
```

## 📡 Application Endpoints

- **GET /hello** - Hello-world endpoint
- **GET /health** - Health check

## 🛠️ Docker Commands

```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Rebuild and start
docker-compose up -d --build
```

## 📝 Next Steps

1. Integrate Vault client in Node.js
2. Create endpoints to read/write secrets
3. Implement authentication with Vault
4. Explore different authentication methods

## ⚠️ Important Note

This project uses Vault in development mode, which is NOT secure for production. Data is stored in memory and will be lost when the container restarts.
