# Titanic Survival Dashboard

An interactive Shiny web application built in R that visualizes the Titanic dataset with modern UI polish, dynamic filters, survival prediction, and a cinematic Story Mode.

## Features
- Interactive filters for gender, class, and age group
- Info cards showing live totals and survival rates
- Survival prediction using logistic regression
- Story Mode with narration, auto-animated plots, and a suspenseful survivor count-up effect
- Dark/Light theme toggle for modern UI polish
- Download filtered data as CSV
- Deployable via Docker and Vercel

## Tech Stack
- R, Shiny
- ggplot2, dplyr
- plotly (for interactive animations)
- bslib (for theming)

## Project Structure
- `app.R` → main Shiny app file
- `Dockerfile` → container setup for deployment
- `titanic_clean.csv` → dataset (replace with your own source if needed)

## Deployment
1. Push this repository to GitHub.
2. Ensure `app.R` and `Dockerfile` are included.
3. Deploy on [Vercel](https://vercel.com) with:
   - Framework Preset: Other
   - Build Command: `docker build -t titanic-dashboard .`
   - Output Directory: leave blank
4. Vercel will build and serve the Shiny app.

## Story Mode
The dashboard includes a cinematic narrative flow:
- Stage 1: Boarding
- Stage 2: Demographics
- Stage 3: The Iceberg
- Stage 4: Lifeboats
- Stage 5: Summary (with survivor count-up)

## Author
Prepared by Joseph Ombati  
University of Nairobi, Data Science specialization
