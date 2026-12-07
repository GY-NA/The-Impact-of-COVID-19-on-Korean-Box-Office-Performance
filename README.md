# The Impact of COVID-19 on Korean Box Office Performance
> This study is published in the journal "Culture·Business·Technology", available at https://doi.org/10.54385/cbt.2026.6.2.33

## Research Summary
This study empirically investigates the impact of the COVID-19 pandemic on the Korean theatrical film market. To control for external factors affecting box-office performance, we first extracted the intrinsic preference of individual films using a multiple regression model and then analyzed the determinants of film success based on these intrinsic preference measures. 

## Data
We primarily used data provided by KOFIC.
In this study, we divided the study period into two periods: pre-COVID-19 and post-COVID-19. Based on COVID-19-related developments in Korea, we defined the period from January 1, 2019, to March 21, 2020, as the "pre-COVID-19 period," and the period from March 22, 2020, to July 31, 2022, as the "post-COVID-19 period."
March 22, 2020, was selected as the cutoff date because Korea first implemented enhanced social distancing measures on that date, resulting in restrictions on movie theater operations and social distancing between seats, depending on the region. Therefore, we selected March 22, rather than January 19, when the first COVID-19 case occurred, as the cutoff date.
To assess box office performance, we empirically measure the intrinsic preference for each film. Intrinsic preference refers to audiences' pure preference for a given film, independent of external factors such as weather conditions, screening share, screening month, screening day of the week, and holidays.
To this end, we classified the explanatory factors into film-intrinsic and film-extrinsic factors, as follows.

### Film-Intrinsic Factors
| Variable | Example |
| :---: | --- |
| Genre | Drama, Action, Comedy **&ctdot;** |
| Age Rating | All Ages, Ages 12 and Over, Ages 15 and Over, Adults Only |
| Distributor | Warner Bros. Korea **&ctdot;** |
| Actor | Jang Do-yeon, Song Kang-ho **&ctdot;** |
| Release Month | January, February **&ctdot;** |
| Release Day of the Week | Monday, Tuesday **&ctdot;** |

### Film-Extrinsic Factors
| Variable | Example |
| :---: | --- |
| Daily Temperature | -6.9, 4.3 **&ctdot;** |
| Daily Precipitation | 1.5, 0.0 **&ctdot;** |
| Screen Share | 0.047, 0.003 **&ctdot;** |
| Screening Share | 0.026, 0.001 **&ctdot;** |
| Seat Occupancy Rate | 0.020, 0.001 **&ctdot;** |
| Daily Ranking | 9, 17, 7 **&ctdot;** |
| Screening Duration | 8, 9, 44 **&ctdot;** |
| Squared Screening Duration | 64, 81, 1936 **&ctdot;** |
| Holiday Variable | Jan. 1, Dec. 25 **&ctdot;** |
| Screening Month | January, February **&ctdot;** |
| Screening Day of the Week | Monday, Tuesday **&ctdot;** |
| Ticket Price | 9031.741, 872.267 **&ctdot;** |

## Intrinsic Preference Estimation Model
To estimate the intrinsic preference for each film, we employ multiple regression analysis, specifically a fixed effects model.
Since ticket prices may vary depending on the film, seat, and theater, box office revenue has limitations as an objective measure of box office performance. Therefore, we use the total daily audience count as an indicator of box office performance.
The model is formulated as follows:

$$ \ln(viewer_{it})= \gamma_i + \beta \boldsymbol{X}_{it}+\varepsilon_{it}$$

Where $i$ indexes the 633 films, and $t$ represents daily dates from January 1, 2019, to July 31, 2022. $viewer_{it}$ represents the daily audience count for film $i$ on date $t$, and $\gamma_i$ denotes the film-specific fixed effect, representing the intrinsic preference for each of the 633 films. $\beta \boldsymbol{X}$ represents the effects of the variables controlled for to identify the pure preference for each film, where $\boldsymbol{X}$ includes all external factors. Finally, $\varepsilon_{it}$ denotes the error term.

## Film Attribute Selection and Pre- and Post-COVID-19 Comparison
After estimating the intrinsic preference for each film, we employ LASSO to select only the key variables.
For the attributes selected through LASSO, we analyze changes in the mean and variance of intrinsic preference between the pre-COVID-19 and post-COVID-19 periods using t-tests and F-tests, respectively.
