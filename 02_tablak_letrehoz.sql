
CREATE TABLE terem(
       ID NUMBER,
       nev VARCHAR2(50) NOT NULL,
       ferohely number not null,
       emelet number not null,
       created DATE DEFAULT SYSDATE NOT NULL,
       last_modified DATE DEFAULT SYSDATE NOT NULL
);
alter table terem add constraint terem_pk primary key (id);


CREATE TABLE muvesz(
       ID NUMBER,
       vezetek_nev VARCHAR2(100) NOT NULL,
       kereszt_nev VARCHAR2(100) NOT NULL,
       szul_datum DATE NOT NULL,
       varos varchar2 (100) not null,
       email varchar2(200) not null,
       telefon varchar2 (12) not null,
       created DATE DEFAULT SYSDATE NOT NULL,
       last_modified DATE DEFAULT SYSDATE NOT NULL
);
alter table muvesz add constraint muvesz_pk primary key (id);

create table mufaj(
id number,
mufaj_kod char(3),
mufaj_nev varchar2(100),
mod_user varchar2(300),
created_on timestamp,
last_mod timestamp,
DML_FLAG varchar2(1),
VERSION number
);
alter table mufaj add constraint mufaj_pk primary key (id);
ALTER TABLE mufaj ADD CONSTRAINT mufaj_kod_uk UNIQUE (mufaj_kod);


CREATE TABLE szindarab(
       ID NUMBER,
       cim VARCHAR2(100) NOT NULL,
       mufaj_kod char(3) not null,
       katalogus_kod varchar2(10) not null,
       bemutato_datum date not null,
       hossz_perc number not null,
       alapmu_id number,
       rendezo_id number not null,
       created DATE DEFAULT SYSDATE NOT NULL,
       last_modified DATE DEFAULT SYSDATE NOT NULL
);
alter table szindarab add constraint szindarab_pk primary key (id);
ALTER TABLE szindarab ADD CONSTRAINT rendezo_fk FOREIGN KEY (rendezo_id) REFERENCES muvesz(id);
ALTER TABLE szindarab ADD CONSTRAINT alapmu_fk FOREIGN KEY (alapmu_id) REFERENCES szindarab(id);
alter table szindarab add constraint szin_uq unique (katalogus_kod);
ALTER TABLE szindarab ADD CONSTRAINT szin_reg_no_ck CHECK (LENGTH(katalogus_kod) >= 5);
ALTER TABLE szindarab MODIFY CONSTRAINT szin_reg_no_ck DISABLE;
ALTER TABLE szindarab ADD CONSTRAINT mufaj_fk FOREIGN KEY (mufaj_kod) REFERENCES mufaj(mufaj_kod);

CREATE TABLE eloadas(
       ID NUMBER,
       darab_id number not null,
       terem_id number not null,
       idopont date not null,
       jegyar number not null,
       created DATE DEFAULT SYSDATE NOT NULL,
       last_modified DATE DEFAULT SYSDATE NOT NULL
);
alter table eloadas add constraint eloadas_pk primary key (id);
ALTER TABLE eloadas ADD CONSTRAINT darab_fk FOREIGN KEY (darab_id) REFERENCES szindarab(id);
ALTER TABLE eloadas ADD CONSTRAINT terem_fk FOREIGN KEY (terem_id) REFERENCES terem(id);



CREATE TABLE nezo(
       ID NUMBER,
       vezetek_nev VARCHAR2(100) NOT NULL,
       kereszt_nev VARCHAR2(100) NOT NULL,
       szul_datum DATE,
       szul_varos varchar2 (100),
       orszag_kod varchar2(2),
       varos varchar2(100),
       cim varchar2 (250) not null,
       email varchar2(200) not null,
       telefon varchar2 (12) not null,
       created DATE DEFAULT SYSDATE NOT NULL,
       last_modified DATE DEFAULT SYSDATE NOT NULL
);
alter table nezo add constraint nezo_pk primary key (id);


CREATE TABLE jegyvasarlas(
       ID NUMBER,
       eloadas_id number not null,
       nezo_id number not null,
       szek_sor number not null,
       szek_szam number not null,
       vetel_ar number not null,
       vasarlas_datum date not null,
      ertekesites_helye varchar2(250) not null,
       created DATE DEFAULT SYSDATE NOT NULL
);

alter table jegyvasarlas add constraint jegyvasarlas_pk primary key (id);
ALTER TABLE jegyvasarlas ADD CONSTRAINT eloadas_fk FOREIGN KEY (eloadas_id) REFERENCES eloadas(id);
ALTER TABLE jegyvasarlas ADD CONSTRAINT nezo_fk FOREIGN KEY (nezo_id) REFERENCES nezo(id);

comment on table jegyvasarlas is 'Eladott jegyek nyilv ntart sa';
comment on column  jegyvasarlas.eloadas_id is 'FK az eloadas tablahoz';
comment on column  jegyvasarlas.nezo_id is 'FK a nezo tablahoz';


