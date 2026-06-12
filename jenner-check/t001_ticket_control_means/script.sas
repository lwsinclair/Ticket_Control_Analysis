/* 30 rows sampled from kontrola_biletow.csv (415k-row public transit ticket inspection dataset) */
data input_data;
  infile datalines delimiter=",";
  input doba_komunikacyjna_id $ linia_id $ kurs_id $ przystanek_id $ poprzedni_przystanek_id $ ilosc_kontrolowanych $ ilosc_przewozonych $;
datalines;
201509095,75,49039,2448,2018,3,0
201509095,157,25887,1934,1918,5,1
201509095,157,25887,2075,4891,1,0
201509095,157,25887,2087,2137,7,2
201509095,157,25887,2137,2084,7,1
201509095,157,25887,2218,2204,5,4
201509095,157,25887,4891,2093,1,0
201509095,157,34812,2195,-1,1,0
201509095,157,34812,2210,2222,1,0
201509095,157,48290,2195,2196,1,0
201509105,20,48770,2019,2447,4,1
201509105,160,26981,2509,2496,2,1
201509105,160,26981,2721,2730,1,0
201509105,160,26981,2723,2732,2,0
201509105,160,32007,2353,2164,2,1
201509105,160,32007,2358,2368,2,1
201509105,160,32007,2717,-1,1,0
201509105,160,40036,2734,2729,3,0
201509105,160,49425,2394,2391,1,0
201509105,160,49425,2493,2378,1,0
201509115,158,34057,2389,2393,2,1
201509115,158,38777,2390,1919,6,0
201509115,158,38777,3429,3411,2,1
201509115,158,38781,1919,1933,3,0
201509115,158,38781,2052,2091,3,0
201509115,158,38781,2209,2394,3,0
201509145,25,1833,2148,2144,8,3
201509145,25,1833,2205,2146,49,3
201509145,25,1833,2210,2222,8,3
201509145,25,1833,2335,2347,26,2
;
run;

data data;
	set input_data;
	day_id = input(doba_komunikacyjna_id, best8.);
	line_id = input(linia_id, best8.);
	course_id = input(kurs_id, best8.);
	stop_id = input(przystanek_id, best8.);
	previous_stop_id = input(poprzedni_przystanek_id, best8.);
	controlled_count = input(ilosc_kontrolowanych, best8.);
	passangers_count = input(ilosc_przewozonych, best8.);
	drop doba_komunikacyjna_id linia_id kurs_id przystanek_id poprzedni_przystanek_id ilosc_kontrolowanych ilosc_przewozonych;
run;

proc means data=data n NMISS median MEAN max min std;
run;
