
#

library(shiny)

# Define UI for application that draws a histogram
ui <- fluidPage(

    # Application title
    titlePanel("How long do you need to wait before enjoying your piping hot cup of coffee?"),

    #input ambient temperature
        numericInput(
          inputId = "ambient_temp_input",
          label = "Ambient temperature (°C)",
          value = "0"
        ),
    #output
    h1("Time needed (in minutes)"),
    textOutput("time_needed"),
    br(),
    "This assumes:",
    tags$br(),
    "1. You are cooling your drink from boiling (100°C) to a comfortably drinkable temepature (60°C)",
    tags$br(),
    "2. You are having a standard cup of coffee, which is roughly 12 oz (355 mL) and served in a standard mug with a radius of 4.25cm.",
    tags$br(),
    "3. Standard pressure of 1atm",
    br(),
    h4("Refer to this google sheet: https://docs.google.com/spreadsheets/d/1Yyeft73R2EwDKCvEwC1ziwPtr8UkCWUlHc2-73iXZmQ/edit?usp=sharing")
)

# backend
server <- function(input, output){
  #calculations
  output$time_needed <- renderText({
    A <- 0.0425^2*pi
    C <-4.184*355
    r <-284.16*A/C*60
    T_envir <- input$ambient_temp_input+273
  lawofcooling <- log((333-T_envir)/(373-T_envir))/-r})
}
# Run the application 
shinyApp(ui = ui, server = server)
