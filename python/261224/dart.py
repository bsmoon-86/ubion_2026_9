import time 
import json
import requests
import pandas as pd

# 함수를 생성 
def openapi(service_key, corp_code, year, rep_type):
    url = 'https://opendart.fss.or.kr/api/fnlttSinglAcnt.json'
    params = {
        'crtfc_key' : service_key, 
        'corp_code' : corp_code, 
        'bsns_year' : year, 
        'reprt_code' : rep_type
    }
    # url, params을 이용해서 요청 
    res = requests.get(url, params)
    try:
        # res.content를 bytes 타입에서 dict 타입으로 변경 -> json.loads()
        json_data = json.loads(res.content)
        if json_data['status'] == "000":
            # 정상 작동 
            df = pd.DataFrame(json_data['list'])
            return df
        else:
            # 연결 후 status가 정상이 아닌경우
            # 데이터의 오류 에러 를 발생 
            raise ValueError("status가 정상이 아닙니다")
    except:
        raise ValueError("응답 메시지가 json의 형태가 아닙니다")


def dartapi(
        service_key, 
        corp_name, 
        rep_type, 
        start_year, 
        end_year, 
        file_path = './'
):
    # 고유번호가 저장되어 있는 데이터를 로드 
    corp = pd.read_csv("corp_code.csv", dtype=str)
    # 종목 이름을 이용하여 고유 번호를 저장 
    flag = corp['corp_name'] == corp_name
    corp_code = corp.loc[flag, 'corp_code'].values[0]
    # 보고서 코드를 리스트로 생성 
    rep_list = {
        '1' : '11013', 
        '2' : '11012', 
        '3' : '11014', 
        '4' : '11011'
    }
    rep_code = rep_list[str(rep_type)]
    # 시작 연도와 종료 연도를 이용하여 반복문을 생성 
    for year in range(int(start_year), int(end_year) + 1 ):
        # openapi() 함수 호출 
        print( corp_code, year, rep_code )
        try : 
            df = openapi(service_key, corp_code, year, rep_code)
        except Exception as e:
            print(e)
            continue
        # df를 파일로 저장 ( 종목이름_연도_보고서타입.csv )
        df.to_csv(f"{file_path}/{corp_name}_{year}_{rep_code}.csv")
        # 딜레이 코드 
        time.sleep(1)