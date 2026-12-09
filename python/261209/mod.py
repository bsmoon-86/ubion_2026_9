# class 선언 
class Bank:
    # class 변수를 2개 생성 
    user_cnt = 0
    total_cost = 0

    # 자식 클래스에서 user_cnt, total_cost를 자식의 클래스 변수로 저장하는 함수 
    @classmethod 
    def add_class_vari(cls):
        if "user_cnt" not in cls.__dict__:
            # cls -> 현재 사용이 되고 있는 클래스의 이름
            # .__dict__ -> 클래스에서 사용이 되는 클래스 변수의 목록 
            # Bank에서 add_class_vari() 함수가 호출이 되면 조건문은 거짓 
            # 자식 클래스에서 해당 함수가 호출이 되면 
            # Life 클래스에는 조건이 참
            cls.user_cnt = 0
        if 'total_cost' not in cls.__dict__:
            cls.total_cost = 0

    # user_cnt를 1씩 증가시키는 함수를 선언 
    @classmethod 
    def add_user_cnt(cls):
        cls.user_cnt += 1

    # total_cost를 변경하는 함수 
    @classmethod 
    def change_total_cost(cls, _type, _balance):
        # _type : 0이면 감소, 1이면 증가
        if _type == 0:
            cls.total_cost -= _balance
        elif _type == 1:
            cls.total_cost += _balance

    # 생성자 함수 선언 -> 계좌를 개설한다. 
    # def __init__(self, _name, _birth, _balance = 0, _log = []):
    def __init__(self, _name, _birth, _balance = 0):
        # 계좌의 정보들을 저장 
        self.name = _name
        self.birth = _birth
        self.balance = _balance
        # self.log = _log
        self.log = []
        # user_cnt를 1 증가시킨다. ( self에 포함이 아니라 Bank에 포함된 user_cnt )
        # Bank.user_cnt += 1
        self.add_user_cnt()
        # total_cost에 _balance만큼 증가시킨다. 
        # Bank.total_cost += _balance
        self.change_total_cost(1, _balance)

    # 입/출금 함수 선언 
    def change_cost(self, _type, _balance):
        # _type이 1이면 입금, _type이 0이면 출금
        if _type == 1:
            # 입금 상황 -> _balance만큼 self.balance 증가 
            # total_cost도 증가 
            self.balance += _balance
            # Bank.total_cost += _balance
            self.change_total_cost(1, _balance)
            # 입금 내역을 log에 추가 --> { 타입 : 입금, 금액 : xxx, 잔액 : xxxx }
            self.log.append(
                {
                    '타입' : '입금', 
                    '금액' : _balance, 
                    '잔액' : self.balance
                }
            )
        elif _type == 0:
            # 출금 상황 -> 출금하려는 금액이 잔액보다 작거나 같은 경우에만 출금 성공
            if _balance <= self.balance:
                # 출금의 성공 상황 
                self.balance -= _balance
                # Bank.total_cost -= _balance
                self.change_total_cost(0, _balance)
                # 출금 내역을 추가 
                self.log.append(
                    {
                        '타입' : '출금', 
                        '금액' : _balance, 
                        '잔액' : self.balance
                    }
                )
            else:
                # 출금이 실패하는 상황 
                print(f"출금하려는 금액이 {_balance}이고 현재 잔액이 {self.balance}입니다. 잔액이 부족합니다")
                # print(
                #     "출금하려는 금액이 " + str(_balance) + "이고 현재 잔액이 " + str(self.balance) + "입니다. 잔액이 부족합니다"
                # )
        else:
            # _type이 0, 1이 아닌 경우 
            print("_type은 0과 1만 사용이 가능합니다.")
    # 계좌의 내역을 출력하는 함수를 선언 ( 최근 내역을 확인(5개) )
    def view_log(self):
        print( self.log[-5:] )

now_date = '2026-12-08'

def func_1(_x, _y):
    return _x ** _y