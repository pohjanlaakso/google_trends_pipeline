
# empty the environment from clutter
rm(list=ls())

#install.packages('gtrendsR')
library(gtrendsR)
library(tidyr)

#'@param hakusana the keyword for 
#'@return A data frame with date and hits
# query for google search results
simple_search <- function(hakusana) {
  tryCatch({
    intermediate <- gtrends(
      keyword = hakusana,
      geo = 'FI',
      time = 'all',
      gprop = 'web'
    )
    if(is.null(intermediate$interest_over_time)) {
      warning(paste('No data returned for: ', hakusana))
      return (NULL)
    }
    return(intermediate$interest_over_time)
  }, error = function(e) {
    warning(paste('Error fetching data for: ', hakusana, ':', e$message))
    return(NULL)
  })
}

# fetch data
kulutusluotto <- simple_search('kulutusluotto'); plot(kulutusluotto$date, kulutusluotto$hits, type = 'l', las = 2)
autot <- simple_search('käytetty auto'); plot(autot$date, autot$hits, type = 'l', las = 2)
lainalaskuri <- simple_search('lainalaskuri'); plot(lainalaskuri$date, lainalaskuri$hits, type = 'l', las = 2)
remontti <- simple_search('remontti'); plot(remontti$date, remontti$hits, type = 'l', las = 2)
konkurssi <- simple_search('konkurssi'); plot(konkurssi$date, konkurssi$hits, type = 'l', las = 2)

head(konkurssi); nrow(konkurssi)
head(autot); nrow(autot)

# merge

all_dfs <- list(autot[, 1:2], remontti[, 1:2], kulutusluotto[, 1:2], lainalaskuri[, 1:2], konkurssi[, 1:2])

merged_df <- Reduce(
  function(x, y) merge(x, y, by = 'date', all = F),
  all_dfs
)

colnames(merged_df) <- c('date','autot', 'remontti', 'kulutusluotto', 'lainalaskuri', 'konkurssi')

# combined column for prediction
atlas <- rowMeans(merged_df[,-1])
plot(merged_df$date, atlas, type = 'l', las = 2)

# next up: make it a production CI/CD ML model with docker and github actions.
