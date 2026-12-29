1 CLEAR 49999 : GO TO 48 : REM Comments at EOF

2 REM *** Blanquear los cuadros de alrededor de uno dado ***
3 LET X=CX : LET Y=CY : IF X<1 OR Y<1 OR X>ANCHO OR Y>ALTO THEN RETURN
4 IF X=1 THEN GO TO 8
5   IF V(X-1,Y)=0 THEN LET V(X-1,Y)=1 : POKE (59000+PD), X-1 : POKE (59300+PD), Y : LET PD=PD+1 : IF T(X-1,Y)=0 THEN LET CX=X-1 : LET CY=Y : POKE (59500+PP),X : POKE (59700+PP),Y : LET PP=PP+1 : GO SUB 3 : LET PP=PP-1 : LET X=PEEK (59500+PP) : LET Y=PEEK (59700+PP)
6   IF Y>1 THEN IF V(X-1,Y-1)=0 THEN LET V(X-1,Y-1)=1 : POKE (59000+PD), X-1 : POKE (59300+PD), Y-1 : LET PD=PD+1 : IF T(X-1,Y-1)=0 THEN LET CX=X-1 : LET CY=Y-1  : POKE (59500+PP),X : POKE (59700+PP),Y : LET PP=PP+1 : GO SUB 3 : LET PP=PP-1 : LET X=PEEK (59500+PP) : LET Y=PEEK (59700+PP)
7   IF Y<ALTO THEN IF V(X-1,Y+1)=0 THEN LET V(X-1,Y+1)=1 : POKE (59000+PD), X-1 : POKE (59300+PD), Y+1 : LET PD=PD+1 : IF T(X-1,Y+1)=0 THEN LET CX=X-1 : LET CY=Y+1  : POKE (59500+PP),X : POKE (59700+PP),Y : LET PP=PP+1 : GO SUB 3 : LET PP=PP-1 : LET X=PEEK (59500+PP) : LET Y=PEEK (59700+PP)
8 IF X=ANCHO THEN GO TO 12
9 IF V(X+1,Y)=0 THEN LET V(X+1,Y)=1 : POKE (59000+PD), X+1 : POKE (59300+PD), Y : LET PD=PD+1 : IF T(X+1,Y)=0 THEN LET CX=X+1 : LET CY=Y : POKE (59500+PP),X : POKE (59700+PP),Y : LET PP=PP+1 : GO SUB 3 : LET PP=PP-1 : LET X=PEEK (59500+PP) : LET Y=PEEK (59700+PP) 
10   IF Y<ALTO     THEN IF V(X+1,Y+1)=0 THEN LET V(X+1,Y+1)=1 : POKE (59000+PD), X+1 : POKE (59300+PD), Y+1 : LET PD=PD+1 : IF T(X+1,Y+1)=0 THEN LET CX=X+1 : LET CY=Y+1 : POKE (59500+PP),X : POKE (59700+PP),Y : LET PP=PP+1 : GO SUB 3 : LET PP=PP-1 : LET X=PEEK (59500+PP) : LET Y=PEEK (59700+PP)
11   IF Y>1        THEN IF V(X+1,Y-1)=0 THEN LET V(X+1,Y-1)=1 : POKE (59000+PD), X+1 : POKE (59300+PD), Y-1 : LET PD=PD+1 : IF T(X+1,Y-1)=0 THEN LET CX=X+1 : LET CY=Y-1 : POKE (59500+PP),X : POKE (59700+PP),Y : LET PP=PP+1 : GO SUB 3 : LET PP=PP-1 : LET X=PEEK (59500+PP) : LET Y=PEEK (59700+PP)
12 IF Y<ALTO THEN IF V(X,Y+1)=0 THEN LET V(X,Y+1)=1 : POKE (59000+PD), X : POKE (59300+PD), Y+1 : LET PD=PD+1 : IF T(X,Y+1)=0 THEN LET CX=X : LET CY=Y+1 : POKE (59500+PP),X : POKE (59700+PP),Y : LET PP=PP+1 : GO SUB 3 : LET PP=PP-1 : LET X=PEEK (59500+PP) : LET Y=PEEK (59700+PP)
13 IF Y>1    THEN IF V(X,Y-1)=0 THEN LET V(X,Y-1)=1 : POKE (59000+PD), X : POKE (59300+PD), Y-1 : LET PD=PD+1 : IF T(X,Y-1)=0 THEN LET CX=X : LET CY=Y-1 : POKE (59500+PP),X : POKE (59700+PP),Y : LET PP=PP+1 : GO SUB 3 : LET PP=PP-1 : LET X=PEEK (59500+PP) : LET Y=PEEK (59700+PP)
14 RETURN

