
# install.packages('usethis')
library(usethis)
library(gitcreds)

use_git_config(
  user.name = 'pohjanlaakso', 
  user.email = 'pohjanlaakso@gmail.com'
  )

use_git()

create_github_token()

personal_access_token <- 'INSERT TOKEN HERE'

gitcreds_set()

use_github()
