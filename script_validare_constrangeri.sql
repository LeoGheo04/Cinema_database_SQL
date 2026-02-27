-- Validare constrangeri PK

    -- Tabela FILME
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.FILME_PK) violated
    INSERT INTO FILME(ID_FILM, TITLU)
    VALUES( (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar'), 'Terminator 3');


    -- Tabela DETALII_FILME
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.DETALII_FILME_PK) violated
    INSERT INTO DETALII_FILME(ID_FILM, RATING_VARSTA)
    VALUES((SELECT DF.ID_FILM FROM DETALII_FILME DF JOIN FILME F ON F.ID_FILM = DF.ID_FILM WHERE TITLU = 'Interstellar'), DEFAULT);


    -- Tabela filme_genuri_filme_fk
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.FILME_GENURI_FILME_FK_PK) violated
    INSERT INTO filme_genuri_filme_fk(FILME_ID_FILM, GENURI_FILME_ID_GEN)
    VALUES( (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar'), (SELECT ID_GEN FROM GENURI_FILME WHERE NUME_GEN = 'Fictiune'));

    -- Tabela filme_regizori_filme_fk
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.FILME_REGIZORI_FILME_FK_PK) violated
    INSERT INTO filme_regizori_filme_fk(FILME_ID_FILM, REGIZORI_FILME_ID_REGIZOR)
    VALUES( (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar'), (SELECT ID_REGIZOR FROM REGIZORI_FILME WHERE NUME_REGIZOR = 'Christopher Nolan'));


    -- Tabela GENURI_FILME
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.GENURI_FILME_PK) violated
    INSERT INTO GENURI_FILME(ID_GEN, NUME_GEN)
    VALUES( (SELECT ID_GEN FROM GENURI_FILME WHERE NUME_GEN = 'Fictiune'), 'sci-fi');


    -- Tabela REGIZORI_FILME
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.REGIZORI_FILME_PK) violated
    INSERT INTO REGIZORI_FILME(ID_REGIZOR, NUME_REGIZOR)
    VALUES( (SELECT ID_REGIZOR FROM REGIZORI_FILME WHERE NUME_REGIZOR = 'Christopher Nolan'), 'Christopher N.');


    -- Tabela PROIECTII
    -- Inserare proiectie pentru a verifica corect constrangerea
    INSERT INTO PROIECTII(ID_PROIECTIE, ORAR_INCEPUT, ORAR_SFARSIT, PRET_BILET, ID_FILM, ID_SALA)
    VALUES (
        999,
        TO_DATE('19:20 19/12/2025', 'HH24:MI DD/MM/YYYY'),
        TO_DATE('22:45 19/12/2025', 'HH24:MI DD/MM/YYYY'),
        50,
        (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar'),
        10
    );
    -- Verificare constrangere:
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.PROIECTII_PK) violated
    INSERT INTO PROIECTII(ID_PROIECTIE, ORAR_INCEPUT, ORAR_SFARSIT, PRET_BILET, ID_FILM, ID_SALA)
    VALUES (
        999,
        TO_DATE('16:20 11/02/2025', 'HH24:MI DD/MM/YYYY'),
        TO_DATE('19:45 11/02/2025', 'HH24:MI DD/MM/YYYY'),
        52,
        (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar'),
        10
    );


    -- Tabela SALI
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.SALI_PK) violated
    INSERT INTO SALI(ID_SALA, MAX_RAND, MAX_POZITIE)
    VALUES(10, 20, 20);

    -- Tabela SCAUNE
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.SCAUNE_PK) violated
    INSERT INTO SCAUNE(ID_SCAUN, RAND, POZITIE, ID_SALA)
    VALUES ( 
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND SC.RAND = 10 AND SC.POZITIE = 10),
        12,
        1,
        10
    );


    -- Tabela BILETE
    -- Inserare bilet pentru a verifica corect constrangerea
    INSERT INTO BILETE(ID_BILET, DATA_ACHIZITIONARII, ID_PROIECTIE, ID_SCAUN, ID_CLIENT)
    VALUES (
        999999,
        DEFAULT,
        (SELECT P.ID_PROIECTIE FROM PROIECTII P JOIN FILME F ON P.ID_FILM = F.ID_FILM WHERE TITLU = 'Interstellar' AND TO_CHAR(ORAR_INCEPUT, 'HH24:MI DD/MM/YYYY') = '10:20 01/12/2025'),
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND RAND = 12 AND POZITIE = 1),
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com')
    );
    -- Verificare constrangere:
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.BILETE_PK) violated
    INSERT INTO BILETE(ID_BILET, DATA_ACHIZITIONARII, ID_PROIECTIE, ID_SCAUN, ID_CLIENT)
    VALUES (
        999999,
        DEFAULT,
        (SELECT P.ID_PROIECTIE FROM PROIECTII P JOIN FILME F ON P.ID_FILM = F.ID_FILM WHERE TITLU = 'Interstellar' AND TO_CHAR(ORAR_INCEPUT, 'HH24:MI DD/MM/YYYY') = '10:20 01/12/2025'),
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND RAND = 12 AND POZITIE = 1),
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com')
    );


    -- Tabela CLIENTI
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.CLIENTI_PK) violated
    INSERT INTO CLIENTI(ID_CLIENT, NUME, DATA_INREGISTRARII, EMAIL)
    VALUES ( 
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com'),
        'Andrei Popescu',
        DEFAULT,
        'andrei_popescu12@gmail.com'
    );


    -- Tabela FEEDBACK
    -- Inserare feedback pentru a verifica corect constrangerea
    INSERT INTO FEEDBACK(ID_FEEDBACK, EVALUARE, ID_CLIENT)
    VALUES (
        999999, 
        10,
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com')
    );
    -- Verificare constrangere:
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.FEEDBACK_PK) violated
    INSERT INTO FEEDBACK(ID_FEEDBACK, EVALUARE, ID_CLIENT)
    VALUES (
        999999, 
        10,
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com')
    );

