48 INPUT "Spanish/English? (s/e)", L$ ;
49 IF L$<>"s" AND L$<>"S" AND L$<>"e" AND L$<>"E" THEN GO TO 48

50 REM *** Declaracion de las variables del programa ***
51 LET COL=6 : LET PAP=1
53 INK COL: PAPER PAP
54 IF L$="E" THEN LET L$="e"
55 IF L$="S" THEN LET L$="s"
60 DIM T(12,12)           : REM Campo de minas
65 DIM V(12,12)           : REM Visto o no visto (0/1)
70 LET BUCLE=1 
80 LET IX=1 : LET IY=1    : REM IX, IY del tablero
85 LET DIFICULTAD=0
90 GO SUB 8000            : REM DEFINIMOS LOS GRAFICOS

100 BORDER 0 : CLS : RESTORE 103 : RANDOMIZE
101 DIM C$(10) : FOR N=1 TO 10: READ C$(N) : NEXT N
102 DIM H(10) : FOR N=1 TO 10: READ H(N) : NEXT N
103 DATA "{I}","1","2","3","4","5","6","7","8","{M}"
104 DATA 0, 1, 3, 2, 2, 2, 2, 2, 2, 0

105 GO SUB 2300         : REM Dibujar pantalla
110 GO SUB 2400         : REM Dibujar tablero
111 IF DIFICULTAD<>0 THEN GO TO 116
112 IF L$="e" THEN PRINT AT 4, 18 ; "1. New Easy"; : PRINT AT 5, 18 ; "2. New Normal"; : PRINT AT 6, 18 ; "3. New Hard" 
113 IF L$="s" THEN PRINT AT 4, 18 ; "1. Facil   "; : PRINT AT 5, 18 ; "2. Medio     "; : PRINT AT 6, 18 ; "3. Dificil " 
116 IF DIFICULTAD=0 THEN GO TO 119
117 IF L$="e" THEN PRINT AT 7, 18 ; "4. End game";  
118 IF L$="s" THEN PRINT AT 7, 18 ; "4. Fin juego";  
120 GO SUB 2000         : REM Generar tablero
130 IF DIFICULTAD=0 THEN GO TO 400
140 LET CX=ANCHO/2 : LET CY=ALTO/2 : LET PUNTOS = 0

200 REM *** BUCLE PRINCIPAL ***
300 LET P$= CHR$(16) + CHR$(0) + CHR$(17) + CHR$(7) :  FOR X=1 TO ANCHO : LET P$=P$+"{E}" : NEXT X
310 FOR Y=1 TO ALTO
315   PRINT AT IY+Y,IX+1 ; P$;
370 NEXT Y

