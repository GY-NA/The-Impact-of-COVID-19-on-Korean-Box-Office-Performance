#####분산####
##기준1##
##LASSO 선택 변수만 F-test
##D1_0 = before, D1_1 = after
##F값 = after / before 분산비

#전체
ft_total <- var.test(D1_1$Movie.Qual, D1_0$Movie.Qual)

#장르
#애니메이션
ft_genre_animation <- var.test(D1_A3_1$Movie.Qual, D1_A3_0$Movie.Qual)

#판타지
ft_genre_fantasy <- var.test(D1_A8_1$Movie.Qual, D1_A8_0$Movie.Qual)

#가족
ft_genre_family <- var.test(D1_A13_1$Movie.Qual, D1_A13_0$Movie.Qual)


#배급사
#워너브라더스코리아
ft_dist_warner <- var.test(D1_ADist1_1$Movie.Qual, D1_ADist1_0$Movie.Qual)

#CJ E&M
ft_dist_cjem <- var.test(D1_ADist2_1$Movie.Qual, D1_ADist2_0$Movie.Qual)

#유니버설픽쳐스인터내셔널코리아
ft_dist_universal <- var.test(D1_ADist3_1$Movie.Qual, D1_ADist3_0$Movie.Qual)

#애니플러스
ft_dist_anyplus <- var.test(D1_ADist4_1$Movie.Qual, D1_ADist4_0$Movie.Qual)

#CJ CGV
#ft_dist_cjcgv <- var.test(D1_ADist5_1$Movie.Qual, D1_ADist5_0$Movie.Qual)

#쇼박스
ft_dist_showbox <- var.test(D1_ADist6_1$Movie.Qual, D1_ADist6_0$Movie.Qual)

#이십세기폭스코리아
ft_dist_20th <- var.test(D1_ADist7_1$Movie.Qual, D1_ADist7_0$Movie.Qual)


#개봉월
#2월
ft_month_2 <- var.test(D1_Amonth2_1$Movie.Qual, D1_Amonth2_0$Movie.Qual)

#6월
ft_month_6 <- var.test(D1_Amonth6_1$Movie.Qual, D1_Amonth6_0$Movie.Qual)

#7월
ft_month_7 <- var.test(D1_Amonth7_1$Movie.Qual, D1_Amonth7_0$Movie.Qual)

#10월
ft_month_10 <- var.test(D1_Amonth10_1$Movie.Qual, D1_Amonth10_0$Movie.Qual)

#11월
ft_month_11 <- var.test(D1_Amonth11_1$Movie.Qual, D1_Amonth11_0$Movie.Qual)

#12월
ft_month_12 <- var.test(D1_Amonth12_1$Movie.Qual, D1_Amonth12_0$Movie.Qual)


#개봉요일
#수요일
ft_day_wed <- var.test(D1_Aday3_1$Movie.Qual, D1_Aday3_0$Movie.Qual)

#금요일
ft_day_fri <- var.test(D1_Aday5_1$Movie.Qual, D1_Aday5_0$Movie.Qual)

#토요일
ft_day_sat <- var.test(D1_Aday6_1$Movie.Qual, D1_Aday6_0$Movie.Qual)


D1_selected_ftest <- data.frame(
  구분 = c(
    "전체",
    "장르", "장르", "장르",
    "배급사", "배급사", "배급사", "배급사", "배급사", "배급사",
    "개봉월", "개봉월", "개봉월", "개봉월", "개봉월", "개봉월",
    "개봉요일", "개봉요일", "개봉요일"
  ),
  
  항목 = c(
    "전체",
    "애니메이션", "판타지", "가족",
    "워너브라더스코리아", "CJ E&M", "유니버설픽쳐스인터내셔널코리아",
    "애니플러스", "쇼박스", "이십세기폭스코리아",
    "2월", "6월", "7월", "10월", "11월", "12월",
    "수요일", "금요일", "토요일"
  ),
  
  F값_after_before = c(
    ft_total$statistic,
    ft_genre_animation$statistic,
    ft_genre_fantasy$statistic,
    ft_genre_family$statistic,
    ft_dist_warner$statistic,
    ft_dist_cjem$statistic,
    ft_dist_universal$statistic,
    ft_dist_anyplus$statistic,
    ft_dist_showbox$statistic,
    ft_dist_20th$statistic,
    ft_month_2$statistic,
    ft_month_6$statistic,
    ft_month_7$statistic,
    ft_month_10$statistic,
    ft_month_11$statistic,
    ft_month_12$statistic,
    ft_day_wed$statistic,
    ft_day_fri$statistic,
    ft_day_sat$statistic
  ),
  
  p_value = c(
    ft_total$p.value,
    ft_genre_animation$p.value,
    ft_genre_fantasy$p.value,
    ft_genre_family$p.value,
    ft_dist_warner$p.value,
    ft_dist_cjem$p.value,
    ft_dist_universal$p.value,
    ft_dist_anyplus$p.value,
    ft_dist_showbox$p.value,
    ft_dist_20th$p.value,
    ft_month_2$p.value,
    ft_month_6$p.value,
    ft_month_7$p.value,
    ft_month_10$p.value,
    ft_month_11$p.value,
    ft_month_12$p.value,
    ft_day_wed$p.value,
    ft_day_fri$p.value,
    ft_day_sat$p.value
  )
)

