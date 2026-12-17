PRAGMA foreign_keys = ON;

CREATE TABLE 영화(
    영화번호 INTEGER PRIMARY KEY,
    영화이름 VARCHAR(30) NOT NULL,
    장르 VARCHAR(20),
    영화길이 INTEGER,
    UNIQUE(영화번호)
);

CREATE TABLE 회원(
    회원번호 INTEGER PRIMARY KEY,
    이름 VARCHAR(20) NOT NULL,
    UNIQUE(회원번호)
);

CREATE TABLE 영화평점(
    평점번호 INTEGER PRIMARY KEY,
    회원번호 INTEGER NOT NULL REFERENCES 회원(회원번호),
    영화번호 INTEGER NOT NULL REFERENCES 영화(영화번호),
    평가점수 REAL,
    UNIQUE(회원번호, 영화번호)
);

CREATE TABLE 리뷰(
    리뷰번호 INTEGER PRIMARY KEY,
    회원번호 INTEGER NOT NULL REFERENCES 회원(회원번호),
    영화번호 INTEGER NOT NULL REFERENCES 영화(영화번호),
    리뷰 VARCHAR(100),
    UNIQUE(회원번호, 영화번호)
);