400 REM Bucle principal de partida
405 IF DIFICULTAD=0 THEN GO TO 415
407 IF MINAS=QUEDAN THEN GO TO 1600
410 OVER 1: PRINT AT IY+CY, IX+CX ; FLASH 1; INK 0 ; PAPER 7;" "; : OVER 0 : GO SUB 991
415 LET K$=INKEY$ : IF K$="" THEN GO TO 415
421 IF K$="1" THEN LET DIFICULTAD=1 : BEEP .0015,35 : GO SUB 2400 : GO SUB 1460 : GO SUB 996 : GO TO 111
422 IF K$="2" THEN LET DIFICULTAD=2 : BEEP .0015,35 : GO SUB 2400 : GO SUB 1460 : GO SUB 996 : GO TO 111
423 IF K$="3" THEN LET DIFICULTAD=3 : BEEP .0015,35 : GO SUB 2400 : GO SUB 1460 : GO SUB 996 : GO TO 111
424 IF DIFICULTAD=0 THEN GO TO 990
425 IF K$="4" AND DIFICULTAD<>0 THEN LET DIFICULTAD=0 : BEEP .0015,35 : GO TO 1300
430 IF K$="o" OR K$="O" OR K$="6" THEN IF DIFICULTAD<>0 THEN IF CX>1 THEN GO SUB 1500 : LET CX=CX-1 : GO TO 500
440 IF K$="p" OR K$="P" OR K$="7" THEN IF DIFICULTAD<>0 THEN IF CX<ANCHO THEN GO SUB 1500 : LET CX=CX+1 : GO TO 500
450 IF K$="q" OR K$="Q" OR K$="9" THEN IF DIFICULTAD<>0 THEN IF CY>1 THEN GO SUB 1500 : LET CY=CY-1 : GO TO 500
460 IF K$="a" OR K$="A" OR K$="8" THEN IF DIFICULTAD<>0 THEN IF CY<ALTO THEN GO SUB 1500 : LET CY=CY+1 : GO TO 500
470 IF K$=" " OR K$="0" THEN IF DIFICULTAD<>0 THEN GO SUB 1000
990 GO TO 400

991 REM *** Actualizar contadores minas ***
992 IF L$="e" THEN PRINT AT 14, 18; "Mines: "; INK 7 ; MINAS ;  " "
993 IF L$="s" THEN PRINT AT 14, 18; "Minas: "; INK 7 ; MINAS ;  " "
994 IF L$="e" THEN PRINT AT 15, 18; "Cells: "; INK 7 ; QUEDAN ; " " : RETURN
995 PRINT AT 15, 18; "Total: "; INK 7 ; QUEDAN ; " " : RETURN

996 PRINT AT 14, 18; "           "
997 PRINT AT 15, 18; "            "
998 RETURN

1000 REM *** Destapar mina ***
1010 IF V(CX,CY)=1 THEN RETURN
1020 LET V(CX,CY)=1 : LET QUEDAN=QUEDAN-1 : BEEP .0005,35 :
1030 PRINT AT CY+IY,CX+IX ; PAPER 7; INK H(T(CX,CY)+1) ; C$(T(CX,CY)+1) ;
1040 IF T(CX,CY)=9 THEN GO TO 1300
1050 IF T(CX,CY)=0 THEN GO TO 1060
1055 GO TO 1098
1060 REM Destapar todos los cuadros de alrededor que sean blancos
1066 LET PP=1                    : REM Puntero a la pila
1069 LET PD=1                    : REM Puntero a casillas destapadas
1070 IF L$="e" THEN PRINT AT 19,9 ; "...Working...";
1071 IF L$="s" THEN PRINT AT 19,9 ; "Calculando...";
1075 LET OX=CX: LET OY=CY : GO SUB 3 : LET CX=OX : LET CY=OY
1080 FOR N=1 TO PD-1
1090 LET X=PEEK (59000+N) : LET Y=PEEK (59300+N) : PRINT AT Y+IY,X+IX ; PAPER 7; INK H(T(X,Y)+1) ; C$(T(X,Y)+1) ;
1095 NEXT N
1096 LET QUEDAN=QUEDAN-PD+1 : LET PUNTOS=PUNTOS+PD-2
1097 PRINT AT 19,9 ; "             ";
1098 LET PUNTOS=PUNTOS+1
1099 RETURN


