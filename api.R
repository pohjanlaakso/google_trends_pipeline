# micro service API

# install.packages('plumber')
library(plumber)

source('data_fetch.R')

function() {
  list(
    status = 'API is running and healthy',
    service_name = 'google trends atlas index service',
    version = '1.0.0',
    data_endpoint = '/data', 
    timestamp = Sys.time()
  )
}

function(res) {
  tryCatch({
    data <- get_atlas_index()
    return(data)
  }, error = function(e) {
    res$status = 500
    list(
      error = 'Service execution failed',
      message = e$message
    )
  })
}