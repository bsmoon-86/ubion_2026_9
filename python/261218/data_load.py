import os 
import pandas as pd

def path_data_load_list(
        file_path : str,
        file_ext = 'csv'
):
    # file_ext 5개의 값에 포함되어있지 않으면 함수 종료 
    if file_ext not in ['csv', 'json', 'xml', 'xlsx', 'xls', 'all']:
        print("file_ext의 값이 잘못되었습니다")
        return ''
    
    file_path += '/'
    # 파일 목록 생성
    file_list = os.listdir(file_path)
    # 빈 리스트 생성 
    result = []
    # 반복문을 이용해서 데이터들을 로드 
    for file in file_list:
        read_path = file_path + file
        df = pd.DataFrame()
        ext = file.split('.')[-1]
        if file_ext == 'all':
            # csv, json, xml, excel 파일들을 모두 로드하여 result에 추가 
            # file에서 확장자가 엑셀이라면
            if ext in ['xlsx', 'xls']:
                df = pd.read_excel(read_path)
            elif ext == 'csv':
                # read 함수 도중 에러가 발생하면 encoding을 cp949로 변경 
                try:
                    df = pd.read_csv(read_path)
                except Exception as e:
                    print('Encoding Error')
                    df = pd.read_csv(read_path, encoding='cp949')
            elif ext == 'json':
                # read 함수 도중 에러가 발생하면 encoding을 cp949로 변경 
                try:
                    df = pd.read_json(read_path)
                except Exception as e:
                    print('Encoding Error')
                    df = pd.read_json(read_path, encoding='cp949')
            elif ext == 'xml':
                # read 함수 도중 에러가 발생하면 encoding을 cp949로 변경 
                try:
                    df = pd.read_xml(read_path)
                except Exception as e:
                    print('Encoding Error')
                    df = pd.read_xml(read_path, encoding='cp949')
            else:
                continue
        else:
            # 매개변수 file_ext가 all이 아닌 경우
            # file의 확장자(ext)가 file_ext와 같은 경우에만 실행 
            if ext == file_ext:
                if file_ext in ['xlsx', 'xls']:
                    df = pd.read_excel(read_path)
                elif file_ext == 'csv':
                    try:
                        df = pd.read_csv(read_path)
                    except Exception as e:
                        print('Encoding Error')
                        df = pd.read_csv(read_path, encoding='cp949')
                elif file_ext == 'json':
                    try:
                        df = pd.read_json(read_path)
                    except Exception as e:
                        print('Encoding Error')
                        df = pd.read_json(read_path, encoding='cp949')
                elif file_ext == 'xml':
                    try:
                        df = pd.read_xml(read_path)
                    except Exception as e:
                        print('Encoding Error')
                        df = pd.read_xml(read_path, encoding='cp949')
                else:
                    continue
        # df를 result에 추가 -> df가 존재하는 경우에만 추가 
        if len(df) != 0:
            result.append(df)
    return result

def path_data_load(
        file_path : str, 
        file_ext = 'csv'
):
    """
        이 함수는 2개의 매개변수가 있다. 
        file_path의 의미는 우리가 불러오려고 하는 파일의 경로를 의미합니다
        해당 변수는 필수 입력 값이고 
        file_ext는 해당 경로에서 확장자를 선택하는 변수입니다. 
        기본 값은 csv로 되어있으며 다른 종류로는 json, xml, excel 있습니다. 
        all을 선택한다면 해당 경로의 csv, json, xml, excel 파일들을 모두 로드하여
        하나의 데이터프레임으로 되돌려줍니다. 
    """
    # file_ext가 5가지의 종류에 포함되어 있지 않으면 함수 종료 
    if file_ext not in ['csv', 'json', 'xml', 'xlsx', 'xls', 'all']:
        print(" file_ext에는 csv, json, xml, excel, all 만 사용이 가능합니다 ")
        return ""

    # file_path에 '/' 추가 
    file_path += '/'
    # file_path = file_path + '/'

    # 파일의 목록을 생성한다. 
    file_list = os.listdir(file_path)

    # 비어있는 데이터프레임을 생성 
    result = pd.DataFrame()

    # file_list를 이용하여 반복문을 생성 
    for file in file_list:
        # file? -> 파일 목록의 파일이름.확장자가 하나씩 대입되면서 반복 
        read_path = file_path + file   # read_xxx() 함수에서 경로로 사용되는 부분
        if file_ext != 'all':           # all 인 경우는 모든 확장자를 로드 
            if file.endswith(file_ext): # ext의 확장자로 끝나는 파일들만 활용
                if file_ext == 'csv':
                    df = pd.read_csv(read_path)
                elif file_ext == 'json':
                    df = pd.read_json(read_path)
                elif file_ext == 'xml':
                    df = pd.read_xml(read_path)
                elif file_ext in ['xlsx', 'xls']:
                    df = pd.read_excel(read_path)
                else:
                    continue
            else:
                # 지정한 확장자가 아닌 파일인 경우 df를 초기화한다. 
                df = pd.DataFrame()
        else:   
            # file_ext가 all인 경우 실행되는 부분
            if file.split('.')[-1] == 'csv':
                df = pd.read_csv(read_path)
            elif file.split('.')[-1] == 'json':
                df = pd.read_json(read_path)
            elif file.split('.')[-1] == 'xml':
                df = pd.read_xml(read_path)
            elif file.split('.')[-1] in ['xlsx', 'xls']:
                df = pd.read_excel(read_path)
            else:
                continue
        # result와 df를 결합 ( df가 존재하지 않으면 에러가 발생  )
        # concat() 함수 호출을 시도한다. 
        try:
            result = pd.concat( [result, df] )
        except Exception as e:
            # print(e)
            pass
    if len(result) == 0:
        print(f"{file_path} 경로 상에 {file_ext}확장자 파일이 존재하지 않습니다.")
    # 결과를 되돌려준다. (인덱스를 초기화하고 기존의 인덱스는 제거)
    return result.reset_index(drop=True)
    