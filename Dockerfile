FROM rocker/shiny:latest

# Copy your app into the container
COPY . /srv/shiny-server/

# Expose port
EXPOSE 3838

# Run the app
CMD ["/usr/bin/shiny-server"]