-- Verificare constrangeri NN

    -- Tabela FILME
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."FILME"."ID_FILM") to NULL
    UPDATE FILME
    SET ID_FILM = NULL
    WHERE ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar');
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."FILME"."TITLU") to NULL
    UPDATE FILME
    SET TITLU = NULL
    WHERE ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar');


    -- Tabela DETALII_FILME
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."DETALII_FILME"."ID_FILM") to NULL
    UPDATE DETALII_FILME
    SET ID_FILM = NULL
    WHERE ID_FILM = (SELECT DF.ID_FILM FROM DETALII_FILME DF JOIN FILME F ON F.ID_FILM = DF.ID_FILM WHERE TITLU = 'Interstellar');


    -- Tabela filme_genuri_filme_fk
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."FILME_GENURI_FILME_FK"."FILME_ID_FILM") to NULL
    UPDATE filme_genuri_filme_fk
    SET FILME_ID_FILM = NULL
    WHERE FILME_ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar')
    AND GENURI_FILME_ID_GEN = (SELECT ID_GEN FROM GENURI_FILME WHERE NUME_GEN = 'Fictiune');

    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."FILME_GENURI_FILME_FK"."GENURI_FILME_ID_GEN") to NULL
    UPDATE filme_genuri_filme_fk
    SET GENURI_FILME_ID_GEN = NULL
    WHERE FILME_ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar')
    AND GENURI_FILME_ID_GEN = (SELECT ID_GEN FROM GENURI_FILME WHERE NUME_GEN = 'Fictiune');


    -- Tabela filme_regizori_filme_fk
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."FILME_REGIZORI_FILME_FK"."FILME_ID_FILM") to NULL
    UPDATE filme_regizori_filme_fk
    SET FILME_ID_FILM = NULL
    WHERE FILME_ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar')
    AND REGIZORI_FILME_ID_REGIZOR = (SELECT ID_REGIZOR FROM REGIZORI_FILME WHERE NUME_REGIZOR = 'Christopher Nolan');

    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."FILME_REGIZORI_FILME_FK"."REGIZORI_FILME_ID_REGIZOR") to NULL
    UPDATE filme_regizori_filme_fk
    SET REGIZORI_FILME_ID_REGIZOR = NULL
    WHERE FILME_ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar')
    AND REGIZORI_FILME_ID_REGIZOR = (SELECT ID_REGIZOR FROM REGIZORI_FILME WHERE NUME_REGIZOR = 'Christopher Nolan');


    -- Tabela GENURI_FILME
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."GENURI_FILME"."ID_GEN") to NULL
    UPDATE GENURI_FILME
    SET ID_GEN = NULL
    WHERE ID_GEN = (SELECT ID_GEN FROM GENURI_FILME WHERE NUME_GEN = 'Fictiune');

    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."GENURI_FILME"."NUME_GEN") to NULL
    UPDATE GENURI_FILME
    SET NUME_GEN = NULL
    WHERE ID_GEN = (SELECT ID_GEN FROM GENURI_FILME WHERE NUME_GEN = 'Fictiune');



    -- Tabela REGIZORI_FILME
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."REGIZORI_FILME"."ID_REGIZOR") to NULL
    UPDATE REGIZORI_FILME
    SET ID_REGIZOR = NULL
    WHERE ID_REGIZOR = (SELECT ID_REGIZOR FROM REGIZORI_FILME WHERE NUME_REGIZOR = 'Christopher Nolan');

    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."REGIZORI_FILME"."NUME_REGIZOR") to NULL
    UPDATE REGIZORI_FILME
    SET NUME_REGIZOR = NULL
    WHERE ID_REGIZOR = (SELECT ID_REGIZOR FROM REGIZORI_FILME WHERE NUME_REGIZOR = 'Christopher Nolan');



    -- Tabela PROIECTII
    -- Din cauza triggerului care se executa inainte evaluarii constrangerii NN,
    -- acesta va trebui dezactivat si activat inapoi dupa verificarea constrangerii
    -- Dezactivare TRIGGER:
    ALTER TRIGGER trg_proiectii_briu DISABLE;
    -- Verificare constrangeri (se ia in considerare proiectia inserata anterior):
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."PROIECTII"."ID_PROIECTIE") to NULL
    UPDATE PROIECTII
    SET ID_PROIECTIE = NULL
    WHERE ID_PROIECTIE = 999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."PROIECTII"."ORAR_INCEPUT") to NULL
    UPDATE PROIECTII
    SET ORAR_INCEPUT = NULL
    WHERE ID_PROIECTIE = 999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."PROIECTII"."ORAR_SFARSIT") to NULL
    UPDATE PROIECTII
    SET ORAR_SFARSIT = NULL
    WHERE ID_PROIECTIE = 999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."PROIECTII"."PRET_BILET") to NULL
    UPDATE PROIECTII
    SET PRET_BILET = NULL
    WHERE ID_PROIECTIE = 999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."PROIECTII"."ID_FILM") to NULL
    UPDATE PROIECTII
    SET ID_FILM = NULL
    WHERE ID_PROIECTIE = 999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."PROIECTII"."ID_SALA") to NULL
    UPDATE PROIECTII
    SET ID_SALA = NULL
    WHERE ID_PROIECTIE = 999;


    -- Tabela SALI
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."SALI"."ID_SALA") to NULL
    UPDATE SALI
    SET ID_SALA = NULL
    WHERE ID_SALA = 10;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."SALI"."MAX_RAND") to NULL
    UPDATE SALI
    SET MAX_RAND = NULL
    WHERE ID_SALA = 10;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."SALI"."MAX_POZITIE") to NULL
    UPDATE SALI
    SET MAX_POZITIE = NULL
    WHERE ID_SALA = 10;


    -- Tabela SCAUNE
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."SCAUNE"."ID_SCAUN") to NULL
    UPDATE SCAUNE
    SET ID_SCAUN = NULL
    WHERE ID_SCAUN = (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND SC.RAND = 10 AND SC.POZITIE = 10);
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."SCAUNE"."RAND") to NULL
    UPDATE SCAUNE
    SET RAND = NULL
    WHERE ID_SCAUN = (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND SC.RAND = 10 AND SC.POZITIE = 10);
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."SCAUNE"."POZITIE") to NULL
    UPDATE SCAUNE
    SET POZITIE = NULL
    WHERE ID_SCAUN = (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND SC.RAND = 10 AND SC.POZITIE = 10);

    -- Din cauza triggerului care se executa inainte evaluarii constrangerii NN,
    -- acesta va trebui dezactivat si activat inapoi dupa verificarea constrangerii
    -- Dezactivare TRIGGER:
    ALTER TRIGGER trg_scaune_briu DISABLE;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."SCAUNE"."ID_SALA") to NULL
    UPDATE SCAUNE
    SET ID_SALA = NULL
    WHERE ID_SCAUN = (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND SC.RAND = 10 AND SC.POZITIE = 10);
    -- Activare TRIGGER:
    ALTER TRIGGER trg_scaune_briu ENABLE;


    -- Tabela BILETE
    -- Verificare constrangeri (se ia in considerare biletul inserat anterior: ID - 999999):
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."BILETE"."ID_BILET") to NULL
    UPDATE BILETE
    SET ID_BILET = NULL
    WHERE ID_BILET = 999999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."BILETE"."DATA_ACHIZITIONARII") to NULL
    UPDATE BILETE
    SET DATA_ACHIZITIONARII = NULL
    WHERE ID_BILET = 999999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."BILETE"."ID_PROIECTIE") to NULL
    UPDATE BILETE
    SET ID_PROIECTIE = NULL
    WHERE ID_BILET = 999999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."BILETE"."ID_SCAUN") to NULL
    UPDATE BILETE
    SET ID_SCAUN = NULL
    WHERE ID_BILET = 999999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."BILETE"."ID_CLIENT") to NULL
    UPDATE BILETE
    SET ID_CLIENT = NULL
    WHERE ID_BILET = 999999;


    -- Tabela CLIENTI
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."CLIENTI"."ID_CLIENT") to NULL
    UPDATE CLIENTI
    SET ID_CLIENT = NULL
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."CLIENTI"."NUME") to NULL
    UPDATE CLIENTI
    SET NUME = NULL
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."CLIENTI"."DATA_INREGISTRARII") to NULL
    UPDATE CLIENTI
    SET DATA_INREGISTRARII = NULL
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."CLIENTI"."EMAIL") to NULL
    UPDATE CLIENTI
    SET EMAIL = NULL
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');


    -- Tabela FEEDBACK
    -- se verifica feedback-ul introdus anterior (ID - 999999)
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."FEEDBACK"."ID_FEEDBACK") to NULL
    UPDATE FEEDBACK
    SET ID_FEEDBACK = NULL
    WHERE ID_FEEDBACK = 999999;
    -- ORA-01407: cannot update ("RO_A285_SQL_S31"."FEEDBACK"."ID_CLIENT") to NULL
    UPDATE FEEDBACK
    SET ID_CLIENT = NULL
    WHERE ID_FEEDBACK = 999999;


























