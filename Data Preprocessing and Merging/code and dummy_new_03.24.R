#변수명 변경
colnames(MDataAll) = c("Date","Name","Scr","ScrPer","Play","PlayPer","Seat","SeatPer",
                       "SeatPerSold","Sales.x","SalesInc","Viewer.x","ViewerInc","SalesCum",
                       "ViewerCum","RankDaily","Open","Dist","Rate","Genre","Direc","Act","Sales.y",
                       "Viewer.y","Genre_Drama","Genre_Action","Genre_Animation","Genre_Adventure",
                       "Genre_Thriller","Genre_Comedy","Genre_Melo.Romance","Genre_Fantasy",
                       "Genre_Crime","Genre_SF","Genre_fear.Horror","Genre_mystery","Genre_family",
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
                       "Dist_20thCenturyFoxKorea","Dist_AceMakerMovieWorks","Dist_ISU","Covid_degree","Temp.dif",
                       "Ticket.Price","open_month","date_year","date_month","Rain")

#공휴일 추가가
library(readxl)
setwd(r"(C:\Users\user\Desktop\논문\data)")
Holiday=read_excel("./Holiday_data.xlsx")
MDataAll=merge(x=MDataAll,y=Holiday,by="Date",all.x=TRUE)
MDataAll$Holiday[is.na(MDataAll$Holiday)]=0

#개봉일전에 상영한 것 제외
x<-{}
for(i in 1:length(MDataAll$Date)) {
  if(MDataAll$Date[i] < MDataAll$Open[i]) {
    x<- c(x,i)
  }
}
MDataAll2 <- MDataAll[-x, ]

#a<-unique(MDataAll$Name)
#b<-unique(MDataAll2$Name)
#all.equal(a,b)
#a<-sort(a)
#b<-sort(b)
#all.equal(a,b)
#d.a<-as.data.frame(a)
#d.b<-as.data.frame(b)

#오류일으키는 biaf~영화 삭제(5개)
b1<-{}
for(i in  1:length(MDataAll2$Name)) {
  if(MDataAll2$Name[i] == "BIAF2020BIAF클래식") {
    b1<-c(b1,i)
  }
}
MDataAll2 <- MDataAll2[-b1,]

b2<-{}
for(i in  1:length(MDataAll2$Name)) {
  if(MDataAll2$Name[i] == "BIFAN2019판타스틱단편걸작선1") {
    b2<-c(b2,i)
  }
}
MDataAll2 <- MDataAll2[-b2,]

b3<-{}
for(i in  1:length(MDataAll2$Name)) {
  if(MDataAll2$Name[i] == "BIFAN2020판타스틱단편걸작선1") {
    b3<-c(b3,i)
  }
}
MDataAll2 <- MDataAll2[-b3,]

b4<-{}
for(i in  1:length(MDataAll2$Name)) {
  if(MDataAll2$Name[i] == "BIFAN2021판타스틱단편걸작선1") {
    b4<-c(b4,i)
  }
}
MDataAll2 <- MDataAll2[-b4,]

b5<-{}
for(i in  1:length(MDataAll2$Name)) {
  if(MDataAll2$Name[i] == "BIFAN2022부천초이스:단편1") {
    b5<-c(b5,i)
  }
}
MDataAll2 <- MDataAll2[-b5,]


#요일추가 및 코드화
MDataAll2$Date_weekday <- weekdays(MDataAll2$Date)
MDataAll2$Open_weekday <- weekdays(MDataAll2$Open)

unique(MDataAll2$Date_weekday)
Date_weekday.Code = c(1,2,3,4,5,6,7)
Date_weekday = c("월요일", "화요일", "수요일", "목요일","금요일", "토요일", "일요일")
MCode1=data.frame(Date_weekday.Code,Date_weekday)
MDataAll2=merge(x=MDataAll2,y=MCode1,by="Date_weekday",all.x=TRUE)
MDataAll2$Date_weekday=NULL

