
-- Small synthetic fixture with a World-style schema.
CREATE TABLE country (
    Code CHAR(3) PRIMARY KEY,
    Name VARCHAR(60) NOT NULL,
    Continent VARCHAR(40) NOT NULL,
    Region VARCHAR(60) NOT NULL,
    Population INTEGER NOT NULL,
    LifeExpectancy DECIMAL(4,1),
    GNP DECIMAL(14,2)
);

CREATE TABLE city (
    ID INTEGER PRIMARY KEY,
    CountryCode CHAR(3) NOT NULL REFERENCES country(Code),
    Population INTEGER NOT NULL
);

CREATE TABLE countrylanguage (
    CountryCode CHAR(3) NOT NULL REFERENCES country(Code),
    Language VARCHAR(60) NOT NULL,
    IsOfficial CHAR(1) NOT NULL CHECK (IsOfficial IN ('T', 'F')),
    PRIMARY KEY (CountryCode, Language)
);

INSERT INTO country VALUES
    ('NVA', 'Novara', 'Asia', 'Eastern Asia', 140000000, 74.5, 560000),
    ('VER', 'Veridia', 'Asia', 'Eastern Asia', 90000000, 79.0, 310000),
    ('LUM', 'Lumen', 'Europe', 'Western Europe', 42000000, 81.2, 290000),
    ('EST', 'Estara', 'Europe', 'Western Europe', 18000000, NULL, NULL);

INSERT INTO city VALUES
    (1, 'NVA', 400000), (2, 'NVA', 200000), (3, 'VER', 300000),
    (4, 'LUM', 250000), (5, 'LUM', 450000);

INSERT INTO countrylanguage VALUES
    ('NVA', 'Noran', 'T'), ('VER', 'Noran', 'T'), ('VER', 'Verin', 'T'),
    ('LUM', 'Lumenic', 'T'), ('EST', 'Estaran', 'T'), ('EST', 'Noran', 'F');
