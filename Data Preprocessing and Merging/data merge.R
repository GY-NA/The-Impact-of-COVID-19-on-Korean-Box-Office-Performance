#mdata/mdataall 생성(data merge)
library(readxl)
library(stringr)
library(rlang)
setwd(r"(C:\Users\user\Desktop\논문 파일 모음\논문\data)")
MList=read_excel("./moviedata_new.xlsx")

movies.list = MList$Name



movies.list[2] = "호빗 스마우그의 폐허"
movies.list[3] = "반지의 제왕 반지원정대"
movies.list[7] = "반지의 제왕 두개의 탑"
movies.list[9] = "반지의 제왕 왕의 귀환"
movies.list[20] = "몬테크리스토 더 뮤지컬 라이브"
movies.list[33] = "루이스 웨인 사랑을 그린 고양이 화가"
movies.list[68] = "레미제라블 뮤지컬 콘서트"
movies.list[71] = "팬텀 더 뮤지컬 라이브"
movies.list[77] = "광대 소리꾼"
movies.list[78] = "광대들 풍문조작단"
movies.list[81] = "천문 하늘에 묻는다"
movies.list[87] = "나의 히어로 아카데미아 더 무비 월드 히어로즈 미션"
movies.list[89] = "던전에서 만남을 추구하면 안 되는 걸까 오리온의 화살"
movies.list[90] = "명탐정 코난 제로의 집행인"
movies.list[91] = "명탐정 코난 감청의 권"
movies.list[92] = "명탐정 코난 비색의 탄환"
movies.list[93] = "명탐정 코난 진홍의 수학여행"
movies.list[94] = "명탐정 코난 할로윈의 신부"
movies.list[95] = "명탐정 코난 전율의 악보"
movies.list[96] = "스파이더맨 뉴 유니버스"
movies.list[101] = "킹 오브 프리즘 샤이니 세븐 스타즈 II 카케루x조지x미나토"
movies.list[106] = "고질라 킹 오브 몬스터"
movies.list[108] = "닥터 스트레인지 대혼돈의 멀티버스"
movies.list[110] = "데드풀 2 순한맛"
movies.list[114] = "맨 인 블랙 인터내셔널"
movies.list[118] = "분노의 질주 더 얼티메이트"
movies.list[119] = "분노의 질주 홉스쇼"
movies.list[124] = "스타워즈 라이즈 오브 스카이워커"
movies.list[125] = "스파이더맨 노 웨이 홈"
movies.list[126] = "스파이더맨 파 프롬 홈"
movies.list[128] = "알리타 배틀 엔젤"
movies.list[130] = "어벤져스 에이지 오브 울트론"
movies.list[131] = "어벤져스 엔드게임"
movies.list[132] = "어벤져스 인피니티 워"
movies.list[134] = "엑스맨 다크 피닉스"
movies.list[141] = "쥬라기 월드 도미니언"
movies.list[142] = "쥬만지 넥스트 레벨"
movies.list[145] = "탑건 매버릭"
movies.list[147] = "토르 러브 앤 썬더"
movies.list[150] = "한산 용의 출현"
movies.list[157] = "해적 도깨비 깃발"
movies.list[158] = "호빗 뜻밖의 여정"
movies.list[159] = "장사리 잊혀진 영웅들"
movies.list[165] = "미스터 주 사라진 VIP"
movies.list[172] = "힘을 내요 미스터 리"
movies.list[174] = "체리마호 30살까지 동정이면 마법사가 될 수 있대"
movies.list[180] = "언씬 할로우맨"
movies.list[181] = "지구 침공 컨테이젼"
movies.list[205] = "더 렌탈 소리없는 감시자"
movies.list[206] = "더 보이 2 돌아온 브람스"
movies.list[208] = "블러드 궁금한 이야기"
movies.list[212] = "컨저링3 악마가 시켰다"
movies.list[213] = "할로윈 살인마 잭"
movies.list[214] = "화이트데이 부서진 결계"
movies.list[215] = "토이 솔져스 가짜사나이2 더 컴플리트"
movies.list[218] = "강철비2 정상회담 확장판"
movies.list[219] = "강철비2 정상회담"
movies.list[254] = "캔 유 킵 어 시크릿"
movies.list[256] = "애프터 관계의 함정"
movies.list[257] = "애프터 그 후"
movies.list[262] = "마녀 소녀의 비밀"
movies.list[263] = "방법 재차의"
movies.list[267] = "신과 나 100일간의 거래"
movies.list[269] = "여고괴담 여섯번째 이야기 모교"
movies.list[275] = "나쁜 녀석들 더 무비"
movies.list[284] = "배니싱 미제사건"
movies.list[290] = "신의 한 수 귀수편"
movies.list[297] = "21 브릿지 테러 셧다운"
movies.list[300] = "그것 두 번째 이야기"
movies.list[316] = "귀멸의 칼날 나타구모산 편"
movies.list[317] = "귀멸의 칼날 남매의 연"
movies.list[318] = "귀멸의 칼날 주합회의·나비저택 편"
movies.list[319] = "극장판 귀멸의 칼날 무한열차편"
movies.list[322] = "극장판 페이트 그랜드 오더 신성원탁영역 카멜롯 완더링 아가트람"
movies.list[323] = "극장판 페이트 그랜드 오더 신성원탁영역 카멜롯 팔라딘 아가트람"
movies.list[327] = "킹 오브 프리즘 샤이니 세븐 스타즈 IV 루이x신x언노운"
movies.list[330] = "PMC 더 벙커"
movies.list[341] = "롱 리브 더 킹 목포 영웅"
movies.list[346] = "매드 맥스 분노의 도로"
movies.list[347] = "매트릭스 리저렉션"
movies.list[350] = "무협 더 코드"
movies.list[354] = "베놈 2 렛 데어 비 카니지"
movies.list[355] = "분노의 질주 더 익스트림"
movies.list[366] = "이스케이프 룸 2 노 웨이 아웃"
movies.list[369] = "좀비랜드 더블 탭"
movies.list[372] = "킬링 카인드 킬러의 수제자"
movies.list[374] = "킹덤 오브 헤븐 디렉터스 컷"
movies.list[375] = "터미네이터 다크 페이트"
movies.list[378] = "기묘한 이야기 리플레이"
movies.list[380] = "트레킹 저주의 숲"
movies.list[382] = "1942 언노운 배틀"
movies.list[403] = "스케어리 스토리 어둠의 속삭임"
movies.list[412] = "그대, 고맙소 김호중 생애 첫 팬미팅 무비"
movies.list[414] = "미스터트롯 더 무비"
movies.list[416] = "비욘드 라이브 더 무비 샤이니 월드"
movies.list[417] = "비욘드라이브 더 무비 엔시티 레조넌스"
movies.list[418] = "세븐틴 파워 오브 러브 더 무비"
movies.list[420] = "아이즈 온 미 더 무비"
movies.list[425] = "브링 더 소울 더 무비"
movies.list[427] = "에이핑크 스페셜 무비 혼"
movies.list[428] = "가나의 혼인잔치 언약"
movies.list[429] = "몬스타엑스 더 드리밍"
movies.list[431] = "브레이크 더 사일런스 더 무비"
movies.list[443] = "겨울왕국2"
movies.list[449] = "극장판 공룡메카드 타이니소어의 섬"
movies.list[451] = "극장판 도라에몽 진구의 신공룡"
movies.list[452] = "극장판 미니특공대 공룡왕 디노"
movies.list[453] = "극장판 미니특공대 햄버거괴물의 습격"
movies.list[454] = "극장판 바다 탐험대 옥토넛 불의 고리 대폭발"
movies.list[455] = "극장판 바다 탐험대 옥토넛 해저동굴 대탈출"
movies.list[457] = "극장판 샤이닝스타 새로운 루나퀸의 탄생"
movies.list[458] = "극장판 안녕 자두야 제주도의 비밀"
movies.list[459] = "극장판 엉덩이 탐정 수플레 섬의 비밀"
movies.list[460] = "극장판 엉덩이 탐정 텐텐마을의 수수께끼"
movies.list[461] = "극장판 엉덩이 탐정 화려한 사건 수첩"
movies.list[462] = "극장판 요괴워치 포에버 프렌즈"
movies.list[464] = "극장판 짱구는 못말려 격돌! 낙서왕국과 얼추 네 명의 용사들"
movies.list[465] = "극장판 짱구는 못말려 신혼여행 허리케인~ 사라진 아빠!"
movies.list[466] = "극장판 짱구는 못말려 아뵤 쿵후 보이즈 라면 대란"
movies.list[470] = "극장판 포켓몬스터 정글의 아이, 코코"
movies.list[471] = "극장판 포켓몬스터DP 기라티나와 하늘의 꽃다발 쉐이미"
movies.list[472] = "극장판 헬로카봇 달나라를 구해줘"
movies.list[473] = "극장판 헬로카봇 옴파로스 섬의 비밀"
movies.list[475] = "나의 히어로 아카데미아 더 무비 두 명의 히어로"
movies.list[476] = "노아의 방주 2 새로운 세계로"
movies.list[479] = "더 프린세스 도둑맞은 공주"
movies.list[480] = "도라에몽 스탠바이미 2"
movies.list[483] = "드래곤볼 슈퍼 브로리"
movies.list[491] = "루팡 3세 더 퍼스트"
movies.list[492] = "마이 리틀 포니 레인보우 로드 트립"
movies.list[494] = "매직 스쿨 초보마법사 아우라의 대모험"
movies.list[500] = "바다 탐험대 옥토넛 육지수호 대작전"
movies.list[502] = "뱅드림! 로젤리아 에피소드 Ⅱ 송 아이 엠"
movies.list[503] = "뱅드림! 로젤리아 에피소드Ⅰ 약속"
movies.list[504] = "뱅드림! 팝핀 드림!"
movies.list[509] = "빅 2 황금열쇠 대소동"
movies.list[510] = "빅샤크2 해저2만리"
movies.list[511] = "빅샤크3 젤리몬스터 대소동"
movies.list[512] = "빅풋 주니어2 패밀리가 떴다"
movies.list[516] = "소피와 드래곤 마법책의 비밀"
movies.list[517] = "숀더쉽 더 무비 꼬마 외계인 룰라!"
movies.list[524] = "스페이스 독 3 트로피컬 어드벤처"
movies.list[525] = "스페이스 잼 새로운 시대"
movies.list[527] = "신데렐라 2 마법에 걸린 왕자"
movies.list[528] = "신데렐라 마법 반지의 비밀"
movies.list[534] = "아스테릭스 마법 물약의 비밀"
movies.list[537] = "앵그리 버드 2 독수리 왕국의 침공"
movies.list[540] = "엔칸토 마법의 세계"
movies.list[541] = "엘라 벨라 빙고 친구 찾기 대작전"
movies.list[544] = "오션스 문어구출대작전"
movies.list[545] = "오즈의 마법사 요술구두와 말하는 책"
movies.list[546] = "온워드 단 하루의 기적"
movies.list[550] = "점박이 한반도의 공룡2 새로운 낙원"
movies.list[551] = "정글북 마법 원정대"
movies.list[552] = "주먹왕 랄프 2 인터넷 속으로"
movies.list[553] = "크루즈 패밀리 뉴 에이지"
movies.list[554] = "키코리키 시간여행"
movies.list[555] = "토르 마법 검의 전설"
movies.list[558] = "트롤 월드 투어"
movies.list[560] = "프렌즈 둥지탈출"
movies.list[563] = "피터팬 후크 선장과 결투의 날"
movies.list[564] = "핑크퐁 시네마 콘서트 우주대탐험"
movies.list[569] = "빅샤크4 바다공룡 대모험"
movies.list[573] = "비욘드 라이브 더 무비 엑소의 사다리 타고 세계여행3"
movies.list[587] = "사냥의 시간 데스 게임"
movies.list[588] = "요가학원 죽음의 쿤달리니"
movies.list[598] = "비밀정보원 인 더 프리즌"
movies.list[602] = "타짜 원 아이드 잭"
movies.list[608] = "추격자 살인자의 증거"
movies.list[610] = "나쁜 녀석들 포에버"
movies.list[613] = "더 킬러 죽어도 되는 아이"
movies.list[615] = "뜨거운 피 디 오리지널"
movies.list[616] = "라스트 듀얼 최후의 결투"
movies.list[617] = "람보 라스트 워"
movies.list[619] = "레지던트 이블 라쿤시티"
movies.list[624] = "존 윅 3 파라벨룸"
movies.list[625] = "존 윅 특별판"
movies.list[629] = "킹스맨 퍼스트 에이전트"
movies.list[638] = "BIFAN2022 부천 초이스 단편 1"



