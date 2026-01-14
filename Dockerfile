FROM node:18-alpine

WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./
COPY tsconfig.json ./

# Install dependencies
RUN npm install

# Copy application code
COPY src ./src

# Compile TypeScript
RUN npm run build

# Expose port
EXPOSE 3000

# Command to start the application
CMD ["npm", "start"]
