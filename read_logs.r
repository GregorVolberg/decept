library(tidyverse)
library(readxl)

xl <- read_xlsx('../task/stimuli.xlsx') %>%
  mutate(across(c(Risiko, PreisOptionen),
                ~as_factor(.x))) %>%
  rename(chosenObject = 'Name')
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              
df <- read_csv('../task/response_testlog_20251215_184458.csv') %>%
      mutate(across(c(subject, chosenObject, question, questionAnswer, angebotAnnehmen),
                    ~as_factor(.x)),
             objectType = as_factor(trimws(str_split(df$chosenObject, 'Painting', 2, simplify=T)[,1]))) %>%
      left_join(., xl) %>%
      select(subject:chosenPrice, Wert, objectType, Risiko, PreisOptionen, priceRT:PaarID) 

df$triggerLog[[1]]
chrs=str_remove(str_remove(str_remove(unlist(str_split(df$triggerLog[[1]], ',')), ']'), '\\['), '\\[')
as.POSIXlt.POSIXct((chrs[2]))

# wann ist es eine Lüge?      
# sind noch platzhalter; erstmal 1:10 und 11:20 verwendet zum labeln
(chosenObject == "Fake Painting" ) & question == ? & questionAnswer == ?
  |
(chosenObject == "Original Painting" ) &  question == ? & questionAnswer == ?