D1_selected_ftest$F값_after_before <- round(D1_selected_ftest$F값_after_before, 3)
D1_selected_ftest$p_value <- round(D1_selected_ftest$p_value, 4)

D1_selected_ftest

write.csv(
  D1_selected_ftest,
  "D1_selected_ftest_result.csv",
  row.names = FALSE,
  fileEncoding = "CP949"
)

####평균####
##기준1##
##LASSO 선택 변수만 t-test
##D1_0 = before, D1_1 = after
##t-test 방향: after - before
##CJ CGV는 데이터 문제로 제외

#전체
tt_total <- t.test(D1_1$Movie.Qual, D1_0$Movie.Qual)


#장르
#애니메이션
tt_genre_animation <- t.test(D1_A3_1$Movie.Qual, D1_A3_0$Movie.Qual)

#판타지
tt_genre_fantasy <- t.test(D1_A8_1$Movie.Qual, D1_A8_0$Movie.Qual)

#가족
tt_genre_family <- t.test(D1_A13_1$Movie.Qual, D1_A13_0$Movie.Qual)


#배급사
#워너브라더스코리아
tt_dist_warner <- t.test(D1_ADist1_1$Movie.Qual, D1_ADist1_0$Movie.Qual)

#CJ E&M
tt_dist_cjem <- t.test(D1_ADist2_1$Movie.Qual, D1_ADist2_0$Movie.Qual)

#유니버설픽쳐스인터내셔널코리아
tt_dist_universal <- t.test(D1_ADist3_1$Movie.Qual, D1_ADist3_0$Movie.Qual)

#애니플러스
tt_dist_anyplus <- t.test(D1_ADist4_1$Movie.Qual, D1_ADist4_0$Movie.Qual)

#쇼박스
tt_dist_showbox <- t.test(D1_ADist6_1$Movie.Qual, D1_ADist6_0$Movie.Qual)

#이십세기폭스코리아
tt_dist_20th <- t.test(D1_ADist7_1$Movie.Qual, D1_ADist7_0$Movie.Qual)


#개봉월
#2월
tt_month_2 <- t.test(D1_Amonth2_1$Movie.Qual, D1_Amonth2_0$Movie.Qual)

#6월
tt_month_6 <- t.test(D1_Amonth6_1$Movie.Qual, D1_Amonth6_0$Movie.Qual)

#7월
tt_month_7 <- t.test(D1_Amonth7_1$Movie.Qual, D1_Amonth7_0$Movie.Qual)

#10월
tt_month_10 <- t.test(D1_Amonth10_1$Movie.Qual, D1_Amonth10_0$Movie.Qual)

#11월
tt_month_11 <- t.test(D1_Amonth11_1$Movie.Qual, D1_Amonth11_0$Movie.Qual)

#12월
tt_month_12 <- t.test(D1_Amonth12_1$Movie.Qual, D1_Amonth12_0$Movie.Qual)


#개봉요일
#수요일
tt_day_wed <- t.test(D1_Aday3_1$Movie.Qual, D1_Aday3_0$Movie.Qual)

#금요일
tt_day_fri <- t.test(D1_Aday5_1$Movie.Qual, D1_Aday5_0$Movie.Qual)

#토요일
tt_day_sat <- t.test(D1_Aday6_1$Movie.Qual, D1_Aday6_0$Movie.Qual)


