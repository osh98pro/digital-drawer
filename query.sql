--1. 장르 조건 필터링 및 정렬
SELECT 영화번호, 영화이름, 장르, 영화길이
FROM 영화
WHERE 장르 = '액션'
ORDER BY 영화길이 DESC;
--2. 상영시간 범위 필터링
SELECT 영화번호, 영화이름, 장르, 영화길이
FROM 영화
WHERE 영화길이 BETWEEN 110 AND 150
ORDER BY 영화길이 ASC
LIMIT 3;
--3 이름 패턴 매칭 및 번호 범위 조회
SELECT 회원번호, 이름
FROM 회원
WHERE 이름 LIKE '김%'
   OR 회원번호 <= 3
ORDER BY 회원번호 ASC;
--4. 높은 평점 목록 조회
SELECT 평점번호, 회원번호, 영화번호, 평가점수
FROM 영화평점
WHERE 평가점수 >= 4.5
ORDER BY 평가점수 DESC, 평점번호 ASC
LIMIT 3;
--5. 회원 영화 평점 정보 결합
SELECT h.이름, m.영화이름, r.평가점수
FROM 영화평점 r
INNER JOIN 회원 h
  ON r.회원번호 = h.회원번호
INNER JOIN 영화 m
  ON r.영화번호 = m.영화번호;

--6. 영화별 평점과 리뷰 함께 조회
  SELECT m.영화이름, h.이름, r.평가점수, rv.리뷰
FROM 영화평점 r
INNER JOIN 영화 m
  ON r.영화번호 = m.영화번호
INNER JOIN 회원 h
  ON r.회원번호 = h.회원번호
INNER JOIN 리뷰 rv
  ON r.회원번호 = rv.회원번호
 AND r.영화번호 = rv.영화번호;

--7. 작성 리뷰가 없는 회원 포함 조회
 SELECT m.영화번호, m.영화이름, r.평가점수
FROM 영화 m
LEFT JOIN 영화평점 r
  ON m.영화번호 = r.영화번호;
--8. 장르별 영화 수 및 평균 상영시간 집계
  SELECT h.회원번호, h.이름, rv.리뷰번호, rv.리뷰
FROM 회원 h
LEFT JOIN 리뷰 rv
  ON h.회원번호 = rv.회원번호;
--9. 영화별 평균 평점 및 평가 건수 집계
SELECT 장르,
    COUNT(*) AS 영화_수,
    AVG(영화길이) AS 평균_영화길이
FROM 영화
GROUP BY 장르;

--10. 장르별 총 상영시간 및 평균 상영시간
SELECT 영화번호,
    COUNT(평점번호) AS 평가_수,
    AVG(평가점수) AS 평균_점수
FROM 영화평점
GROUP BY 영화번호;
--11. 장르별 총 상영시간 및 평균 상영시간
SELECT 장르,
       SUM(영화길이) AS 총_상영시간,
       AVG(영화길이) AS 평균_상영시간
FROM 영화
GROUP BY 장르
HAVING SUM(영화길이) >= 200;

--12. 전체 평균 영화길이 보다 긴 영화 조회
SELECT 영화번호, 영화이름, 장르, 영화길이
FROM 영화
WHERE 영화길이 > (
  SELECT AVG(영화길이)
  FROM 영화
);
--13. 특정장르 영화시간 수정
UPDATE 영화
SET 영화길이 = 영화길이 + 5
WHERE 장르 = '애니메이션';
--14. 특정조건 리뷰 삭제
DELETE FROM 리뷰
WHERE 회원번호 = 9
  AND 영화번호 = 9;
--15. 인덱스 생성
CREATE INDEX idx_영화평점_영화번호_평가점수
ON 영화평점 (영화번호, 평가점수 DESC);