setwd(r"(C:\Users\user\Desktop\논문 파일 모음\논문\dailydata)")
MData = read_excel('./베르테르.xlsx', skip=3)

for (i in movies.list[-1]){
  code = paste("MData = rbind(MData, read_excel('./", i, ".xlsx', skip=3))", sep="")
  eval(parse_expr(code))
}

rm("code", 'i', 'movies.list')

colnames(MData)
colnames(MList)
MList=MList[ ,-8]

colnames(MData) = c("Name","Date","Scr",
                    "ScrPer","Play","PlayPer",
                    "Seat","SeatPer","SeatPerSold",
                    "Sales","SalesInc","Viewer",
                    "ViewerInc","SalesCum","ViewerCum",
                    "RankDaily")

colnames(MList) = c("Name","Open",
                    "Sales","Viewer","Dist",
                    "Rate","Genre",
                    "Direc","Act")

MList = MList[order(MList$Name, MList$Open),]

library(stringr)
MList$Act = str_replace_all(string=MList$Act, 
                            pattern=" ", repl="")
MList$Genre = str_replace_all(string=MList$Genre, 
                              pattern=" ", repl="")
MList$Name = str_replace_all(string=MList$Name, 
                             pattern=" ", repl="")
MList$Rate = str_replace_all(string=MList$Rate, 
                             pattern=" ", repl="")