1300 REM *** Muerte: mina seleccionada ***
1305 BEEP .0975,10 : PAUSE 15
1310 PRINT AT 19,7 ; INK 7; "--> GAME OVER <--";
1314 IF L$="e" THEN PRINT AT 20,11 ; INK 7; "Score: "; PUNTOS ;
1315 IF L$="s" THEN PRINT AT 20,11 ; INK 7; "Puntos: "; PUNTOS ;
1316 LET DIFICULTAD=0
1317 GO SUB 1400
1318 IF L$="e" THEN INK 7: PRINT AT 4, 18 ; "  PRESS    "; : PRINT AT 5, 18 ; "  ANY        "; : PRINT AT 6, 18 ; "  KEY      "; : PRINT AT 7, 18 ; "             ";  : INK COL
1319 IF L$="s" THEN INK 7: PRINT AT 4, 18 ; "  PULSA    "; : PRINT AT 5, 18 ; "  UNA        "; : PRINT AT 6, 18 ; "  TECLA    "; : PRINT AT 7, 18 ; "             ";  : INK COL
1325 IF INKEY$="" THEN GO TO 1325
1326 PRINT AT 19,7 ; "                 "; : PRINT AT 20,11 ; "                  ";
1327 IF L$="e" THEN PRINT AT 4, 18 ; "1. New Easy"; : PRINT AT 5, 18 ; "2. New Normal"; : PRINT AT 6, 18 ; "3. New Hard" 
1328 IF L$="s" THEN PRINT AT 4, 18 ; "1. Facil   "; : PRINT AT 5, 18 ; "2. Medio     "; : PRINT AT 6, 18 ; "3. Dificil " 
1329 GO SUB 1460 : GO SUB 996
1330 GO TO 400

1400 REM *** Mostrar tablero ***
1420 FOR Y=1 TO ALTO
1425   LET P$= CHR$(16) + CHR$(0) + CHR$(17) + CHR$(7) :  FOR X=1 TO ANCHO : LET P$=P$+C$(T(X,Y)+1) : NEXT X  : PRINT AT IY+Y,IX+1 ; P$;
1450 NEXT Y
1451 RETURN

1460 REM *** Borrar tablero ***
1461 FOR N=1 TO 12
1462 PRINT AT IY+N,IX ; INK COL; PAPER PAP ; "                ";
1463 NEXT N
1470 RETURN

1500 REM *** Restaurar grafico bajo el cursor ***
1510 IF V(CX,CY)=1 THEN PRINT AT CY+IY,CX+IX ; FLASH 0; PAPER 7; INK H(T(CX,CY)+1) ;C$(T(CX,CY)+1); : RETURN
1520 PRINT AT CY+IY,CX+IX; FLASH 0; INK 0 ; PAPER 7; "{E}";
1530 RETURN

1600 REM *** Victoria ***
1610 IF L$="e" THEN PRINT AT 19,7 ; INK 7; "--> YOU WIN! <--";
1611 IF L$="s" THEN PRINT AT 19,7 ; INK 7; "--> GANASTE! <--";
1614 IF L$="e" THEN PRINT AT 20,11 ; INK 7; "Score: "; PUNTOS ;
1615 IF L$="s" THEN PRINT AT 20,11 ; INK 7; "Puntos: "; PUNTOS ;
1616 LET DIFICULTAD=0
1617 FOR N=1 TO 50: BORDER 6: BORDER 2: BEEP .002,40+(N/10): BORDER 6 : NEXT N : BORDER 0
1618 GO SUB 1400
1619 IF L$="e" THEN INK 7: PRINT AT 4, 18 ; "  PRESS    "; : PRINT AT 5, 18 ; "  ANY        "; : PRINT AT 6, 18 ; "  KEY      "; : PRINT AT 7, 18 ; "             ";  : INK COL
1620 IF L$="s" THEN INK 7: PRINT AT 4, 18 ; "  PULSA    "; : PRINT AT 5, 18 ; "  UNA        "; : PRINT AT 6, 18 ; "  TECLA    "; : PRINT AT 7, 18 ; "             ";  : INK COL
1625 IF INKEY$="" THEN GO TO 1625
1626 PRINT AT 19,7 ; "                 "; : PRINT AT 20,11 ; "                 ";
1627 IF L$="e" THEN PRINT AT 4, 18 ; "1. New Easy"; : PRINT AT 5, 18 ; "2. New Normal"; : PRINT AT 6, 18 ; "3. New Hard" 
1628 IF L$="s" THEN PRINT AT 4, 18 ; "1. Facil   "; : PRINT AT 5, 18 ; "2. Medio     "; : PRINT AT 6, 18 ; "3. Dificil " 
1629 GO SUB 1460 : GO SUB 996
1630 GO TO 400

