# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.

library(shiny)
library(ggplot2)
library(bslib)
library(dplyr)
library(plotly)

# Prepare Titanic dataset (replace with your own source if needed)
titanic_clean <- titanic_clean %>%
  mutate(
    AgeGroup = case_when(
      Age < 13 ~ "Child",
      Age >= 13 & Age < 20 ~ "Teen",
      Age >= 20 & Age < 40 ~ "Adult",
      Age >= 40 & Age < 60 ~ "Middle",
      Age >= 60 ~ "Senior",
      TRUE ~ "Unknown"
    )
  )

# UI
ui <- fluidPage(
  theme = bs_theme(version = 5, bootswatch = "flatly"),
  titlePanel("Titanic Survival Dashboard"),
  sidebarLayout(
    sidebarPanel(
      selectInput("gender", "Select Gender:",
                  choices = c("All", "male", "female"),
                  selected = "All"),
      selectInput("class", "Select Class:",
                  choices = c("All", "1", "2", "3"),
                  selected = "All"),
      selectInput("age", "Select Age Group:",
                  choices = c("All", "Child", "Teen", "Adult", "Middle", "Senior"),
                  selected = "All"),
      downloadButton("downloadData", "Download Filtered Data"),
      hr(),
      h4("Survival Prediction"),
      selectInput("predGender", "Gender:", choices = c("male", "female")),
      selectInput("predClass", "Class:", choices = c("1", "2", "3")),
      numericInput("predAge", "Age:", value = 25, min = 1, max = 80),
      actionButton("predictBtn", "Predict Survival"),
      hr(),
      radioButtons("themeChoice", "Theme:",
                   choices = c("Light", "Dark"),
                   selected = "Light")
    ),
    mainPanel(
      fluidRow(
        column(6,
               div(style = "background-color:#3498db; color:white; padding:20px; border-radius:10px;",
                   h4("Total Passengers"),
                   h3(textOutput("totalPassengers"))
               )
        ),
        column(6,
               div(style = "background-color:#2ecc71; color:white; padding:20px; border-radius:10px;",
                   h4("Survival Rate"),
                   h3(textOutput("survivalRate"))
               )
        )
      ),
      tabsetPanel(
        tabPanel("Gender", plotOutput("genderPlot")),
        tabPanel("Class", plotOutput("classPlot")),
        tabPanel("Age Group (Faceted)", plotOutput("ageFacetPlot")),
        tabPanel("Story Mode",
                 actionButton("prevStage", "Previous"),
                 actionButton("nextStage", "Next"),
                 uiOutput("storyContent"))
      ),
      hr(),
      h4(textOutput("predictionResult")),
      hr(),
      # Footer
      div(style = "text-align:center; margin-top:20px; color:gray;",
          "Prepared by Joseph Ombati (Data Scientist)")
    )
  )
)

