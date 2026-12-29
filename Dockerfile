FROM node:24-slim
RUN npm install -g --ignore-scripts collectcheck-mcp@0.1.1
CMD ["collectcheck-mcp", "mcp"]