2000 REM *** GENERACION DE TABLERO ***
2001 IF DIFICULTAD=0 THEN RETURN
2002 IF L$="e" THEN PRINT AT 19,1 ; "Generating board..."; AT 20,1 ; "> Placing mines: 0%";
2003 IF L$="s" THEN PRINT AT 19,1 ; "Generando tablero.."; AT 20,1 ; "> Insert. minas: 0%";
2030 LET INCR=100/MINAS : LET PORCEN=0 : LET CON=1
2040 REM Primero ponemos a cero todo el tablero
2042 DIM T(12,12) : DIM V(12,12)
2045 LET RX = INT (RND*(ANCHO))+1
2046 LET RY = INT (RND*(ALTO))+1
2047 REM Ahora instalamos las minas. Si encontramos un hueco, pasamos a por otra mina
2050 FOR N=1 TO MINAS
2060   IF V(RX,RY)=1 THEN GO TO 2070
2065     LET V(RX,RY)=1 : POKE (59000+N),RX : POKE (59300+N),RY
2067     LET CON=CON+1 : IF CON=5+DIFICULTAD THEN PRINT AT 20,18 ; INT PORCEN ; "%"; : LET CON=1
2068     LET PORCEN=PORCEN+INCR : NEXT N
2069   REM Si no, generamos otro numeros y dec el indice
2070   LET RX = INT (RND*(ANCHO))+1
2080   LET RY = INT (RND*(ALTO))+1
2090   LET N = N-1
2100 NEXT N
2101 IF L$="e" THEN PRINT AT 20,1 ; "> Preparing board: 0%";
2102 IF L$="s" THEN PRINT AT 20,1 ; "> Gener.  tablero: 0%";
2109 LET PORCEN=0 : LET CON=0
2110 FOR N=1 TO MINAS
2111   LET CON=CON+1 : IF CON=5+DIFICULTAD THEN PRINT AT 20,20 ; INT PORCEN ; "%"; : LET CON=1
2112   LET PORCEN=PORCEN+INCR
2120   LET X=PEEK (59000+N) : LET Y=PEEK (59300+N)
2131   IF X=1 THEN GO TO 2138
2132     LET T(X-1,Y) = T(X-1,Y) + 1
2133     IF Y>1          THEN LET T(X-1,Y-1)=T(X-1,Y-1)+1
2134     IF Y<ALTO       THEN LET T(X-1,Y+1)=T(X-1,Y+1)+1
2138   IF X=ANCHO THEN GO TO 2145
2141     LET T(X+1,Y)=T(X+1,Y) + 1
2142     IF Y<ALTO      THEN LET T(X+1,Y+1)=T(X+1,Y+1)+1
2143     IF Y>1         THEN LET T(X+1,Y-1)=T(X+1,Y-1)+1
2145   IF Y<ALTO THEN LET T(X,Y+1)=T(X,Y+1)+1
2146   IF Y>1    THEN LET T(X,Y-1)=T(X,Y-1)+1
2160 NEXT N
2161 PRINT AT 20,20 ; "100%";
2165 REM Ahora plantamos las minas
2170 FOR N=1 TO MINAS : LET T( PEEK (59000+N), PEEK (59300+N)) = 9 : NEXT N
2175 DIM V(12,12)
2180 PRINT AT 19,1 ; INK COL; PAPER PAP; "                    ";
2181 PRINT AT 20,1 ; INK COL; PAPER PAP; "                        ";
2200 RETURN