# Server
server <- function(input, output, session) {
  # Theme toggle
  observeEvent(input$themeChoice, {
    if (input$themeChoice == "Dark") {
      session$setCurrentTheme(bs_theme(version = 5, bootswatch = "darkly"))
    } else {
      session$setCurrentTheme(bs_theme(version = 5, bootswatch = "flatly"))
    }
  })
  
  filteredData <- reactive({
    data <- titanic_clean
    if (input$gender != "All") data <- subset(data, Sex == input$gender)
    if (input$class != "All") data <- subset(data, Pclass == as.numeric(input$class))
    if (input$age != "All") data <- subset(data, AgeGroup == input$age)
    data
  })
  
  # Static plots
  output$genderPlot <- renderPlot({
    ggplot(filteredData(), aes(x = Sex, fill = factor(Survived))) +
      geom_bar(position = "fill") +
      labs(title = "Survival Rate by Gender", y = "Proportion", fill = "Survived")
  })
  
  output$classPlot <- renderPlot({
    ggplot(filteredData(), aes(x = factor(Pclass), fill = factor(Survived))) +
      geom_bar(position = "fill") +
      labs(title = "Survival Rate by Class", x = "Passenger Class", y = "Proportion", fill = "Survived")
  })
  
  output$ageFacetPlot <- renderPlot({
    ggplot(filteredData(), aes(x = Survived, fill = factor(Survived))) +
      geom_bar() +
      facet_wrap(~AgeGroup) +
      labs(title = "Survival by Age Group", y = "Count", fill = "Survived")
  })
  
  # Info cards
  output$totalPassengers <- renderText({
    nrow(filteredData())
  })
  
  output$survivalRate <- renderText({
    rate <- mean(filteredData()$Survived) * 100
    paste0(round(rate, 1), "%")
  })
  
  # Download filtered data
  output$downloadData <- downloadHandler(
    filename = function() { "titanic_filtered.csv" },
    content = function(file) { write.csv(filteredData(), file, row.names = FALSE) }
  )
  
  # Survival prediction
  observeEvent(input$predictBtn, {
    model <- glm(Survived ~ Sex + Pclass + Age, data = titanic_clean, family = binomial)
    newData <- data.frame(Sex = input$predGender,
                          Pclass = as.numeric(input$predClass),
                          Age = input$predAge)
    prob <- predict(model, newData, type = "response")
    output$predictionResult <- renderText({
      paste("Estimated Survival Probability:", round(prob * 100, 1), "%")
    })
  })
  
  # Story Mode logic
  stage <- reactiveVal(1)
  
  observeEvent(input$nextStage, {
    stage(stage() + 1)
  })
  
  observeEvent(input$prevStage, {
    stage(max(1, stage() - 1))
  })
  output$storyContent <- renderUI({
    if (stage() == 1) {
      tagList(
        h3("Stage 1: Boarding"),
        plotlyOutput("boardingPlot"),
        p("The year is 1912. Families, businessmen, and adventurers gather at the docks. 
           The Titanic, the largest ship ever built, promises luxury and safety. 
           First-class passengers stroll proudly, while third-class families clutch their tickets with hope. 
           Everyone believes this voyage will change their lives forever...")
      )
    } else if (stage() == 2) {
      tagList(
        h3("Stage 2: Demographics"),
        plotlyOutput("demographicsPlot"),
        p("On board, the ship is a floating city. 
           Men in suits, women in elegant dresses, children running through corridors. 
           The age and gender mix tells a story: young dreams, middle-aged ambitions, and elderly wisdom, 
           all sailing together into history...")
      )
    } else if (stage() == 3) {
      tagList(
        h3("Stage 3: The Iceberg"),
        plotlyOutput("survivalPlot"),
        p("April 14th, 1912. A cold night in the Atlantic. 
           Suddenly a jolt. The Titanic has struck an iceberg. 
           Confusion spreads, then panic. 
           Survival now depends not on wealth or dreams, but on fate and chance...")
      )
    } else if (stage() == 4) {
      tagList(
        h3("Stage 4: Lifeboats"),
        plotlyOutput("lifeboatPlot"),
        p("The lifeboats are lowered. 'Women and children first!' echoes across the deck. 
           First-class passengers find space more easily, while many in third-class struggle to reach safety. 
           Choices made in minutes decide who will live to tell the tale...")
      )
    } else {
      tagList(
        h3("Stage 5: Summary"),
        p(paste("Out of", nrow(titanic_clean), "passengers, only",
                sum(titanic_clean$Survived), "survived.")),
        p("The Titanic was meant to be unsinkable, yet it became a symbol of human tragedy. 
           Behind every number is a story of courage, sacrifice, and loss. 
           This dashboard preserves those stories in data, reminding us of the lives forever changed."),
        h4("Prepared by Joseph Ombati (Data Scientist)")
      )
    }
  })
  
  # Story Mode plots with plotly animations
  output$boardingPlot <- renderPlotly({
    plot_ly(titanic_clean, x = ~Pclass, type = "histogram",
            marker = list(color = 'steelblue')) %>%
      layout(title = "Passengers Boarding by Class")
  })
  
  output$demographicsPlot <- renderPlotly({
    plot_ly(titanic_clean, x = ~Age, color = ~Sex, type = "histogram") %>%
      layout(title = "Age and Gender Distribution",
             bargap = 0.05)
  })
  
  output$survivalPlot <- renderPlotly({
    plot_ly(titanic_clean, x = ~Survived, color = ~Sex, type = "histogram") %>%
      layout(title = "Survival Split After Iceberg",
             xaxis = list(title = "Survived (0 = No, 1 = Yes)"),
             yaxis = list(title = "Count"))
  })
  
  output$lifeboatPlot <- renderPlotly({
    plot_ly(titanic_clean, x = ~AgeGroup, color = ~factor(Survived), type = "histogram") %>%
      layout(title = "Survival by Age Group and Gender",
             xaxis = list(title = "Age Group"),
             yaxis = list(title = "Count"))
  })
}

# Run App
shinyApp(ui = ui, server = server)
