import pymysql

class MyDB:
    # 생성자 함수 
    # self : 자기 자신을 의미한다. 생성된 class의 주소값을 대입 (자동 대입)
    def __init__(
            self, 
            host = '127.0.0.1', 
            port = 3306, 
            user = 'root', 
            password = '1234', 
            database = 'ubion'
    ):
        # 입력받은 데이터를 각각 self.변수에 대입하여 저장 
        self.host = host
        self.port = port
        self.user = user
        self.password = password
        self.database = database

    # sql_query() 함수를 선언 
    def sql_query( self, query, args = [] ):
        try :
            # 서버와의 연결 (  )
            self.db = pymysql.connect(
                host = self.host, 
                port = self.port, 
                user = self.user, 
                password = self.password, 
                database= self.database
            )
            # 가상 공간 생성 
            self.cursor = self.db.cursor(pymysql.cursors.DictCursor)
            # self.db, self.cursor를 생성자 함수가 아닌 내장 함수 sql_query() 
            # 에서 변수를 생성하는 이유는 서버와의 연결이 종료가 되었을때 
            # 다시 서버에서 연결할 수 있도록 내장 함수에 입력 

            # query, args를 이용해서 execute --> DDL, DML 명령어 모두 공통의 작업
            self.cursor.execute(query, args)

            # query가 SELECT문이라면 
            if query.upper().lstrip().startswith('SELECT'):
                # SELECT 문 인 경우 실행할 영역 
                result = self.cursor.fetchall()
            else:
                result = 'Query OK'
        except Exception as e:
            print(e)
            result = 'Error'
        return result
    
    def db_commit(self):
        # cursor, server 동기화 
        self.db.commit()
        print("서버 동기화 완료")
        self.db.close()
        print("서버 연결 종료")