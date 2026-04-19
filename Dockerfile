
# ===== Stage 1: Build Stage =====
FROM node:alpine AS builder

WORKDIR /app

# Copy dependency files first (to use cached layers)
COPY package.json package-lock.json ./
RUN npm install

# Copy the full source code
COPY . .

# ===== Stage 2: Production Stage =====
FROM node:alpine

WORKDIR /app

# Copy only necessary files from the builder stage
COPY --from=builder /app ./

# Expose the application port
EXPOSE 3000

# Start application
CMD ["npm", "start"]
