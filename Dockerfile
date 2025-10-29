# --- Stage 1: Build the SvelteKit Application ---
# Use the official Node.js image with pnpm pre-installed
FROM node:20-alpine AS builder

# Set the working directory
WORKDIR /app

# Install pnpm globally if not already present (Alpine images might need this)
# If using a Node image with pnpm already installed (e.g., node:20-slim), this might be redundant
RUN npm install -g pnpm

# Copy pnpm configuration and lock file first to leverage Docker caching
COPY package.json pnpm-lock.yaml ./
COPY .npmrc ./

# Install dependencies using pnpm
# The `--frozen-lockfile` flag ensures deterministic builds
RUN pnpm install --frozen-lockfile

# Copy the rest of the application source code
COPY . .

# Build the SvelteKit application
# Note: Ensure your 'build' script in package.json is correct (e.g., "svelte-kit build" or "vite build")
RUN pnpm run build

# --- Stage 2: Create the Small, Final Production Image ---
# Use a smaller, production-focused Node.js image
FROM node:20-alpine AS runner

# Set environment variables for runtime
ENV NODE_ENV production


# Set the working directory
WORKDIR /app

# Copy only the necessary files from the builder stage
# This typically includes node_modules, package.json, and the built output (.svelte-kit or build/ folders)
COPY --from=builder /app/package.json ./package.json
COPY --from=builder /app/node_modules ./node_modules
# Copy the built application files
COPY --from=builder /app/build ./build
# If using adapter-node and the build directory is .svelte-kit
# COPY --from=builder /app/.svelte-kit ./.svelte-kit

# Expose the application port
EXPOSE 8080

# Command to run the application
# This assumes you are using SvelteKit's adapter-node, which creates a server in the 'build' folder
CMD ["node", "build"]