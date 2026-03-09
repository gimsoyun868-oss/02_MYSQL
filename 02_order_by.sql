-- 02_order by: 결과 집합 (Result Set)을 기준에 따라 정렬 

--메뉴 가격 오름차순(ASC)정렬, 내림차순 (DESC) 정렬

SELECT
    menu_code,
    menu_name,
    menu_price

FROM
    tbl_menu

ORDER BY
    #menu_price ASC;
    menu_price DESC;
-

--연산결과로 정렬 

SELECT
    menu_code,
    menu_name,
    menu_price * menu_code '연산결과'

FROM
    tbl_menu


ORDER BY
    menu_price * menu_code;
    연산결과; --select 절의 별칭을 사용할 수 있음.

--field 내장 함수 
SELECT FIELD('A','A','B','C');

SELECT FIELD('B','A','B','C');

SELECT FIELD('C','A','B','C');

---field 내장 함수를 order by 절에서 사용하면 
--숫자  크기, 문자 순서와 무관하게 특정한 값을 우선적으로 정렬하는 용도로 사용 가능

SELECT
    menu_name,
    orderable_status
FROM
    tbl_menu
ORDER BY
    FIELD(orderable_status, 'N', 'Y');

--NULL값을 포함한 정렬 
SELECT
    category_code,
    category_name,
    ref_category_code

FROM
    tbl_category

ORDER BY 

--오름차순 시 NULL (default) -null 값을 더 작게 취급
    --ref_category_code ASC;

--오름 차순 NULL 뒤로  ( IS NULL로 True,False판단)
    --ref_cateegory_code IS NULL, ref_category_code ASC;
--내림차순 시 NULL 뒤로 (default) - null값을 더 작게 취급함
    --ref_category_code DESC;
--내림차순 시 NULL 앞으로(IS NOT NULL 로 True, False판단)
     ref_category_code IS NOT NULL, ref_category_code DESC;
