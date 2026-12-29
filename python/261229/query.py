# DB server에 user_list table을 존재하지 않는다면 생성하고 존재하면 pass
create_query = """
    CREATE TABLE IF NOT EXISTS `user_list`
    (
        `id` varchar(32) primary key, 
        `pass` varchar(32) not null, 
        `name` varchar(32) not null, 
        `age` int
    )
"""

# 회원 가입 쿼리문을 작성 
signup_query = """
    INSERT INTO `user_list`
    VALUES (%s, %s, %s, %s)
"""

# 로그인 쿼리문을 작성
login_query = """
    SELECT * FROM `user_list`
    WHERE `id` = %s 
    AND `pass` = %s
"""