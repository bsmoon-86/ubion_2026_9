# 데이터프레임 
# 데이터 분석에서 가장 많이 사용이되는 2차원 데이터의 형태

# 벡터 데이터들을 이용하여 데이터프레임을 생성 
names = c('kim', 'lee', 'park')
grade = c(1, 2, 2)
# 벡터 데이터를 이용하여 데이터프레임을 생성할때는 
# 벡터의 길이가 같아야 한다. 
# data.frame() 함수를 이용하여 생성 
student = data.frame(names, grade)
typeof(student)
student

# cbind() 함수를 이용해서 2차원 데이터 생성 
midturn = c(70, 80, 90)
final = c(100, 70, 80)
score = cbind(midturn, final)
typeof(score)
score

data.frame(student, score)

gender = c('F', 'M', 'F')

# student(데이터프레임), score(2차원 데이터), gender(벡터 데이터)
students = data.frame(student, score, gender)

# 특정 열을 선택 
students$names
students['names']
students[['names']]
students[1]
students[[1]]

# 특정 행을 선택 
students[1, ]

students[1, c('midturn','final')]

# 경로 ( 주소 )
# 절대 경로 
  # 절대적인 주소 값
  # 누가 보더라도(어떤 환경에서도) 같은 위치를 선택 
  # 환경이 변화했을때 파일 위치가 동일한 주소에 없으면 에러 발생
  # 환경이 변하면 주소 값을 수정 
  # ex> c:/users/admin/document/a.txt
  #     https://www.google.com
# 상대 경로
  # 상대적인 주소 
  # 환경이 변할 때 위치도 같이 변환 
  # ./ : 현재 작업 중인 디렉토리
  # ../ : 현재 디렉토리에서 상위(부모)로 이동 
  # 폴더명/ : 현재 위치에서 하위(자식) 폴더로 이동
  # ex> 현재 경로에서 상위로 이동하고 data 폴더로 이동해서 exam.csv을 지정
  #     ../data/exam.csv


# 외부의 데이터 파일 로드 
# csv 파일 로드(읽는다)
# 상대 경로로 로드
df = read.csv("./csv_exam.csv")
# 절대 경로로 로드 
df2 = read.csv("C:\\Users\\ekfla\\Documents\\GitHub\\ubion_2026_9\\R\\csv_exam.csv")

# 데이터를 로드하면 데이터 검수 
# 상위의 n개의 데이터 확인 
head(df)
head(df, 2)
# 하위의 n개의 데이터 확인 
tail(df)
tail(df, 2)

# 데이터의 정보를 확인 
str(df)

# 기초 통계량 확인 
summary(df)

# 데이터 시트를 통해 데이터를 확인 
# View() -> V는 대문자
View(df)

# 패키지 설치
install.packages("ggplot2")
# 패키지 로드 
library(ggplot2)


# dplyr에 내장된 함수들을 사용 

# %>%(구버전), |> (신버전)  : 파이프연산자 (Ctrl(Command) + Shift + M)

# 인덱스 필터링(특정 조건에 맞는 인덱스를 보여준다)
# filter()

df |> filter(class == 1)

# dplyr 패키지를 사용하지 않고 필터 
df[ df$class == 1 ,]

# 파이프연산자를 사용하지 않고 filter() 사용
filter(df, class==1)

# 2개의 함수를 호출 
# 인덱스의 필터(class가 2인), 특정 컬럼(영어 성적)을 선택 
df |> filter(class == 2) |> select('english')
# 파이프연산자를 사용하지 않는 경우
select(
  filter(df, class == 2), 
  'english'
)

# df에서 class가 2인 데이터 중 
# 학급,수학,영어,과학 성적을 수학 성적을 기준으로 
# 오름차순 정렬

df |> 
  filter(class == 2) |> 
  select(class:science) |> 
  arrange(-math)
  #arrange() : 차순 정렬 변경(기본값은 오름차순)
  #           특정 컬럼을 desc() 묶으면 내림차순 
  #           컬럼명 앞에 -을 붙여도 내림차순

arrange(
  select(
    filter(df, class == 2), 
    class:science
  ), 
  -math
)

#패키지를 사용하지 않는 경우 

# class가 2인 학급, 수학, 영어, 과학을 필터한 데이터를 저장
df[
  df$class == 2, 
  c('class', 'math', 'english', 'science')
] -> df3
# 수학 성적을 기준으로 정렬을 변경
flag = order(df3$math, decreasing = TRUE)
df3[flag, ]

# sav 확장자 파일을 로드 (spss에서 사용이 되는 데이터 파일)
# 별도의 패키지 설치가 필요 
install.packages('foreign')
library(foreign)
welfare = read.spss('koweps.sav', to.data.frame = T)

head(welfare, 1)
str(welfare)
View(welfare)

# 특정 컬럼들의 이름을 변경 
# 이름을 재지정 rename()
welfare |> 
  select(
    h10_g3, h10_g4, h10_eco9, p1002_8aq1, h10_reg7
  ) |> 
  rename(
    gender = h10_g3, 
    birth = h10_g4, 
    code_job = h10_eco9, 
    income = p1002_8aq1, 
    loc = h10_reg7
  ) -> df

welfare |> 
  rename(
    gender = h10_g3, 
    birth = h10_g4, 
    code_job = h10_eco9, 
    income = p1002_8aq1, 
    loc = h10_reg7
  ) |> 
  select(gender, birth, code_job, income, loc)

## 과연 성별에 따라서 평균 임금에 차이가 존재할까? 