2300 REM *** Preparar pantalla ***
2305 CLS 
2306 PLOT 0,0 : DRAW 255, 0 : DRAW 0, 174 : DRAW -255, 0 : DRAW 0, -174
2307 PLOT 0, 30 : DRAW 255, 0
2310 IF L$="e" THEN PRINT AT 2,18  ; INK PAP; PAPER COL; "Minesweeper" ;
2311 IF L$="s" THEN PRINT AT 2,18  ; INK PAP; PAPER COL; "Buscaminas" ;
2369 PRINT AT 9, 18 ; "KEYS/Joy:";
2373 PRINT AT 10, 18; "O,P=<,>";
2374 PRINT AT 11, 18; "Q,A=^,v";
2375 PRINT AT 12, 18; "SPACE";
2380 PRINT AT 4,3 ; "(c) 2003";
2382 PRINT AT 5,2 ; "NoP/Compiler";
2384 PRINT AT 6,3 ; "speccy.org";
2390 RETURN

2400 REM *** Preparar tablero ***
2402 IF DIFICULTAD=0 THEN RETURN
2403 IF DIFICULTAD=1 THEN LET ANCHO=8  : LET ALTO=8  : LET MINAS=8
2404 IF DIFICULTAD=2 THEN LET ANCHO=10 : LET ALTO=10 : LET MINAS=12
2405 IF DIFICULTAD=3 THEN LET ANCHO=12 : LET ALTO=12 : LET MINAS=25
2410 LET QUEDAN=ANCHO*ALTO
2450 RETURN

8000 REM *** Preparacion de GDUs ***
8005 RESTORE 9012
8010 FOR I=0 TO 7: READ FILA : POKE USR "I"+I, FILA : NEXT I
8015 FOR I=0 TO 7: READ FILA : POKE USR "M"+I, FILA : NEXT I
8020 FOR I=0 TO 7: READ FILA : POKE USR "E"+I, FILA : NEXT I

8999 RETURN

9000 REM *** Definicion de GDUs ***
9010 REM Grafico 0 (tablero) (I)
9012 DATA 0, 1, 0, 17, 16, 1, 0, 170 

9015 REM Grafico 1 (mina) (M)
9017 DATA 16, 186, 116, 254, 124, 186, 16, 0

9020 REM Grafico 2 (esquina) (E)
9022 DATA 1, 1, 1, 1, 1, 1, 1, 255

9100 REM ********************************************************************
9102 REM ZXMines by Santiago Romero (c) 2003
9110 REM This program is free software; you can redistribute it and/or modify
9111 REM it under the terms of the GNU General Public License as published by
9112 REM the Free Software Foundation; either version 2 of the License, or
9113 REM (at your option) any later version.
9114 REM This program is distributed in the hope that it will be useful,
9115 REM but WITHOUT ANY WARRANTY; without even the implied warranty of
9116 REM MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
9117 REM GNU General Public License for more details.
9118 REM You should have received a copy of the GNU General Public License
9119 REM along with this program; if not, write to the Free Software
9120 REM Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
9121 REM ********************************************************************
9130 REM
9141 REM - Feel free to improve the mine placing algorithm 
9142 REM and my recursive version of the "open empty cells" function.
9143 REM They could be rewritten much times faster using ASM, but I
9144 REM must stick to the competition rules (only BASIC).
9145 REM - I also avoided the FLAG stuff... I hate flags in minesweepers... :P
9146 REM
9147 REM Version 1.03