-- Verificare constrangeri UK


    -- GENURI_FILME
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.GENURI_FILME_NUME_GENURI_UK) violated
    UPDATE GENURI_FILME
    SET NUME_GEN = 'Horror'
    WHERE ID_GEN = (SELECT ID_GEN FROM GENURI_FILME WHERE NUME_GEN = 'Fictiune');

    -- REGIZORI_FILME
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.REGIZORI_FILME_NUME_REGIZOR_UK) violated
    UPDATE REGIZORI_FILME
    SET NUME_REGIZOR = 'Martin Scorsese'
    WHERE ID_REGIZOR = (SELECT ID_REGIZOR FROM REGIZORI_FILME WHERE NUME_REGIZOR = 'Christopher Nolan');

    -- SCAUNE
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.SCAUNE_RAND_POZITIE_SALA_ID_UK) violated
    UPDATE SCAUNE
    SET ID_SALA = 9, RAND = 9, POZITIE = 9
    WHERE ID_SCAUN = (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND SC.RAND = 10 AND SC.POZITIE = 10);

    -- BILETE
    -- Se va introduce inca un rand de test pentru a incerca schimbarea datelor biletului (ID - 999999) la un alt bilet (ID - 999998)
    INSERT INTO BILETE(ID_BILET, DATA_ACHIZITIONARII, ID_PROIECTIE, ID_SCAUN, ID_CLIENT)
    VALUES (
        999998,
        DEFAULT,
        (SELECT P.ID_PROIECTIE FROM PROIECTII P JOIN FILME F ON P.ID_FILM = F.ID_FILM WHERE TITLU = 'Interstellar' AND TO_CHAR(ORAR_INCEPUT, 'HH24:MI DD/MM/YYYY') = '10:20 01/12/2025'),
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND RAND = 11 AND POZITIE = 1),
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'maria.ionescu@yahoo.com')
    );

    -- Se verifica constrangerea prin schimbarea datelor scaunului pentru biletul (ID - 999999)
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.BILETE_PROIECTIE_SCAUN_UK) violated
    UPDATE BILETE
    SET ID_SCAUN = (SELECT ID_SCAUN FROM BILETE WHERE ID_BILET = 999998)
    WHERE ID_BILET = 999999;


    -- CLIENTI
    -- ORA-00001: unique constraint (RO_A285_SQL_S31.CLIENT_EMAIL_UK) violated
    UPDATE CLIENTI
    SET EMAIL = 'maria.ionescu@yahoo.com'
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');


























