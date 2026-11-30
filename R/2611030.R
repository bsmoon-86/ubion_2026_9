a = 10
b <- 'test'
TRUE -> c
# 주석
# 코드의 설명이나 이전 코드를 백업 용도

# 변수의 타입을 확인 typeof() 함수를 이용
typeof(a)
typeof(b)
typeof(c)
# 일반적으로 숫자는 실수(double) 타입으로 생성
# 정수(int)의 형태는 숫자 뒤에 L 붙여서 생성
d = 10L
typeof(d)

# 벡터 데이터
# c() 함수를 이용하여 생성 
# 일반적인 변수는 하나의 데이터를 저장 
# 벡터데이터는 여러개의 데이터를 하나의 변수에 저장
# 여러개의 같은 타입의 데이터 저장 가능
vec_a = c(1, 2, 3, 4, 5)
vec_b = 1:5
vec_c = c(10, 'test')
# 벡터 데이터에서 특정 위치를 선택하면 단일 데이터 출력
print(vec_a[2])
print(vec_c[2])

vec_d = c(TRUE, FALSE, 'test')

# R은 대소문자 구분을 한다. 
'A' == 'a'
'a' == 'a'

# 2차원 데이터
# array()함수에 매개변수 dim(행렬의 크기)을 사용
# data 입력값, dim 크기 지정
arr_a = array(1:10, dim = c(2, 5))
print(arr_a)
# 2차원 array에서 특정 행만 선택
print(arr_a[1])
print(arr_a[1, ])
# 2차원 array에서 특정 열만 선택
print(arr_a[, 4])
# 특정 열들의 데이터를 추출 
print(arr_a[ , c(2, 5)])

# 리스트 형태의 데이터 
# R에서는 list 
# python에서는 dict
# 일반적으로는 json
# key = value의 형태의 데이터 
# key와 value는 1대1 매칭(필수)
# value에 벡터 데이터가 가능(2차원 데이터)
# list() 함수를 이용해서 데이터 생성
# list() 함수에서 입력 부분에 ...의 의미
  # ... : 변수의 개수가 가변적이다. 
list_a = list(
  name = 'test', 
  age = 20, 
  phone = '01012345678'
)
print(list_a)
print(list_a$name)
print(list_a['name'])
print(
  typeof(list_a$name)
)
print(
  typeof(list_a['name'])
)

# $ -> 리스트 안에 데이터를 선택 (R 기준)(출력이 차원 축소)
# [] -> 특정 위치를 선택(리스트형태 데이터에서는 리스트로 출력)

# 리스트 형태의 2차원 데이터 생성 
list_b = list(
  name = c('test', 'test2', 'test3'), 
  age = c(20, 30, 40), 
  phone = c('01012345678', '01098765432', '01011112222')
)
print(list_b)
# 주의할 점 : 괄호, 따옴표의 열기 닫기 종요
# a = "test
# print(a)

# print(a
# )

# 2차원의 list_b에서 두번째 회원의 이름만 출력하려면?
# 2번의 위치 선택이 필요 (위치를 하나 선택시 1차원)
print(list_b)
# 특수문자 $를 사용
print(list_b$name)
print(list_b$name[2])
# [key]를 사용
print(list_b['name'][1])

# 데이터프레임 타입
# 2차원 데이터 형태 
# 인덱스(행), 컬럼(열)의 형태로 엑셀의 표와 흡사한 출력
# 각 열은 벡터 데이터로 구성(하나의 열은 데이터 타입이 동일)
# data.frame() 함수를 이용해서 생성 
df = data.frame(
  name = c('test', 'test2', 'test3'), 
  age = c(20, 30, 40)
)
print(df)
print(df[1])
print(typeof(df[1]))
print(df$name)


# 연산자
# 수학적인 연산 기호
# 산술 연산자
a = 10
b = 3
print(a + 3)
print(a + b)
# 연산자의 사용만으로는 변수의 데이터가 변하지 않는다.
# 변수 안에 데이터가 변경되려면 대입 연산자(=, <-)를 사용
print(a - b)

a * b
c = a * b
print(c <- a * b)

print(a / b)
# 나머지 : %%
print(a %% b)
# 몫 : %/%
print(a %/% b)
# 지수승 : ^
print(a ^ b)

# 산술연산자는 숫자 타입의 2개의 데이터가 필요
# 1 + 'test'

# '10' + 5