MList$Dist = str_replace_all(string=MList$Dist, 
                             pattern=" ", repl="")
MList$Direc = str_replace_all(string=MList$Direc, 
                              pattern=" ", repl="")

MList$Open[is.na(MList$Open)] = "0001-01-01"
MList$Dist[is.na(MList$Dist)] = ""
MList$Rate[is.na(MList$Rate)] = ""
MList$Genre[is.na(MList$Genre)] = ""
MList$Direc[is.na(MList$Direc)] = ""
MList$Act[is.na(MList$Act)] = ""

MData$Name = str_replace_all(string=MData$Name, 
                             pattern=" ", repl="")

which(MData$Name == "집으로…")

for (i in 1: length(MData$Name)) {
  if(MData$Name[i] == "집으로…") {
    MData$Name[i] = "집으로..."
  }
}

MList = aggregate(cbind(Sales, Viewer)~Name+Open+Dist+Rate+
                    Genre+Direc+Act, MList, FUN=sum)


MDataAll = merge(MData, MList, by="Name", all.x=TRUE)


rm("i")

length(unique(MList$Name))
length(unique(MDataAll$Name))
length(unique(MData$Name))

#장르/배우/감독
#장르
#여기부터는 MDataAll에 생성
sort(table(unlist(strsplit(MDataAll$Genre, ","))))
#sort(table(unlist(strsplit(MList$Genre, ",")))) <- 비교차원에서 실행했었음
#드라마
MDataAll$Genre_드라마=grepl("드라마", MDataAll$Genre, fixed=TRUE) +0
#액션
MDataAll$Genre_액션=grepl("액션", MDataAll$Genre, fixed=TRUE) +0
#애니메이션
MDataAll$Genre_애니메이션=grepl("애니메이션", MDataAll$Genre, fixed=TRUE) +0
#어드벤처
MDataAll$Genre_어드벤처=grepl("어드벤처", MDataAll$Genre, fixed=TRUE) +0
#스릴러
MDataAll$Genre_스릴러=grepl("스릴러", MDataAll$Genre, fixed=TRUE) +0
#코미디
MDataAll$Genre_코미디=grepl("코미디", MDataAll$Genre, fixed=TRUE) +0
#멜로/로맨스
MDataAll$Genre_멜로.로맨스=grepl("멜로/로맨스", MDataAll$Genre, fixed=TRUE) +0
#판타지
MDataAll$Genre_판타지=grepl("판타지", MDataAll$Genre, fixed=TRUE) +0
#범죄
MDataAll$Genre_범죄=grepl("범죄", MDataAll$Genre, fixed=TRUE) +0
#SF
MDataAll$Genre_SF=grepl("SF", MDataAll$Genre, fixed=TRUE) +0
#공포(호러)
MDataAll$Genre_공포.호러=grepl("공포(호러)", MDataAll$Genre, fixed=TRUE) +0
#미스터리
MDataAll$Genre_미스터리=grepl("미스터리", MDataAll$Genre, fixed=TRUE) +0
#가족
MDataAll$Genre_가족=grepl("가족", MDataAll$Genre, fixed=TRUE) +0

