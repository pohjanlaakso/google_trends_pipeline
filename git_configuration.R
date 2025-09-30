
# install.packages('usethis')
library(usethis)
library(gitcreds)

use_git_config(
  user.name = 'pohjanlaakso', 
  user.email = 'pohjanlaakso@gmail.com'
  )

use_git()

create_github_token()

personal_access_token <- 'SET TOKEN HERE'

gitcreds_set() # you can see your token here! 

use_github()

# if error, then:
# usethis::edit_r_environ()

# alternative: 
# usethis::edit_r_environ(scope = "project")