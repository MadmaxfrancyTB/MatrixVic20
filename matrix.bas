10 poke36879,0:poke646,5:print chr$(147)
20 r=23:c=22
30 car=7680
40 col=38400
50 del=col-car
60 wid=511:f0=255:df=5
70 for i=col to col+wid:pokei,0:next i
70 gosub 400
80 old=-1:last=-1
90 y=int(rnd(1)*r)
100 for x=0 to c
110 ch=33+int(rnd(1)*94)
115 rem y=20
120 off=y+22*x
125 rem print"s"last"sq"old"sqq"off
140 if old=-1 and last=-1 then goto 147
142 if old<>-1 then poke car+old,32:poke col+old,0
144 old=last
147 if last<>-1 then poke col+last,13
148 last=off
150 poke car+off,ch
160 poke col+off,5
170 gosub 300
175 get a$:if a$<>"" then goto 210
177 next
180 get a$:if a$<>"" then goto 210
190 goto 90
200 end
210 poke 36879,27
220 poke 646,6
230 print chr$(147)
290 end

300 f=f0-x*df
310 if f<128 then f=128
320 poke 36878,15
350 poke 36874,f
360 poke 36875,f
370 for gg=1to10:next
380 poke 36878,0
390 return

400 map=828
410 for i=0 to34
420 read h$
430 gosub 1000
440 poke map+i,rd
450 next i
460 sys map
470 return

500 data a2,00,a9,a0,9d
510 data 00,1e,9d,00,1f
520 data a9,00,9d,00,96
530 data 9d,00,97,e8,e0
540 data 00,d0,eb,a9,00
550 data 8d,0f,90,a9,05
560 data 8d,86,02,60,00

1000 hi$=left$(h$,1)
1010 hi=asc(hi$)-48
1020 if hi>9 then hi=hi-7
1030 lo$=right$(h$,1)
1040 lo=asc(lo$)-48
1050 if lo>9 then lo=lo-7
1060 rd=16*hi+lo
1070 return