#배우
#act=sort(table(unlist(strsplit(MDataAll$Act, ","))))
#act_mdata = data.frame(act)
#act2=sort(table(unlist(strsplit(MList$Act, ","))))
#act_list=data.frame(act2)
#MDataAll$Act_엄상현=grepl("엄상현", MDataAll$Act, fixed=TRUE) + 0
#MDataAll$Act_남도형=grepl("남도형", MDataAll$Act, fixed=TRUE) + 0
#MDataAll$Act_김은아=grepl("김은아", MDataAll$Act, fixed=TRUE) + 0
#MDataAll$Act_안성봉=grepl("안성봉", MDataAll$Act, fixed=TRUE) + 0
#MDataAll$Act_양정화=grepl("양정화", MDataAll$Act, fixed=TRUE) + 0


#위의 데이터로는 유의미하게 얻지 못해서 갤럽 조사 활용
MDataAll$Act_전도연=grepl("전도연", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_송강호=grepl("송강호", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_배용준=grepl("배용준", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_안성기=grepl("안성기", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_설경구=grepl("설경구", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_손예진=grepl("손예진", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_김혜수=grepl("김혜수", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_장동건=grepl("장동건", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_이병헌=grepl("이병헌", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_하지원=grepl("하지원", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_정지훈=grepl("정지훈", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_원빈=grepl("원빈", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_강동원=grepl("강동원", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_박해일=grepl("박해일", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_김하늘=grepl("김하늘", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_공유=grepl("공유", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_송중기=grepl("송중기", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_하정우=grepl("하정우", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_류승룡=grepl("류승룡", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_최민식=grepl("최민식", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_유아인=grepl("유아인", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_황정민=grepl("황정민", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_전지현=grepl("전지현", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_유해진=grepl("유해진", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_마동석=grepl("마동석", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_주지훈=grepl("주지훈", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_조진웅=grepl("조진웅", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_정우성=grepl("정우성", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_이정재=grepl("이정재", MDataAll$Act, fixed=TRUE) + 0
MDataAll$Act_윤여정=grepl("윤여정", MDataAll$Act, fixed=TRUE) + 0

#감독(우선 임시로 실행하지 않기로 함)
#dir=sort(table(unlist(strsplit(MDataAll$Direc, ","))))
#dir_mdata=data.frame(dir)
#dir2=sort(table(unlist(strsplit(MList$Direc, ","))))
#dir_list=data.frame(dir2)

#MDataAll$Direc_크리스토퍼놀란=grepl("크리스토퍼놀란", MDataAll$Direc, fixed=TRUE) + 0
#MDataAll$Direc_오윤동=grepl("오윤동", MDataAll$Direc, fixed=TRUE) + 0
#MDataAll$Direc_리들리스콧=grepl("리들리스콧", MDataAll$Direc, fixed=TRUE) + 0
#MDataAll$Direc_피터잭슨=grepl("피터잭슨", MDataAll$Direc, fixed=TRUE) + 0
#MDataAll$Direc_히시다마사카즈=grepl("히시다마사카즈", MDataAll$Direc, fixed=TRUE) + 0

#rm("act2", "dir2")


#배급사
dist=sort(table(unlist(strsplit(MList$Dist, ","))))
dist_list=data.frame(dist)

MDataAll$Dist_워너브러더스코리아=grepl("워너브러더스코리아(주)", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_월트디즈니컴퍼니코리아유한책임회사=grepl("월트디즈니컴퍼니코리아유한책임회사", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_씨제이이엔엠=grepl("(주)씨제이이엔엠", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_유니버설픽쳐스인터내셔널코리아=grepl("유니버설픽쳐스인터내셔널코리아(유)", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_제이앤씨미디어그룹=grepl("(주)제이앤씨미디어그룹", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_롯데컬처웍스=grepl("롯데컬처웍스(주)롯데엔터테인먼트", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_넥스트엔터테인먼트월드=grepl("(주)넥스트엔터테인먼트월드(NEW)", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_박수엔터테인먼트=grepl("(주)박수엔터테인먼트", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_소니픽쳐스=grepl("소니픽쳐스엔터테인먼트코리아주식회사극장배급지점", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_TCO=grepl("TCO(주)더콘텐츠온", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_메가박스=grepl("메가박스중앙(주)플러스엠", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_제인앤유=grepl("제인앤유", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_와이드릴리즈=grepl("와이드릴리즈(주)", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_리틀빅픽쳐스=grepl("(주)리틀빅픽쳐스", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_애니플러스=grepl("(주)애니플러스", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_씨제이씨지브이=grepl("씨제이씨지브이(CJCGV)(주)", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_쇼박스=grepl("(주)쇼박스", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_팝엔터테인먼트=grepl("(주)팝엔터테인먼트", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_이십세기폭스코리아=grepl("이십세기폭스코리아", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_에이스메이커무비웍스=grepl("(주)에이스메이커무비웍스", MDataAll$Dist, fixed=TRUE) + 0
MDataAll$Dist_이수=grepl("(주)이수C&E", MDataAll$Dist, fixed=TRUE) + 0

rm("dist_list", "dist")

#코로나/기온/강수량
setwd(r"(C:\Users\user\Desktop\논문\data\코로나)")
Covid=read_excel("./covid.xlsx")
colnames(Covid)
colnames(Covid) = c("date", "num.people", "gradient")

Covid$degree = "middle"
summary(Covid)
for (i in 1:length(Covid$gradient)) {
  if (Covid$gradient[i]>0.1282) {
    Covid$degree[i] = "high"
  }else if (Covid$gradient[i]< -0.1257) {
    Covid$degree[i] = "low"
  }
}

rm("i")

colnames(Covid)
colnames(Covid) = c("Date", "Covid_num.people", "Covid_gradient", "Covid_degree")
Covid=Covid[ , -c(2,3)]

MDataAll=merge(x=MDataAll, y=Covid, by='Date', all=TRUE)
MDataAll$Covid_degree[is.na(MDataAll$Covid_degree)] = ""


#날씨(기온)
setwd(r"(C:\Users\user\Desktop\논문\data\기후)")
Temp=read_excel("./tempdata.xlsx")

colnames(Temp)
Temp=Temp[ , -2]

MDataAll=merge(x=MDataAll, y=Temp, by='Date', all=TRUE)


#강수량
setwd(r"(C:\Users\user\Desktop\논문\data\기후)")
Rain=read_excel("./raindata.xlsx")

MDataAll=merge(x=MDataAll, y=Rain, by='Date', all=TRUE)

#티켓
setwd(r"(C:\Users\user\Desktop\논문\data\티켓가격\엑셀)")
Ticket=read_excel("./ticket.xlsx")

Ticket$Ticket.Price=Ticket$Sales/Ticket$Viewer

Ticket_p=Ticket[ , -c(2,3)]
MDataAll=merge(x=MDataAll, y=Ticket_p, by='Date', all=TRUE)

rm("Covid", "Rain", "Temp", "Ticket", "Ticket_p")

#오픈한 달
b<- as.Date(as.character(MDataAll$Open),
            format= "%Y-%m-%d")
months(b)
MDataAll$open.month <- months(b)

rm('b')

#상영한 달
b<- as.Date(as.character(MDataAll$Date),
            format= "%Y-%m-%d")
months(b)
MDataAll$date_month <- months(b)

#원활한 분석을 위해 조사 기간이 아닌 기간 삭제를 위한
library(lubridate)

a<- as.Date(as.character(MDataAll$Date),
            format= "%Y-%m-%d")
year(a)
month(a)
MDataAll$date_year <- year(a)
MDataAll$date_month <- month(a)

summary(MDataAll$date_year)
summary(MDataAll$date_month)

str(MDataAll$date_year)

#2019 이전 삭제
x<-0

for (i in 1:length(MDataAll$date_year)) {
  if (MDataAll$date_year[i] < 2019) {
    x<- c(x,i)
  }
}
x

MDataAll <- MDataAll[-x, ]


#2022년 7월 31일 이후 삭제
y<-0
for (i in 1:length(MDataAll$date_month)) {
  if (MDataAll$date_year[i] == 2022) {
    if (MDataAll$date_month[i] > 7) {
      y <- c(y,i)
      print(MDataAll$date_year[i])
      print(MDataAll$date_month[i])
    }
  }
}
View(MDataAll[y, ])

MDataAll <- MDataAll[-y, ]
rm("a", "i", "x", "y")
rm("b")

print(MDataAll$Covid_degree)

#covid 수정(이걸로 MData_new0108.Rdata 생성한 것)
for (i in 1:length(MDataAll$Covid_degree)) {
  if (MDataAll$Covid_degree[i]  == "") {
    MDataAll$Covid_degree[i]  <- "none"
  }
}

