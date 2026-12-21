use `ubion`;

# emp 테이블에서 특정 사원의 정보들을 추출 
SELECT * FROM `emp`;
# JOB이 MANAGER인 사원의 정보를 추출
SELECT * FROM `emp` WHERE `job` = 'MANAGER';
# DEPNO가 20번이고 SAL이 1000 이상인 사원의 모든 정보를 추출
SELECT * FROM `emp` WHERE `DEPTNO` = 20 and `SAL` >= 1000;

# DEPTNO가 20 이거나 30인 사원의 모든 정보를 추출
SELECT * FROM `emp` WHERE `DEPTNO` = 20 or `DEPTNO` = 30;
SELECT * FROM `emp` WHERE `DEPTNO` IN (20, 30);

# JOB이 MANAGER인 사원의 이름을 추출 
SELECT `ENAME` FROM `emp` WHERE `JOB` = 'MANAGER';

# JOB이 SALESMAN이 아니고 SAL이 2000 이상인 
# 사원의 이름과 부서의 번호를 추출
SELECT `ENAME`, `DEPTNO` FROM `emp` 
WHERE `JOB` != 'SALESMAN' AND `SAL` >= 2000;

# SAL 이 1500이상이고 2500이하인 사원의 정보 추출 
SELECT * FROM `emp` WHERE
`SAL` >= 1500 AND `SAL` <= 2500;
SELECT * FROM `emp` WHERE 
`SAL` BETWEEN 1500 AND 2500;

# 사원의 이름이 's'로 시작하는 사원의 정보를 확인 
# ~ 와 같은? -> LIKE
SELECT * FROM `emp` 
WHERE `ENAME` LIKE 'S%';

# 사원의 이름이 'S'로 끝나는 사원의 정보를 확인 
SELECT * FROM `emp`
WHERE `ENAME` LIKE '%S';

# 사원의 이름에 'S'가 들어가는 사원의 정보를 확인 
SELECT * FROM `emp`
WHERE `ENAME` LIKE '%S%';


# 조인 결합 
SELECT * FROM 
`emp` LEFT JOIN `dept`
ON `emp`.`DEPTNO` = `dept`.`DEPTNO`;

SELECT `a`.`ENAME`, `b`.`LOC` 
FROM `emp` `a` INNER JOIN `dept` `b`
ON `a`.`DEPTNO` = `b`.`DEPTNO`;

SELECT * FROM 
`emp` RIGHT JOIN `dept`
ON `emp`.`DEPTNO` = `dept`.`DEPTNO`;

# 부서의 지역이 NEW YORK인 사원의 정보를 확인 
SELECT * FROM 
`emp` INNER JOIN `dept`
ON `emp`.`DEPTNO` = `dept`.`DEPTNO`
WHERE `LOC` = 'NEW YORK';

SELECT * FROM `emp`
WHERE `DEPTNO` IN
(SELECT `DEPTNO` FROM `dept`
WHERE `LOC` = 'NEW YORK');

# 유니언 결합 
SELECT * FROM `tran_1`
UNION
SELECT * FROM `tran_2`; 

# ``를 사용하는 이유 -> 테이블의 이름이나 컬럼의 이름에 공백이 존재하는 경우 사용
SELECT * FROM `sales records`;

# 그룹화 -> GROUP BY 
# 그룹의 연산은? -> SELECT 뒤 컬럼을 선택하는 부분에서 함수를 이용
# 그룹화를 하기 전에 인덱스를 필터 -> WHERE
# 그룹화 후 인덱스를 필터 -> HAVING
# 정렬을 변경 -> ORDER BY (ASC : 오름차순 정렬, DESC : 내림차순 정렬)
# 데이터 출력의 인덱스의 수를 지정 -> LIMIT 

# 대륙별 총 이윤의 합계를 확인 
SELECT `Region`, SUM(`Total Profit`) `Profit`
FROM `sales records`
GROUP BY `Region`
ORDER BY `Profit` DESC;

# 아시아 대륙에서 국가별 총 이윤의 합계가 
# 가장 낮은 5개를 국가를 출력하시오  
SELECT `Country`, sum(`Total Profit`) `Profit`
FROM `sales records` 
WHERE `Region` = 'Asia'
GROUP BY `Country`
ORDER BY `Profit`
LIMIT 5;

# 아시아 대륙에서 국가별 총 이윤의 합계를 구한뒤 
# 총 이윤 합계의 값이 2000만 이상 국가들을 출력한다. 
SELECT `Country`, SUM(`Total Profit`) `Profit`
FROM `sales records`
WHERE `Region` = 'Asia'
GROUP BY `Country`
HAVING `Profit` >= 20000000
ORDER BY `Profit` DESC;