# 비교 연산자 : 두개의 데이터를 비교하여 TRUE // FALSE로 출력
# 조건문이나 while 문에서 자주 사용
c = 3
# 두개의 데이터가 같은가?  == 
# (=를 2개 사용하는 이유는? 하나인 경우 대입 연산자에서 사용)
print(a == b)
print(b == c)

# 같지 않은가? != (!는 부정의 의미)
print(a != b)
print(b != c)

# 부등호 크거나 작거나
print(a > b)
print(a < b)
print(b >= c)
# print(b =< c)

# 논리연산자 

# 부정 : !
print(!TRUE)
print(!(a == b))

# and : 두개의 참/거짓의 값중 모든 값이 참인 경우에만 참 그외의 경우는 거짓
print(TRUE & TRUE)    # 참
print(TRUE & FALSE)   # 거짓
print(FALSE & TRUE)   # 거짓
print(FALSE & FALSE)  # 거짓

# or : 두개의 참/거짓 중 하나라도 참이면 참, 모두 거짓인 경우만 거짓
print(TRUE | TRUE)    # 참
print(TRUE | FALSE)   # 참
print(FALSE | TRUE)   # 참
print(FALSE | FALSE)  # 거짓


# 조건문(if문)
# if뒤에 조건식이 참인가 거짓인가에 따라서 코드를 실행할 것인가 지정
# if(조건식){ 참인 경우 실행할 코드 }
a = 10
# 만약에 a가 5보다 크다면 "a는 5보다 크다"를 출력한다. 
if(a > 5){
  print("a는 5보다 크다")
}

a = 3
if(a > 5){
  print('a는 5보다 크다')
}

# 거짓인 경우에도 실행 할 코드가 존재한다면?
# if ~ else문
# if(조건식){참인경우 실행할 코드}else{거짓인 경우 실행할 코드}
b = 4
if(b > 5){
  print('b는 5보다 크다')
}else{
  print('b는 5보다 작거나 같다')
}

# 대학교 학점 -> 
# 90점 이상이면 A
# 90점 미만이고 80점 이상이면 B
# 80점 미만이고 70점 이상이면 C
# 나머지(70점 미만)는 F
score = 85
if(score >= 90){
  print('A')
}
if(score >= 80 & score < 90){
  print('B')
}
if(score >= 70 & score < 80 ){
  print('C')
}
if(score < 70){
  print('F')
}

if(score >= 90){
  print('A')
}else{
  # score가 90 미만인 경우 실행
  if(score >= 80){
    # score가 90 미만이고 80 이상인 경우
    print('B')
  }else{
    # score가 80 미만일때 실행
    if(score >= 70){
      # score가 80 미만이고 70 이상인 경우
      print('C')
    }else{
      # score가 70 미만일 때
      print('F')
    }
  }
}

if(score >= 90){
  # score가 90점 이상인 경우 실행
  print('A')
}else if(score >= 80){
  # score가 90점 미만이고 80점 이상인 경우 실행
  print('B')
}else if(score >= 70){
  # score가 80점 미만이고 70점 이상인 경우 실행
  print('C')
}else{
  # 위의 조건식이 모두 다 거짓인 경우 실행
  print('F')
}

# 두개의 조건식이 모두 참이여야만 성공인 조건문 
# 로그인 ( id, password )
input_id = 'test'
input_pass = '123'

# 아이디가 test이고 password가 1234인 경우에는 성공 
# 그 외의 경우는 모두 실패

# 논리연산자를 사용하지 않는 경우 
if (input_id == 'test'){
  # 1차 검증 :  아이디가 맞는가
  if (input_pass == '1234'){
    # 2차 검증  : 패스워드가 1234인가
    print('로그인 성공')
  }else{
    print('로그인 실패')
  }
}else{
  print('로그인 실패')
}

if(input_id == 'test' & input_pass == '1234'){
  # 입력받은 아이디와 패스워드가 모두 참인 경우에만 실행
  print('로그인 성공')
}else{
  print('로그인 실패')
}

# 문제 
# 8845라는 숫자가 7의 배수인가?
# 7의 배수라면 "7의 배수입니다"를 출력
# 7의 배수가 아니라면 '7의 배수가 아닙니다'를 출력
x = 8845
# 조건식 -> x를 7로 나눈 나머지가 0이라면 배수입니다. 
if (x %% 7 == 0){
  print('7의 배수입니다')
}else{
  print('7의 배수가 아닙니다.')
}





