# 라이브러리를 로드 
from flask import Flask, render_template, request, redirect
import pandas as pd 
# 우리가 생성한 모듈을 로드 (path에 해당 파일 이동시켜둔 sql.py 로드)
import sql
# 현재 경로에 있는 query.py 파일을 로드 
import query

# Flask class 생성 
app = Flask(__name__)

# sql 모듈 안에 MyDB class 생성 ( 기본값을 이용하면 로컬 DB접속 )
db = sql.MyDB()

# table을 생성하는 쿼리문을 query 모듈 안에서 가지고 온다. 
db.sql_query(
    query.create_query
)
# 쿼리문을 실행한 뒤 DB server와의 연결을 종료
db.db_commit()


# 로그인 / 회원 가입 / 로그인 성공하면 보여지는 하나의 페이지 

# http://127.0.0.1:5000/ 으로 요청이 들어왔을때 signup()함수를 호출
@app.route("/")
def signin():
    # 로그인 화면을 되돌려준다. 
    # templates/signup.html을 로드하여 되돌려준다. 
    return render_template('signin.html')

# 회원 가입 페이지를 보여주는 주소 생성 
@app.route('/signup')
def signup():
    # 회원 가입 페이지를 되돌려준다. 
    return render_template('signup.html')

# 유저가 보낸 ID, PASSWORD를 받는 주소를 생성 
@app.route('/login', methods=['post'])
def login():
    # 유저가 보낸 데이터를 변수에 저장 
    # ( post 방식으로 들어온 데이터는 request.form에 존재 -> dict 형태 )
    user_id = request.form['input_id']
    user_pass = request.form['input_pass']
    print( f"POST : /login -> data ( id : {user_id}, pass : {user_pass} )" )
    # DB Server와 연결해서 user_id, user_pass의 값이 존재하는가 확인 
    # select 쿼리문을 실행 -> 결과를 받아서 확인 
    res = db.sql_query(
        query.login_query, 
        [user_id, user_pass]
    )
    # res가 존재한다면(길이가 0이 아닌경우) -> 로그인 성공 
    if len(res) != 0 :
        # 로그인이 성공한 경우 
        # res -> [ {'id' : xxxx, 'pass' : xxxx, 'name' : xxxxx, 'age' :xxx} ]
        user_name = res[0]['name']
        # 다른 주소로 이동 -> 데이터를 담아서 보낸다. 
        # 주소에 데이터를 담는 경우 -> url?key=value&key2=value2
        return redirect(f"/main?name={user_name}&corp_name=aapl")
    else:
        # 로그인이 실패하는 경우 -> 로그인 화면으로 되돌아간다. 
        return redirect('/')

# 회원 가입 페이지에서 회원 정보를 받아오는 주소를 생성
@app.route('/signup2', methods=['post'])
def signup2():
    # post 방식으로 보낸 데이터를 하나씩 변수에 저장 
    user_id = request.form['input_id']
    user_pass = request.form['input_pass']
    user_name = request.form['input_name']
    user_age = request.form['input_age']
    print(f"POST : /signup2 -> data ( id : {user_id}, pass : {user_pass}, name : {user_name}, age : {user_age} )")
    # 유저가 보낸 데이터를 이용해서 insert 쿼리문을 실행 (query 안에 signup_query 사용)
    res = db.sql_query(
        query.signup_query, 
        [user_id, user_pass, user_name, user_age]
    )
    db.db_commit()
    if res == 'Error':
        # 쿼리문이 정상적으로 작동하지 않은 경우
        return '중복된 아이디입니다.'
    # 정상적으로 회원가입이 성공하면 로그인 화면으로 되돌아간다. 
    return redirect('/')

# /main 주소를 생성 
@app.route('/main')
def main():
    # 유저의 이름, 회사의 이름 데이터를 받아온다. 
    # get 방식으로 보낸 데이터 -> request.args
    # /main?name=xxxx&corp_name=xxxx
    user_name = request.args['name']
    corp_name = request.args['corp_name']
    print(f"GET : /main data -> ( name : {user_name}, corp : {corp_name} )")
    # corp_name --> csv 파일의 이름 
    df = pd.read_csv(f"../csv/{corp_name}.csv")
    # 하위의 20개의 데이터만 추출 
    df = df.tail(20)
    cols =df.columns.to_list()
    # 데이터프레임에 value들을 리스트로 변환 --> 2차원 리스트 생성 
    vals = df.values.tolist()
    print(f"DataFrame Columns : {cols} \n values : {vals}")
    return render_template('main.html', 
                           columns = cols, values = vals, name = user_name)




app.run(debug=True)