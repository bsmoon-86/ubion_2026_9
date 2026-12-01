# 반복문 
# for문 // while문

# 벡터 데이터의 원소를 하나씩 대입 하여 반복 실행
x = 1:10
# 반복문 시작
# for(변수명 in 벡터데이터)
for(i in x){
  print(i)
}

# 1부터 10까지의 누적합이 몇인가?
# 누적합계가 저장되는 공간을 생성
result = 0
for(i in x){
  # result = result + i
  result + i -> result
  # 1번째 반복 : result(0), i(1) : result = 0 + 1 : result(1)
  # 2번째 반복 : result(1), i(2) : result = 1 + 2 : result(3)
  # 3번째 반복 : result(3), i(3) : result = 3 + 3 : result(6)
  # 4번째 반복 : result(6), i(4) : result = 6 + 4 : result(10)
}

ages = c(20, 25, 30, 17)
for(age in ages){
  print(age)
}

# 문자로 이루어진 벡터 데이터를 반복문에서 사용
names = c('kim', 'park', 'lee')
for(name in names){
  print(name)
}

# for문, if문을 활용하여 문제 
# 1부터 5000까지의 배열에서 3의 배수들의 합계를 구하시오
# step1 : 1부터 5000까지 반복문을 통해서 실행 
x = 1:5000
for(i in x){
  
}
result2 = 0
#1
for(i in 1:5000){
  #2
  # print(i)
  if(i %% 3 == 0){
    print(i)
    result2 = result2 + i
  }
  #3
}

# while문 
# 초기값 지정
i = 0

while(i < 10){
  # while의 조건식이 거짓이 될 수 있도록 i의 값을 변경 
  # i = i + 1
  print(i)
}

# 1부터 10까지의 합계를 while문
i = 1
result3 = 0

#while(i <= 10)
while(i < 11){
  result3 = result3 + i
  i = i + 1
}

x = 3
result4 = 0

while(x <= 5000){
  result4 = result4 + x
  x = x + 3
}

# result2는 for문과 if문을 이용해서 3의 배수의 합계
# result4는 while문과 3씩 더한 x의 값들의 합계
result4 == result2


# break : 반복문을 강제로 종료 
for(x in 1:10){
  print(x)
  if(x > 5){
    break
  }
}

# next : 반복문으로 되돌아간다.
for(x in 1:10){
  if(x < 5){
    next
  }
  print(x)
}

# 다중 반복문 문제 
# 2개의 주사위가 존재하는데 
# 2개의 주사위의 합이 5의 배수인 경우를 모두 출력하시오
dice = 1:6
cnt = 0
# 첫번째 주사위의 반복문 (1~6)
for(x in dice){
  # 두번째 주사위의 반복문 (1~6)
  for(y in dice){
    # 만약 2개의 주사위의 합이 5의 배수라면
    if( (x + y) %% 5 == 0 ){
      # 2개의 주사위의 값을 출력한다
      print( c(x, y) )
      # 참인 경우 cnt을 1씩 증가시킨다. 
      cnt = cnt + 1
    }
  }
}


# 1부터 1씩 증가시킨 값들의 누적합이 2000이 넘어가는 순간의 
# 합계와 마지막으로 더해진 숫자는 얼마인가?
result = 0
for(x in 1:1000){
  # 1
  # if(result >= 2000){
  #   break
  # }
  # x(63) -> if문은 거짓 -> result = 1953 + 63 -> result(2016)
  # x(64) -> if문 참 -> 반복문이 종료
  
  result = result + x
  # 2
  if(result >= 2000){
    break
  }
  # x(63) -> result = 1953 + 63 -> result(2016)-> if문 참 -> 반복문이 종료
}
print( c(result, x ) )

# while문 버전 

# 반복문의 초기 값
x = 1
# 누적합의 기본값
result2 = 0

while(TRUE){
  result2 = result2 + x
  if(result2 >= 2000){
    break
    #1
  }
  #2
  x = x + 1
}
print( c(result2, x) )


#### 함수 
#### 함수를 선언(생성)할때 매개변수를 넣어서 생성 
#### 매개변수의 개수만큼 함수 호출시 인자를 입력 
func_1 = function(){
  return('Hello R')
}
func_2 = function(){
  print('Hello R')
}
a = func_1()
b = func_2()

# 매개변수가 존재하는 함수 생성 
func_3 = function(x, y){
  result = x + y
  return(result)
}
# 매개변수가 존재하는 함수를 호출 -> 
# 매개변수의 개수와 같은 인자의 개수를 이용하여 호출
fun_res = func_3(6, 7)
# func_3() 함수 호출 -> x = 6, y = 7 대입 
# result = 6 + 7 -> result(13)
# return 되돌려준다. 13을 되돌려준다. 
    # x와 y, result 제거 
# fun_res 13이 대입 

func_4 = function(x, y){
  result = x ^ y
  return(result)
}

print(func_4(10, 3))
print(func_4(3, 10))
print(func_4(y = 3, x = 10))
# 매개변수의 개수와 인자의 개수를 다르게 입력하면 
print(func_4(10))
print(func_4(10, 3, 5))

# 매개변수에 기본값이 지정되어있는 함수 
func_5 = function(x, y = 2){
  result = x ^ y
  return(result)
}
print(func_5(10))
# func_5() 호출 -> x = 10, y = 2 -> result = 10 ^ 2
# return 100
print(func_5(10, 3))
# func_5() 호출 -> x = 10, y = 2, y = 3 -> result = 10 ^ 3
# return 1000

func_6 = function(x){
  y = 2
  result = x ^ y
  return(result)
}
print(func_6(10))
print(func_6(10, 3))

func_7 = function(x = 10, y){
  result = x ^ y
  return(result)
}
print(func_7(,2))
print(func_7(y = 2))

# ... -> 가변인자 호환 매개변수 
# (여러개의 인자를 묶여서 저장할수 있는 기능)
func_8 = function(...){
  result = c(...)
  return(result)
}
print( func_8(5, 3, 1) )

func_9 = function(x){
  result = x
  return(result)
}
print(func_9( c(5, 3, 1) ))

func_10 = function(...){
  result = list(...)
  return(result)
}
print(func_10(x = 5, y = 3, z = 1))

func_11 = function(..., method){
  if(method == 'sum'){
    x = c(...)
    result = 0
    for(i in x){
      result = result + i
      #1
    }
    #2
  }
  #3
  return(result)
}

print(func_11(5, 3, 1, method = 'sum'))

func_12 = function(method , ...){
  if(method == 'sum'){
    x = c(...)
    result = 0
    for(i in x){
      result  = result + i
    }
  }
  return(result)
}
print(func_12( 'sum', 5, 3, 1 ))
#func_12() 호출 -> method = 'sum', ... = 5, 3, 1
# 만약에 method가 'sum'이면? -> 참 
  # x는 벡터 데이터 5, 3, 1 를 저장해라 
  # result를 생성하여 0을 대입 
  # x를 가지고 반복문을 생성 
    # x의 원소들을 result에 더하고 대입 (반복)
# result를 되돌려준다.-> 함수는 종료 

func_13 = function(method, ...){
  x = c(...)
  result = 0
  if(method == 'sum'){
    for (i in x){
      result = result + i
    }
  }else if(method == 'mean'){
    cnt = 0
    for (i in x){
      result = result + i
      cnt = cnt + 1
    }
    result = result / cnt
  }
  return(result)
}
print(func_13('sum', 5, 3, 1))
print(func_13('mean', 5, 3, 1))


