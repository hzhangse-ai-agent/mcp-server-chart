# Use Node.js 16 as the base image
FROM sealos.hub:5000/node:20

# Set workdir
WORKDIR /app

# Global install of @antv/mcp-server-chart
RUN npm install -g @antv/mcp-server-chart

# Start the server (using streamable for transmission)
CMD ["node", "/usr/local/lib/node_modules/@antv/mcp-server-chart/build/index.js", "--transport", "streamable", "--host", "0.0.0.0", "--port", "1122"]