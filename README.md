# Titanic Survival Dashboard

An interactive Shiny web application that brings the Titanic dataset to life with modern UI polish, dynamic filters, and a rare **Story Mode** feature.

 **Live app link :** [Titanic Survival Dashboard](https://josephy1714.shinyapps.io/titanicdashboard/)
  Navigation Note
- The dashboard is **optimized for PC/Desktop** use, where navigation and layout are clear and smooth.  
- On mobile devices, for the best experience, **switch to “Desktop Site” mode** in your browser. This ensures all filters, plots, and Story Mode elements display correctly.  

---

## 📖 Overview
This project explores the Titanic dataset through an engaging dashboard that combines data science with storytelling. Users can filter passengers by gender, class, and age group, view survival statistics, and experience a cinematic narrative of the Titanic tragedy.

---

##  Features
- **Interactive filters** for gender, class, and age group  
- **Info cards** showing live totals and survival rates  
- **Animated plots** for age, class, and gender distributions  
- **Story Mode** with narration and suspenseful survivor count‑up reveal  
- **Dark/Light theme toggle** for modern UI polish  
- **Download filtered data** as CSV  

---

##  Tech Stack
- R, Shiny  
- ggplot2, dplyr  
- plotly (interactive animations)  
- bslib (theming)  

---

##  Project Structure
- `app.R` → main Shiny app file  
- `titanic_clean.csv` → dataset used by the app  
- `README.md` → project documentation  

---

##  Deployment
The app is hosted on **[shinyapps.io](https://www.shinyapps.io)**.  
To redeploy:
1. Place `app.R` and `titanic_filtered.csv` in the same folder.  
2. Install and configure the `rsconnect` package.  
3. Run `rsconnect::deployApp()` from R.  

---

## Story Mode
The dashboard includes a cinematic narrative flow:
1. Boarding  
2. Demographics  
3. The Iceberg  
4. Lifeboats  
5. Summary (with survivor count‑up)  

---

##  Author
Prepared by **Joseph Ombati**  
University of Nairobi — Data Science specialization  

---

##  Inspiration
This project was built to combine **data visualization** with **storytelling**, showing how dashboards can go beyond static charts to deliver an engaging, narrative‑driven experience.