-- Validare constrangeri CK

    -- CLIENTI -- constrangere pentru validare la introducerea unui email
    -- ORA-02290: check constraint (RO_A285_SQL_S31.CLIENTI_EMAIL_CK) violated
    UPDATE CLIENTI
    SET EMAIL = 'exemplu^@gmail.com'
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');
    UPDATE CLIENTI
    SET EMAIL = 'exemplu.email_gmail.com'
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');
    UPDATE CLIENTI
    SET EMAIL = 'exemplu.email@gma*l.com'
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');
    UPDATE CLIENTI
    SET EMAIL = 'exemplu.email@gmail.123'
    WHERE ID_CLIENT = (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com');


    -- DETALII_FILME -- constrangere pentru validare rating varsta intr-un set definit de valori ('AG', 'AP-12', 'IM-18', 'N-15')
    -- ORA-02290: check constraint (RO_A285_SQL_S31.FILME_RATING_VARSTA_CK) violated
    UPDATE DETALII_FILME
    SET RATING_VARSTA = '18'
    WHERE ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar');

    -- FEEDBACK -- constrangere pentru validarea evaluarii unui feedback intr-o gama fixa de valori de la 1 la 10
    -- Se ia in considerare feedback-ul de test creat anetrior (ID - 999999)
    -- ORA-02290: check constraint (RO_A285_SQL_S31.FEEDBACK_VIZIONARI_EVALUARE_CK) violated
    UPDATE FEEDBACK
    SET EVALUARE = 11
    WHERE ID_FEEDBACK = 999999;
    UPDATE FEEDBACK
    SET EVALUARE = 0
    WHERE ID_FEEDBACK = 999999;

    -- GENURI_FILME -- constrangere pentru validarea genurilor de filme intr-un set definit de genuri de filme
    -- ORA-02290: check constraint (RO_A285_SQL_S31.GENURI_FILME_NUME_GEN_CK) violated
    UPDATE GENURI_FILME
    SET NUME_GEN = 'Gen inexistent'
    WHERE NUME_GEN = 'Horror';





























-- Validare constrangerilor FK

    -- Tabela filme_genuri_filme_fk catre FILME
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.FILME_GENURI_FILME_FK) violated - parent key not found
    UPDATE filme_genuri_filme_fk
    SET FILME_ID_FILM = 999
    WHERE FILME_ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar');
    -- Tabela filme_genuri_filme_fk catre GENURI_FILME
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.FILME_GENURI_FILME_FKV2) violated - parent key not found 
    UPDATE filme_genuri_filme_fk
    SET GENURI_FILME_ID_GEN = 99
    WHERE FILME_ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar');

    -- Tabela filme_regizori_filme_fk catre FILME
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.FILME_REGIZORI_FILME_FK) violated - parent key not found
    UPDATE filme_regizori_filme_fk
    SET FILME_ID_FILM = 999
    WHERE FILME_ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar');
    -- Tabela filme_regizori_filme_fk catre REGIZORI_FILME
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.FILME_REGIZORI_FILME_FKV2) violated - parent key not found
    UPDATE filme_regizori_filme_fk
    SET REGIZORI_FILME_ID_REGIZOR = 99
    WHERE FILME_ID_FILM = (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar');


    -- Tabela DETALII_FILME catre FILME
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.FILME_DETALII_FILME_FK) violated - parent key not found
    UPDATE DETALII_FILME
    SET ID_FILM = 999
    WHERE ID_FILM = (SELECT DF.ID_FILM FROM DETALII_FILME DF JOIN FILME F ON F.ID_FILM = DF.ID_FILM WHERE TITLU = 'Interstellar');


    -- Tabela PROIECTII
    -- Din cauza triggerului care se executa inainte evaluarii constrangerii FK si care apare de fiecare data cand se incearca un UPDATE la valori,
    -- acesta va trebui dezactivat si activat inapoi dupa verificarea constrangerii

    -- Dezactivare TRIGGER:
    ALTER TRIGGER trg_proiectii_briu DISABLE;
    -- Verificare constrangeri (se ia in considerare proiectia inserata anterior)

    -- FK catre FILME
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.FILME_PROIECTII_FK) violated - parent key not found
    UPDATE PROIECTII
    SET ID_FILM = 999
    WHERE ID_PROIECTIE = 999;

    -- FK catre SALI
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.SALI_PROIECTII_FK) violated - parent key not found
    UPDATE PROIECTII
    SET ID_SALA = 99
    WHERE ID_PROIECTIE = 999;

    -- Activare TRIGGER:
    ALTER TRIGGER trg_proiectii_briu ENABLE;


    -- Tabela SCAUNE
    -- Din cauza triggerului care se executa inainte evaluarii constrangerii FK, care apare de fiecare data cand se incearca un UPDATE la valori si are de a face cu ID_SALA,
    -- acesta va trebui dezactivat si activat inapoi dupa verificarea constrangerii

    -- Dezactivare TRIGGER:
    ALTER TRIGGER trg_scaune_briu DISABLE;

    -- FK catre SALI
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.SALI_SCAUNE_FK) violated - parent key not found
    UPDATE SCAUNE
    SET ID_SALA = 99
    WHERE ID_SCAUN = (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND SC.RAND = 10 AND SC.POZITIE = 10);

    -- Activare TRIGGER:
    ALTER TRIGGER trg_scaune_briu ENABLE;


    -- Tabela BILETE
    -- Verificare constrangeri (se ia in considerare biletul inserat anterior: ID - 999999):
    -- FK catre ID_SCAUN
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.SCAUNE_BILETE_FK) violated - parent key not found
    UPDATE BILETE
    SET ID_SCAUN = 9999
    WHERE ID_BILET = 999999;
    -- FK catre ID_PROIECTIE
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.PROECTII_BILETE_FK) violated - parent key not found
    UPDATE BILETE
    SET ID_PROIECTIE = 990
    WHERE ID_BILET = 999999;
    -- FK catre ID_CLIENT
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.CLIENTI_BILETE_FK) violated - parent key not found
    UPDATE BILETE
    SET ID_CLIENT = 999990
    WHERE ID_BILET = 999999;


    -- Tabela FEEDBACK
    -- se verifica feedback-ul introdus anterior (ID - 999999)
    -- ORA-02291: integrity constraint (RO_A285_SQL_S31.CLIENTI_FEEDBACK_FK) violated - parent key not found
    UPDATE FEEDBACK
    SET ID_CLIENT = 999990
    WHERE ID_FEEDBACK = 999999;



