##결과표 생성
D1_selected_ttest <- data.frame(
  구분 = c(
    "전체",
    "장르", "장르", "장르",
    "배급사", "배급사", "배급사", "배급사", "배급사", "배급사",
    "개봉월", "개봉월", "개봉월", "개봉월", "개봉월", "개봉월",
    "개봉요일", "개봉요일", "개봉요일"
  ),
  
  항목 = c(
    "전체",
    "애니메이션", "판타지", "가족",
    "워너브라더스코리아", "CJ E&M", "유니버설픽쳐스인터내셔널코리아",
    "애니플러스", "쇼박스", "이십세기폭스코리아",
    "2월", "6월", "7월", "10월", "11월", "12월",
    "수요일", "금요일", "토요일"
  ),
  
  평균차이_after_before = c(
    mean(D1_1$Movie.Qual, na.rm = TRUE) - mean(D1_0$Movie.Qual, na.rm = TRUE),
    
    mean(D1_A3_1$Movie.Qual, na.rm = TRUE) - mean(D1_A3_0$Movie.Qual, na.rm = TRUE),
    mean(D1_A8_1$Movie.Qual, na.rm = TRUE) - mean(D1_A8_0$Movie.Qual, na.rm = TRUE),
    mean(D1_A13_1$Movie.Qual, na.rm = TRUE) - mean(D1_A13_0$Movie.Qual, na.rm = TRUE),
    
    mean(D1_ADist1_1$Movie.Qual, na.rm = TRUE) - mean(D1_ADist1_0$Movie.Qual, na.rm = TRUE),
    mean(D1_ADist2_1$Movie.Qual, na.rm = TRUE) - mean(D1_ADist2_0$Movie.Qual, na.rm = TRUE),
    mean(D1_ADist3_1$Movie.Qual, na.rm = TRUE) - mean(D1_ADist3_0$Movie.Qual, na.rm = TRUE),
    mean(D1_ADist4_1$Movie.Qual, na.rm = TRUE) - mean(D1_ADist4_0$Movie.Qual, na.rm = TRUE),
    mean(D1_ADist6_1$Movie.Qual, na.rm = TRUE) - mean(D1_ADist6_0$Movie.Qual, na.rm = TRUE),
    mean(D1_ADist7_1$Movie.Qual, na.rm = TRUE) - mean(D1_ADist7_0$Movie.Qual, na.rm = TRUE),
    
    mean(D1_Amonth2_1$Movie.Qual, na.rm = TRUE) - mean(D1_Amonth2_0$Movie.Qual, na.rm = TRUE),
    mean(D1_Amonth6_1$Movie.Qual, na.rm = TRUE) - mean(D1_Amonth6_0$Movie.Qual, na.rm = TRUE),
    mean(D1_Amonth7_1$Movie.Qual, na.rm = TRUE) - mean(D1_Amonth7_0$Movie.Qual, na.rm = TRUE),
    mean(D1_Amonth10_1$Movie.Qual, na.rm = TRUE) - mean(D1_Amonth10_0$Movie.Qual, na.rm = TRUE),
    mean(D1_Amonth11_1$Movie.Qual, na.rm = TRUE) - mean(D1_Amonth11_0$Movie.Qual, na.rm = TRUE),
    mean(D1_Amonth12_1$Movie.Qual, na.rm = TRUE) - mean(D1_Amonth12_0$Movie.Qual, na.rm = TRUE),
    
    mean(D1_Aday3_1$Movie.Qual, na.rm = TRUE) - mean(D1_Aday3_0$Movie.Qual, na.rm = TRUE),
    mean(D1_Aday5_1$Movie.Qual, na.rm = TRUE) - mean(D1_Aday5_0$Movie.Qual, na.rm = TRUE),
    mean(D1_Aday6_1$Movie.Qual, na.rm = TRUE) - mean(D1_Aday6_0$Movie.Qual, na.rm = TRUE)
  ),
  
  t값 = c(
    as.numeric(tt_total$statistic),
    
    as.numeric(tt_genre_animation$statistic),
    as.numeric(tt_genre_fantasy$statistic),
    as.numeric(tt_genre_family$statistic),
    
    as.numeric(tt_dist_warner$statistic),
    as.numeric(tt_dist_cjem$statistic),
    as.numeric(tt_dist_universal$statistic),
    as.numeric(tt_dist_anyplus$statistic),
    as.numeric(tt_dist_showbox$statistic),
    as.numeric(tt_dist_20th$statistic),
    
    as.numeric(tt_month_2$statistic),
    as.numeric(tt_month_6$statistic),
    as.numeric(tt_month_7$statistic),
    as.numeric(tt_month_10$statistic),
    as.numeric(tt_month_11$statistic),
    as.numeric(tt_month_12$statistic),
    
    as.numeric(tt_day_wed$statistic),
    as.numeric(tt_day_fri$statistic),
    as.numeric(tt_day_sat$statistic)
  ),
  
  p_value = c(
    tt_total$p.value,
    
    tt_genre_animation$p.value,
    tt_genre_fantasy$p.value,
    tt_genre_family$p.value,
    
    tt_dist_warner$p.value,
    tt_dist_cjem$p.value,
    tt_dist_universal$p.value,
    tt_dist_anyplus$p.value,
    tt_dist_showbox$p.value,
    tt_dist_20th$p.value,
    
    tt_month_2$p.value,
    tt_month_6$p.value,
    tt_month_7$p.value,
    tt_month_10$p.value,
    tt_month_11$p.value,
    tt_month_12$p.value,
    
    tt_day_wed$p.value,
    tt_day_fri$p.value,
    tt_day_sat$p.value
  )
)

D1_selected_ttest$평균차이_after_before <- round(D1_selected_ttest$평균차이_after_before, 3)
D1_selected_ttest$t값 <- round(D1_selected_ttest$t값, 3)
D1_selected_ttest$p_value <- round(D1_selected_ttest$p_value, 4)

D1_selected_ttest

write.csv(
  D1_selected_ttest,
  "D1_selected_ttest_result.csv",
  row.names = FALSE,
  fileEncoding = "CP949"
)