## step1 : 성별 컬럼에 남과 여만 존재하는가? 
  # 성별 컬럼에서 데이터들의 개수를 확인하자 (table() 함수를 이용)
table(df$gender)
  # 성별 컬럼에서 결측치가 존재하는가? 
  # (is.na()함수를 이용하여 T/F 변환 ->table()함수로 개수를 확인)
table(is.na(df$gender))

## step2 : 성별 컬럼의 데이터를 1은 male 2는 female 변환
  # ifelse( 조건식, 조건식이 참일때 데이터, 조건식이 거짓일때 데이터 )
ifelse(df$gender == 1, 'male', 'female') -> df$gender
table(df$gender)

## 성별을 기준으로 평균 임금이 차이가 있는가?
  # 임금의 결측치가 존재하는가? 
table( is.na(df$income) )

  # 임금이 0이거나 9999인 데이터를 확인 ( 0, 9999에 포함되어있으면 )
df$income == 0 | df$income == 9999
table(df$income %in% c(0, 9999))

### 성별이랑 임금 컬럼만 선택 - select()
### 임금에서 결측치와 0, 9999를 제외한다. - filter()
### 성별을 기준으로 그룹을 생성 - group_by()
### 그룹화된 데이터들에서 임금의 평균을 구한다. summarise()
df |> 
  select(gender, income) |> 
  filter( !is.na(income) & !(income %in% c(0,9999)) ) |> 
  group_by(gender) |> 
  summarise(mean_income = mean(income)) -> gender_income

## 그래프로 시각화 -> 막대그래프로 표시 
## ggplot2패키지를 이용 -> geom_col()함수로 막대그래프 생성 
## 첫번째 레이어 (배경) : ggplot() 함수를 이용
ggplot(gender_income, aes(x = gender, y = mean_income)) + geom_col()


### 나이별 평균 임금이 어떻게 되는가? 과연 몇살에 내가 돈을 많이 벌수 있나
### 나이라는 컬럼이 존재하지 않는다 -> 나이라는 컬럼을 생성 
### ( 데이터의 기준년도 - birth ) -> mutate()함수를 사용
df |> 
  mutate(age = 2015 - birth) |> 
  select(age, income) |> 
  filter(!is.na(income)) |> 
  filter(age >= 18) |> 
  filter(income != 0) |> 
  filter(income != 9999) |> 
  group_by(age) |> 
  summarise(mean_income = mean(income) ) -> age_income

ggplot(age_income, aes(x = age, y = mean_income)) + geom_col()

# 내림차순 정렬 확인 
arrange(age_income, desc(mean_income) )
age_income |> arrange(desc(mean_income))

flag = order(age_income$mean_income, decreasing = TRUE)
age_income[flag, ]


### 연령대별 평균 임금 
### 나이라는 컬럼이 존재하지 않는다
### 나이 : 2015 - birth (파생변수 생성)
### 연령대 : 20세 이상부터 40세 미만 : 'young'
###          40세 이상부터 60세 미만 : 'middle'
###          60세 이상 : 'old'

df |>
  mutate( 
    age = 2015 - birth, 
    ageg = ifelse(
      age >= 20 & age < 40, 
      'young', 
      ifelse(
        age >= 60, 
        'old', 
        'middle'
      )
    )
  ) |> 
  filter(age >= 20) |> 
  select(ageg, income) |>
  filter( !is.na(income) & !income %in% c(0, 9999) ) |> 
  group_by(ageg) |> 
  summarise( mean_income = mean(income) ) -> ageg_income

ggplot(
  ageg_income, 
  aes(
    x = ageg, 
    y = mean_income
  )
) + geom_col() + scale_x_discrete(
  limits = c('young', 'middle', 'old')
)


ggplot(
  df, aes(x = gender)
) + geom_bar()
table(df$gender)

### 조인 결합 
### 특정 조건에 맞춰서 열을 결합하는 형태 
df_1 = data.frame(
  id = 1:3, 
  pass = c('1111', '0123', '1234')
)
df_1

df_2 = data.frame(
  id = 2:5, 
  name = c('kim', 'lee', 'park', 'choi')
)
df_2

# 조인 결합 - > inner, left, right, full

#inner
inner_join(df_1, df_2, by='id')
#left
left_join(df_1, df_2, by='id')
#right
right_join(df_1, df_2, by='id')
#full
full_join(df_1, df_2, by='id')


head(df$code_job)

### codebook에 있는 직업표를 로드 
### excel 파일을 로드하기 위해서는 별도의 패키지 설치 
install.packages('readxl')
### 패키지 부착 
library(readxl)
read_excel("Koweps_Codebook.xlsx", sheet=2) -> code_book

### df와 code_book를 조인 결합 
### df에 있는 code_job이 code_book에 있는 code_job에 포함되어있음으로
### df를 기준으로 inner, left는 결과가 같고 right, full의 결과가 같다. 
### df의 데이터에서 직종별 평균 임금을 구할 것이기 때문에 inner, left 사용
join_df = left_join(
  df, code_book, by='code_job'
)

flag = is.na(join_df$job) & !is.na(join_df$income)
join_df[flag, ]

join_df |> 
  filter( 
    is.na(job) & !is.na(income) 
  )

### 문제 
### 직업별 평균 임금이 높은 상위의 5개의 직업을 확인 
join_df |> 
  select(job, income) |> 
  filter( !is.na(income) & !income %in% c(0, 9999) ) |> 
  group_by(job) |> 
  summarise(mean_income = mean(income)) |> 
  arrange( desc(mean_income) ) |> 
  head(5)
  
  
  
  
  
  
  
  