-- Validare constrangeri de tip TRIGGER

    -- PROIECTII - trg_proiectii_BRIU
    -- Acest trigger valideaza inserarea proiectiilor care intra conflict (2 proiectii intra in conflict cand sunt redate in aceeasi sala,
    -- si orarul de proiectare, precum si data, intra in conflict) 
    -- Se va lua ca referinta proiectia inserata anterior (ID - 999) si se va incerca inserarea unei noi proiectii care intra in conflict
    INSERT INTO PROIECTII(ID_PROIECTIE, ORAR_INCEPUT, ORAR_SFARSIT, PRET_BILET, ID_FILM, ID_SALA)
    VALUES (
        998,
        TO_DATE('21:20 19/12/2025', 'HH24:MI DD/MM/YYYY'), -- va incepe fix cand cealalta proiectie este in desfasurare
        TO_DATE('00:45 20/12/2025', 'HH24:MI DD/MM/YYYY'), -- Interval orar ID_PROIECTIE 999: 19:20 - 22:20
        50,
        (SELECT ID_FILM FROM FILME WHERE TITLU = 'Interstellar'),
        10
    );
    -- ORA-20002: Proiectia intra in conflict cu alta proectie din aceasi sala si zi.
    -- ORA-06512: at "RO_A285_SQL_S31.TRG_PROIECTII_BRIU", line 11
    -- ORA-04088: error during execution of trigger 'RO_A285_SQL_S31.TRG_PROIECTII_BRIU'


    -- SCAUNE - trg_scaune_BRIU
    -- Acest trigger valideaza inserarea unui scaun peste limita admisa de sala
    -- Se va incerca inserare unui scaun peste limita salii 10 (MAX_RAND = 12, MAX_POZITIE = 13)
    INSERT INTO SCAUNE(RAND, POZITIE, ID_SALA)
    VALUES (12, 14, 10);
    INSERT INTO SCAUNE(RAND, POZITIE, ID_SALA)
    VALUES (13, 10, 10);
    -- ORA-20010: Scaunul introdus depaseste randul/pozitia maxima a salii.
    -- ORA-06512: at "RO_A285_SQL_S31.TRG_SCAUNE_BRIU", line 12
    -- ORA-04088: error during execution of trigger 'RO_A285_SQL_S31.TRG_SCAUNE_BRIU'



    -- CLIENTI - trg_clienti_BRI
    -- Acest trigger valideaza inserarea corecta pentru data_inregistrarii, 
    -- deoarece inregistrarea se face in aceeasi zi cu crearea unui cont pentru client
    INSERT INTO CLIENTI(NUME, DATA_INREGISTRARII, EMAIL)
    VALUES (
        'Exemplu',
        TO_DATE('13/08/2030', 'DD/MM/YYYY'), 
        'exemplu.email@gmail.com'
    );
    INSERT INTO CLIENTI(NUME, DATA_INREGISTRARII, EMAIL)
    VALUES (
        'Exemplu',
        TO_DATE('13/08/1990', 'DD/MM/YYYY'), 
        'exemplu.email@gmail.com'
    );
    INSERT INTO CLIENTI(NUME, DATA_INREGISTRARII, EMAIL)
    VALUES (
        'Exemplu',
        TO_DATE('01/12/2025', 'DD/MM/YYYY'), 
        'exemplu.email@gmail.com'
    );
    -- ORA-20001: Data invalida: 01.12.2025 trebuie sa fie egala cu data curenta.
    -- ORA-06512: at "RO_A285_SQL_S31.TRG_CLIENTI_BRI", line 4
    -- ORA-04088: error during execution of trigger 'RO_A285_SQL_S31.TRG_CLIENTI_BRI'


    -- BILETE - trg_bilete_BRI
    -- Acesta este un trigger care valideaza mai multe conditii:

    -- 1) Prima data se valideaza daca data_achizitionarii este egala cu SYSDATE (ora + data),
    --    deoarece inregistrarea unui bilet se face in acelasi timp cu achitarea biletului
    -- Se va incerca acum un INSERT similar cu biletul inregistrat anterior (ID - 999999)
    INSERT INTO BILETE(ID_BILET, DATA_ACHIZITIONARII, ID_PROIECTIE, ID_SCAUN, ID_CLIENT)
    VALUES (
        999998,
        SYSDATE - 1,
        (SELECT P.ID_PROIECTIE FROM PROIECTII P JOIN FILME F ON P.ID_FILM = F.ID_FILM WHERE TITLU = 'Interstellar' AND TO_CHAR(ORAR_INCEPUT, 'HH24:MI DD/MM/YYYY') = '10:20 01/12/2025'),
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND RAND = 12 AND POZITIE = 1),
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com')
    );
    INSERT INTO BILETE(ID_BILET, DATA_ACHIZITIONARII, ID_PROIECTIE, ID_SCAUN, ID_CLIENT)
    VALUES (
        999998,
        SYSDATE + 1,
        (SELECT P.ID_PROIECTIE FROM PROIECTII P JOIN FILME F ON P.ID_FILM = F.ID_FILM WHERE TITLU = 'Interstellar' AND TO_CHAR(ORAR_INCEPUT, 'HH24:MI DD/MM/YYYY') = '10:20 01/12/2025'),
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND RAND = 12 AND POZITIE = 1),
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com')
    );
    -- ORA-20001: Data invalida: 06.12.2025 trebuie sa fie egala cu SYSDATE (valoare default).
    -- ORA-06512: at "RO_A285_SQL_S31.TRG_BILETE_BRI", line 9
    -- ORA-04088: error during execution of trigger 'RO_A285_SQL_S31.TRG_BILETE_BRI'

    -- 2) Se valideaza daca client-ul are varsta minima pentru vizionarea filmului achitat
    INSERT INTO BILETE(ID_BILET, DATA_ACHIZITIONARII, ID_PROIECTIE, ID_SCAUN, ID_CLIENT)
    VALUES (
        999998,
        DEFAULT,
        (SELECT P.ID_PROIECTIE FROM PROIECTII P JOIN FILME F ON P.ID_FILM = F.ID_FILM WHERE TITLU = 'Goodfellas' AND TO_CHAR(ORAR_INCEPUT, 'HH24:MI DD/MM/YYYY') = '10:20 01/12/2025'),
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND RAND = 12 AND POZITIE = 1),
        (SELECT ID_CLIENT FROM CLIENTI WHERE TRUNC(MONTHS_BETWEEN(SYSDATE, NVL(DATA_NASTERII, SYSDATE)) / 12) < 18 AND ROWNUM = 1) -- Se alege primul client minor gasit in tabela
    );
    INSERT INTO BILETE(ID_BILET, DATA_ACHIZITIONARII, ID_PROIECTIE, ID_SCAUN, ID_CLIENT)
    VALUES (
        999998,
        DEFAULT,
        (SELECT P.ID_PROIECTIE FROM PROIECTII P JOIN FILME F ON P.ID_FILM = F.ID_FILM WHERE TITLU = 'Goodfellas' AND TO_CHAR(ORAR_INCEPUT, 'HH24:MI DD/MM/YYYY') = '10:20 01/12/2025'),
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 10 AND RAND = 12 AND POZITIE = 1),
        (SELECT ID_CLIENT FROM CLIENTI WHERE DATA_NASTERII IS NULL AND ROWNUM = 1) -- Se alege primul client cu DATA_NASTERII = NULL
    );
    -- ORA-20002: Client-ul nu este valabil pentru vizionarea filmului selectat!
    -- ORA-06512: at "RO_A285_SQL_S31.TRG_BILETE_BRI", line 32
    -- ORA-04088: error during execution of trigger 'RO_A285_SQL_S31.TRG_BILETE_BRI'

    -- 3) Se valideaza selectarea corecta a scaunului din sala in care se va proiecta filmul
    INSERT INTO BILETE(ID_BILET, DATA_ACHIZITIONARII, ID_PROIECTIE, ID_SCAUN, ID_CLIENT)
    VALUES (
        999998,
        DEFAULT,
        (SELECT P.ID_PROIECTIE FROM PROIECTII P JOIN FILME F ON P.ID_FILM = F.ID_FILM WHERE TITLU = 'Interstellar' AND TO_CHAR(ORAR_INCEPUT, 'HH24:MI DD/MM/YYYY') = '10:20 01/12/2025'),
        (SELECT SC.ID_SCAUN FROM SCAUNE SC JOIN SALI S ON S.ID_SALA = SC.ID_SALA WHERE S.ID_SALA = 11 AND RAND = 12 AND POZITIE = 1), -- Sala 11 este incorecta, filmul desfasurandu-se in sala 10
        (SELECT ID_CLIENT FROM CLIENTI WHERE EMAIL = 'andrei.popescu11@yahoo.com' )
    );
    -- ORA-20003: Scaunul apartine unei alte sali!
    -- ORA-06512: at "RO_A285_SQL_S31.TRG_BILETE_BRI", line 46
    -- ORA-04088: error during execution of trigger 'RO_A285_SQL_S31.TRG_BILETE_BRI'
