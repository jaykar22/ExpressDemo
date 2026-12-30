# Step 1: Use Node.js base image
FROM node:22-alpine

# Step 2: Set working directory
WORKDIR /app

# Step 3: Copy package files
COPY package*.json ./

# Step 4: Install dependencies
RUN npm ci 

# Step 5: Copy application code
COPY . .

# Step 6: Expose application port
EXPOSE 5000

# Step 7: Start Express application
CMD ["npm", "start"]