#####막대그래프####
## 개봉요일 이름 설정
day_labels <- c("월요일", "화요일", "수요일", "목요일", "금요일", "토요일", "일요일")

## before / after 데이터를 하나로 합치기
D1_day_all <- rbind(
  data.frame(
    Movie.Qual = D1_0$Movie.Qual,
    period = factor("COVID-19 전", levels = c("COVID-19 전", "COVID-19 후")),
    weekday = factor(D1_0$Open_weekday.Code, levels = 1:7, labels = day_labels)
  ),
  data.frame(
    Movie.Qual = D1_1$Movie.Qual,
    period = factor("COVID-19 후", levels = c("COVID-19 전", "COVID-19 후")),
    weekday = factor(D1_1$Open_weekday.Code, levels = 1:7, labels = day_labels)
  )
)

sum(is.na(D1_day_all))

## 개봉요일별 평균
D1_day_mean <- tapply(
  D1_day_all$Movie.Qual,
  list(D1_day_all$weekday, D1_day_all$period),
  mean
)

## 개봉요일별 분산
D1_day_var <- tapply(
  D1_day_all$Movie.Qual,
  list(D1_day_all$weekday, D1_day_all$period),
  var
)

D1_day_mean
D1_day_var

png("weekday_mean_variance_barplot2.png", width = 1400, height = 600)

par(mfrow = c(1, 2))

barplot(
  t(D1_day_mean),
  beside = TRUE,
  main = "개봉요일별 내재적 선호도의 평균",
  xlab = "개봉요일",
  ylab = "내재적 선호도의 평균",
  names.arg = rownames(D1_day_mean),
  col = c("black", "gray"),
  ylim = c(min(D1_day_mean, na.rm = TRUE) - 0.5,
           max(D1_day_mean, na.rm = TRUE) + 0.5),
  cex.main = 2,
  cex.lab = 1.5,
  cex.axis = 1.5,
  cex.names = 1.5
)

abline(h = 0, lty = 2)

legend(
  "topleft",
  legend = c("COVID-19 전", "COVID-19 후"),
  fill = c("black", "gray"),
  cex = 1.2,
  bty = "o",
  bg = "white"
)

barplot(
  t(D1_day_var),
  beside = TRUE,
  main = "개봉요일별 내재적 선호도의 분산",
  xlab = "개봉요일",
  ylab = "내재적 선호도의 분산",
  names.arg = rownames(D1_day_var),
  col = c("black", "gray"),
  ylim = c(0, max(D1_day_var, na.rm = TRUE) + 0.5),
  cex.main = 2,
  cex.lab = 1.5,
  cex.axis = 1.5,
  cex.names = 1.5
)

legend(
  "topleft",
  legend = c("COVID-19 전", "COVID-19 후"),
  fill = c("black", "gray"),
  cex = 1.2,
  bty = "o",
  bg = "white"
)

dev.off()


####박스플랏####

D1_day_selected <- D1_day_all[
  D1_day_all$weekday %in% c("수요일", "금요일", "토요일"),
]

y_range <- range(D1_day_selected$Movie.Qual, na.rm = TRUE)

png("weekday_selected_boxplot2.png", width = 1400, height = 500)

par(mfrow = c(1, 3), mar = c(4, 4, 3, 1))

boxplot(
  Movie.Qual ~ period,
  data = D1_day_selected[D1_day_selected$weekday == "수요일", ],
  main = "수요일 개봉",
  xlab = "",
  ylab = "내재적 선호도",
  ylim = y_range,
  col = c("white", "gray"),
  names = c("COVID-19 전", "COVID-19 후"),
  cex.main = 2,
  cex.lab = 1.5,
  cex.axis = 1.5
)

boxplot(
  Movie.Qual ~ period,
  data = D1_day_selected[D1_day_selected$weekday == "금요일", ],
  main = "금요일 개봉",
  xlab = "",
  ylab = "내재적 선호도",
  ylim = y_range,
  col = c("white", "gray"),
  names = c("COVID-19 전", "COVID-19 후"),
  cex.main = 2,
  cex.lab = 1.5,
  cex.axis = 1.5
)

boxplot(
  Movie.Qual ~ period,
  data = D1_day_selected[D1_day_selected$weekday == "토요일", ],
  main = "토요일 개봉",
  xlab = "",
  ylab = "내재적 선호도",
  ylim = y_range,
  col = c("white", "gray"),
  names = c("COVID-19 전", "COVID-19 후"),
  cex.main = 2,
  cex.lab = 1.5,
  cex.axis = 1.5
)

par(mfrow = c(1, 1))

dev.off()
