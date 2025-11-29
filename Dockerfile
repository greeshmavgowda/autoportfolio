# -------------------------------
# 1. Use lightweight NGINX server
# -------------------------------
FROM nginx:alpine

# -------------------------------
# 2. Remove default nginx content
# -------------------------------
RUN rm -rf /usr/share/nginx/html/*

# -------------------------------
# 3. Copy your portfolio files
# -------------------------------
COPY . /usr/share/nginx/html

# -------------------------------
# 4. Expose port 80 for Render
# -------------------------------
EXPOSE 80

# -------------------------------
# 5. Start NGINX
# -------------------------------
CMD ["nginx", "-g", "daemon off;"]
