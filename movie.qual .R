#movie.qual을 구하기 위한 lm
#(일자별로)변동이 없는 변수들로 만든거
library(glmnet)
library(dplyr)
require(methods)
options(max.print = 10000)

rm("b1", "b2", "b3", "b4", "b5")
rm("MCode1", "MCode2", "MCode3", "MCode4", "MCode5", "MCode6","MCode7","i", "x", "date_month", "datemonth.Code", "Holiday")
rm("Date_weekday", "Date_weekday.Code", "open_month", "Open_weekday", "Open_weekday.Code", "openmonth.Code")

####변동이 있는(날짜별로)데이터들만 1차적인 lm돌리기####
movie_change_data <- MDataAll3[ ,c(3,5,7,11,15,83,84,86:89,90:722,743:761)]  
#salses.x 제외하고 스크린수,좌석수,상영수는 per로만 넣은 것이다.
out = lm(log(Viewer.x+1)~. , movie_change_data)
summary(out) #0.9474 


###
sum_out=summary(out)
MDataAll4 = unique(MDataAll2[,c("Name.Code","Rate.Code","Genre_Drama",
                                "Genre_Action","Genre_Animation", "Genre_Adventure", "Genre_Thriller", 
                                "Genre_Comedy", "Genre_Melo.Romance", "Genre_Fantasy", "Genre_Crime", "Genre_SF", 
                                "Genre_fear.Horror", "Genre_mystery", "Genre_family",  
                                "Act_JeonDoyoun","Act_SongKangho","Act_BaeYongjoon","Act_AhnSungki",
                                "Act_SeolKyunggu","Act_SonYejin","Act_KimHyesoo","Act_JangDonggun",
                                "Act_LeeByunghun","Act_HaJiwon","Act_JungJiHoon","Act_WonBin","Act_KangDongwon",
                                "Act_ParkHaeil","Act_KimHaneul","Act_GongYoo","Act_SongJoongKi","Act_HaJungwoo",
                                "Act_RyuSeungryong","Act_ChoiMinsik","Act_YooAhin","Act_HwangJungmin",
                                "Act_JunJihyun","Act_YooHaeJin","Act_MaDongseok","Act_JuJiHoon","Act_JoJinwoong",
                                "Act_JungWoosung","Act_LeeJungjae","Act_YoonYeojung","Dist_WarnerBrothersKorea",
                                "Dist_WaltDisneyCompanyKoreaLimited","Dist_CJEM","Dist_UniversalPicturesInternationalKorea",
                                "Dist_JNCMediaGroup","Dist_LotteCultureWorks","Dist_NextEntertainmentWorld","Dist_ClapEntertainment",
                                "Dist_SonyPictures","Dist_TCO","Dist_Megabox","Dist_JU","Dist_WideRelease",
                                "Dist_LittleBigPictures","Dist_AnyPlus","Dist_CJCGV","Dist_Showbox","Dist_PopEntertainment",
                                "Dist_20thCenturyFoxKorea" , "Dist_AceMakerMovieWorks","Dist_ISU","Open_weekday.Code", "openmonth.Code")])

length(sum_out$coefficients)
sum_out$coefficients
reg1_result = data.frame(Name.Code=1:632, Movie.Qual=sum_out$coefficients[c(12:643),1])

MDataAll5 = merge(MDataAll4, reg1_result, by="Name.Code", all.x=TRUE)
MDataAll5[633,"Movie.Qual"] = 0
hist(MDataAll5$Movie.Qual)
min(MDataAll5$Movie.Qual)

library(fastDummies)
MDataAll6 = dummy_cols(.data = MDataAll5, select_columns = c("Rate.Code", "openmonth.Code", "Open_weekday.Code"), remove_first_dummy = FALSE)

MDataAll6$Rate.Code=NULL
MDataAll6$openmonth.Code=NULL
MDataAll6$Open_weekday.Code=NULL
