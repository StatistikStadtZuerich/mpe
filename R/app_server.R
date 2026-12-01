#' The application server-side
#'
#' @param input,output,session Internal parameters for {shiny}.
#'     DO NOT REMOVE.
#' @noRd
app_server <- function(input, output, session) {
  # Your application server logic
  filtered_input <- mod_input_server("input_1")

  # make update dependent on pressing of action button
  observe({
    # download
  
    mod_download_server(
      id = "download_1",
      filtered_data = filtered_input$filtered_data(),
      download_fn = filtered_input$current_inputs$fn_no_ext(),
      selection_string = filtered_input$current_inputs$selection_string(),
      fct_create_excel = ssz_download_excel
    )

    # results
    mod_results_server("results_1", isolate(filtered_input$filtered_data()))

    # Update the Action Button
    updateActionButton(
      session,
      "action_button",
      label = "Erneute Abfrage"
    )
  }) |> bindEvent(input$action_button)
}