unique(MDataAll2$Open_weekday)
Open_weekday.Code = c(1,2,3,4,5,6,7)
Open_weekday = c("월요일", "화요일", "수요일", "목요일","금요일", "토요일", "일요일")
MCode2=data.frame(Open_weekday.Code,Open_weekday)
MDataAll2=merge(x=MDataAll2,y=MCode2,by="Open_weekday",all.x=TRUE)
MDataAll2$Open_weekday=NULL

#개봉일로부터 상영일이 몇일 지났는지
for(i in 1:length(MDataAll2$Date)) {
  MDataAll2$term[i] <- MDataAll2$Date[i] - MDataAll2$Open[i]
}

#term의 제곱
MDataAll2$term2 <- MDataAll2$term^2

#문자로 되어있는 데이터 더미화
#영화이름
unique(MDataAll2$Name)
MCode3=data.frame(Name.Code=1:633,Name=sort(unique(MDataAll2$Name)))
MDataAll2=merge(x=MDataAll2,y=MCode3,by="Name",all.x=TRUE)
MDataAll2$Name=NULL

#등급
unique(MDataAll2$Rate)
#여기서 ""은 데이터가 없는 것에 해당
MCode4=data.frame(Rate.Code=1:4,Rate=sort(unique(MDataAll2$Rate)))
MDataAll2=merge(x=MDataAll2,y=MCode4,by="Rate",all.x=TRUE)
MDataAll2$Rate=NULL

#코로나 정도
unique(MDataAll2$Covid_degree)
MCode5=data.frame(Covid.Code=1:4,Covid_degree=sort(unique(MDataAll2$Covid_degree)))
MDataAll2=merge(x=MDataAll2,y=MCode5,by="Covid_degree",all.x=TRUE)
MDataAll2$Covid_degree=NULL

#개봉월 #1월 1이 대응하지 않는 데 이걸 바꿀 수 있으려나...?
unique(MDataAll$open_month)
openmonth.Code = c(1,2,3,4,5,6,7,8,9,10,11,12)
open_month = c("1월", "2월", "3월", "4월","5월", "6월", "7월", "8월","9월", "10월", "11월", "12월")
MCode6=data.frame(openmonth.Code,open_month)
MDataAll2=merge(x=MDataAll2,y=MCode6,by="open_month",all.x=TRUE)
MDataAll2$open_month=NULL

#상영월
unique(MDataAll$date_month)
datemonth.Code = c(1,2,3,4,5,6,7,8,9,10,11,12)
date_month = c("1월", "2월", "3월", "4월","5월", "6월", "7월", "8월","9월", "10월", "11월", "12월")
MCode7=data.frame(datemonth.Code,date_month)
MDataAll2=merge(x=MDataAll2,y=MCode7,by="date_month",all.x=TRUE)
MDataAll2$date_month=NULL

#한글로 구성된 데이터 삭제
MDataAll2$Dist=NULL
MDataAll2$Genre=NULL
MDataAll2$Act=NULL
MDataAll2$Direc=NULL
#MDataAll$Date<MDataAll$Open

#새로 코드 생성한 것들의 더미화
#install.packages("fastDummies")
library(fastDummies)

MDataAll3 = dummy_cols(.data = MDataAll2, select_columns = c("Name.Code", "Rate.Code", "Covid.Code", "openmonth.Code", "datemonth.Code", "Date_weekday.Code", "Open_weekday.Code"), remove_first_dummy = FALSE)

MDataAll3$Name.Code=NULL
MDataAll3$Rate.Code=NULL
MDataAll3$Covid.Code=NULL
MDataAll3$openmonth.Code=NULL
MDataAll3$datemonth.Code=NULL
MDataAll3$Date_weekday.Code=NULL
MDataAll3$Open_weekday.Code=NULL
#요일 데이터 아직 제대로 안들어가 있음 -> 이제 된 듯
