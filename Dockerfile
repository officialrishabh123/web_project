
# Use lightweight Nginx to serve the website
FROM nginx:alpine

# Remove the default Nginx page
# RUN rm -rf /usr/share/nginx/html/*

# Copy the portfolio website into Nginx
WORKDIR /app
COPY . /app
# Expose the web server port
# EXPOSE 80

EXPOSE 8000

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;","0.0.0.0:8000"]
# CMD ["python3", "manage.py", "runserver", "0.0.0.0:8000"]


# kubectl rollout restart deployment/portfolio-deployment -n portfolio-namespace
# kubectl rollout status deployment/portfolio-deployment -n portfolio-namespace
