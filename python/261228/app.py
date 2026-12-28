# flask 웹 프레임워크를 로드 
from flask import Flask, render_template, request, redirect
# Flask : 웹 서버를 구축하기 위해 객체를 생성
# render_template : templates 폴더 안에 html문서를 가져오기 위한 기능 
# request : 유저가 보낸 데이터에 접근하기 위한 변수 
# redirect : 특정 주소로 이동 시킨다. 
import pandas as pd 

# Flask라는 클래스를 생성 -> 생성자 함수 호출 
# Flask의 생성자 함수는 필수 인자 1개( 현재 작업중인 파일의 이름 )
# python에 내장된 변수 중에 현재 파일의 이름을 뜻하는 변수 __name__
app = Flask(__name__)


# class에 내장된 함수들을 이용(호출)

# 메뉴판을 생성 

# 함수 앞에 @ --> 데코레이터 함수  -> 함수에 뭔가 특정한 기능을 추가 
# app.route() -> 네비게이터 함수 -> 특정 주소로 요청이 들어왔을때 아래의 함수를 호출 
# root_url : http://127.0.0.1:5000 , route() 안에 주소 : '/'
# http://127.0.0.1:5000/ 요청이 들어왔을때 index 함수를 호출 
@app.route("/")
def index():
    # return ('Hello World')
    # templates 폴더 안에 index.html를 되돌려준다. 
    return render_template('index.html')

@app.route("/second")
def second():
    # 유저가 보낸 데이터는 input_id  = data  & input_pass = data
    # 유저가 보낸 데이터를 확인 ( request를 이용해서 유저가 보낸 데이터를 확인 )
    # get 방식으로 보낸 데이터는 request 안에 args에 데이터가 존재 
    print(request.args)
    # request.args --> { 'input_id' : 'asdf', 'input_pass' : '1234' }
    # 유저가 입력한 id 값만 추출하려면?
    user_id = request.args['input_id']
    user_pass = request.args['input_pass']
    print(f"유저가 보낸 아이디 값은 {user_id}, 유저가 보낸 비밀번호는 {user_pass}")
    # 유저가 보낸 아이디가 test 이고 비밀번호가 1234라면 로그인 성공 
    # 아닌 경우에는 로그인 실패 
    if (user_id == 'test') and (user_pass == '1234'):
        return ('로그인 성공')
    else:
        # return ('로그인 실패')
        # 로그인 실패 시 로그인 화면으로 돌아간다. 
        return redirect('/')
    
    # return ('<h1>Hello World</h1>')

# /signup 주소로 post 방식으로 요청이 들어왔을 때
@app.route('/signup', methods=['post'])
def signup():
    # 유저가 보낸 데이터를 확인 
    # _id = data & _pass = data
    # post 방식으로 보낸 데이터는 request.form 에 존재 
    print(request.form)
    # request.form -> { '_id' : value, '_pass' : value }
    user_id = request.form['_id']
    user_pass = request.form['_pass']
    print(f'유저가 입력한 아이디는 {user_id}, 비밀번호는 {user_pass}')
    # 로그인 성공 시 새로운 페이지를 보여준다. 
    # 로그인이 실패하면 로그인 화면으로 돌아간다. 
    if (user_id == 'test') and (user_pass == '1234'):
        return render_template('main.html')
    else:
        return redirect('/')
    # return ""  

# dashboard.html를 보여주기 위한 url을 하나 생성 
@app.route('/dashboard')
def dashboard():
    # 외부의 csv 파일을 로드(AAPL.csv) -> 하위의 30개의 데이터만 추출
    # Date 컬럼의 데이터를 따로 추출하여 리스트 형태로 변환 
    # Adj Close 컬럼의 데이터를 따로 추출하여 리스트 형태로 변환
    # 해당 데이터들을 html과 함께 유저에게 보낸다. 
    df = pd.read_csv("../csv/aapl.csv") 
    df = df.tail(30)
    # Date 컬럼의 데이터만 추출
    date_list = df['Date'].to_list()
    # Adj Close 컬럼의 데이터만 추출하여 리스트로 저장
    close_list = df['Adj Close'].to_list()
    return render_template('dashboard.html', date = date_list, close = close_list)


# run() : 웹 서버를 실행 
app.run(debug=True)