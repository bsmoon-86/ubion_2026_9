import time 
import requests
import pandas as pd 
from selenium import webdriver
from io import StringIO

# 한국거래소(KIND)에서 상장 회사 목록을 불러온다. (회사명, 종목코드)
list_url = 'https://kind.krx.co.kr/corpgeneral/corpList.do?method=download&searchType=13'
res = requests.get(list_url, headers={'User-Agent': 'Mozilla/5.0'}, timeout=20)
res.raise_for_status()
# 종목코드는 앞자리의 0이 사라지지 않도록 문자형으로 불러온다. 
corp_df = pd.read_html( StringIO(res.content.decode('cp949')), 
                       converters={'종목코드' : str} )[0]

# { 종목명 : 종목코드 } 형태의 딕셔너리 생성 (공백 제거, 대문자로 통일)
name_to_code = {}
for name, code in zip(corp_df['회사명'], corp_df['종목코드']):
    name_to_code[ name.replace(' ', '').upper() ] = code

# 거래소에 등록된 이름과 다르게 부르는 종목은 여기에 추가 
name_to_code['현대차'] = name_to_code['현대자동차']

# 종목 코드의 리스트 생성 
corp_code = []

while True:
    input_name = input("종목명을 입력하시오 (종료는 엔터) :").replace(' ', '').upper()

    if not input_name:
        break

    if input_name in name_to_code:
        corp_code.append(name_to_code[input_name])
    else:
        # 일치하는 종목이 없으면 입력한 글자가 포함된 종목명을 보여준다. 
        similar = [ name for name in name_to_code if input_name in name ]
        print(f"'{input_name}' 종목을 찾을 수 없습니다. 비슷한 종목명 : {similar[:10]}")

# 웹 브라우져 오픈 
driver = webdriver.Chrome()

for code in corp_code:
    url = 'https://comp.wisereport.co.kr/company/c1010001.aspx?cmp_cd='
    sub_url = code
    driver.get( url + sub_url )
    # 해당 페이지의 html문서를 변수에 저장 
    html_str = driver.page_source
    dfs = pd.read_html( StringIO(html_str), attrs = {
        'class' : 'gHead03'
    } )
    # dfs에 있는 데이터프레임들을 모두 csv 파일로 저장 (to_csv에는 파일의 이름이 필요)
    # 파일의 이름은 종목코드+넘버
    for i in range( len(dfs) ):
        dfs[i].to_csv( f"{sub_url}_{i}.csv" , index=False)
    time.sleep(1)
driver.close()