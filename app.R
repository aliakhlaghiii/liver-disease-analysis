
library(shiny)
library(ggplot2)
library(dplyr)

data_path <- file.path("data", "indian_liver_patient.csv")

if (!file.exists(data_path)) {
  stop("Dataset not found in the data directory.")
}

features <- c(
  "Total_Bilirubin",
  "Direct_Bilirubin",
  "Alkaline_Phosphotase",
  "Alamine_Aminotransferase",
  "Aspartate_Aminotransferase",
  "Total_Protiens",
  "Albumin",
  "Albumin_and_Globulin_Ratio"
)

df <- read.csv(data_path)

df <- df %>%
  select(Age, Gender, all_of(features), Dataset) %>%
  na.omit() %>%
  mutate(
    Gender = factor(Gender),
    Group = factor(
      Dataset,
      levels = c(1, 2),
      labels = c("Case", "Control")
    )
  )

ui <- fluidPage(
  titlePanel("Liver Disease Biomarker Explorer"),

  sidebarLayout(
    sidebarPanel(
      selectInput(
        "feature",
        "Select Biomarker",
        choices = features,
        selected = "Total_Bilirubin"
      ),

      radioButtons(
        "group",
        "Compare By",
        choices = c(
          "Disease Status" = "Group",
          "Gender" = "Gender"
        ),
        selected = "Group"
      ),

      helpText(
        "Exploratory analysis only. Not intended for clinical diagnosis."
      )
    ),

    mainPanel(
      plotOutput("boxplot"),

      h4("Descriptive Statistics"),
      tableOutput("summary"),

      h4("Statistical Comparison"),
      verbatimTextOutput("test_result")
    )
  )
)

server <- function(input, output, session) {

  output$boxplot <- renderPlot({
    ggplot(
      df,
      aes(
        x = .data[[input$group]],
        y = .data[[input$feature]],
        fill = .data[[input$group]]
      )
    ) +
      geom_boxplot(alpha = 0.8) +
      labs(
        title = paste(input$feature, "by", input$group),
        x = input$group,
        y = input$feature
      ) +
      theme_minimal(base_size = 14) +
      theme(legend.position = "none")
  })

  output$summary <- renderTable({
    df %>%
      group_by(.data[[input$group]]) %>%
      summarise(
        Count = n(),
        Mean = mean(.data[[input$feature]]),
        SD = sd(.data[[input$feature]]),
        Median = median(.data[[input$feature]]),
        IQR = IQR(.data[[input$feature]]),
        .groups = "drop"
      )
  }, digits = 3)

  output$test_result <- renderPrint({
    test_formula <- reformulate(
      input$group,
      response = input$feature
    )

    result <- wilcox.test(
      test_formula,
      data = df,
      exact = FALSE
    )

    print(result)

    cat(
      "\nExploratory comparison. P-values are not adjusted for multiple testing.\n"
    )
  })
}

shinyApp(ui = ui, server = server)
