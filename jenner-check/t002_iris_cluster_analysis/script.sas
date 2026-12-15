/* Sample of Iris.csv rows (substituted for the FILENAME + PROC IMPORT of the local CSV) */
data work.IRIS;
	input Id SepalLengthCm SepalWidthCm PetalLengthCm PetalWidthCm Species :$20.;
	datalines;
1 5.1 3.5 1.4 0.2 Iris-setosa
2 4.9 3.0 1.4 0.2 Iris-setosa
3 4.7 3.2 1.3 0.2 Iris-setosa
4 4.6 3.1 1.5 0.2 Iris-setosa
5 5.0 3.6 1.4 0.2 Iris-setosa
6 5.4 3.9 1.7 0.4 Iris-setosa
7 4.6 3.4 1.4 0.3 Iris-setosa
8 5.0 3.4 1.5 0.2 Iris-setosa
9 4.4 2.9 1.4 0.2 Iris-setosa
10 4.9 3.1 1.5 0.1 Iris-setosa
11 7.0 3.2 4.7 1.4 Iris-versicolor
12 6.4 3.2 4.5 1.5 Iris-versicolor
13 6.9 3.1 4.9 1.5 Iris-versicolor
14 5.5 2.3 4.0 1.3 Iris-versicolor
15 6.5 2.8 4.6 1.5 Iris-versicolor
16 5.7 2.8 4.5 1.3 Iris-versicolor
17 6.3 3.3 4.7 1.6 Iris-versicolor
18 4.9 2.4 3.3 1.0 Iris-versicolor
19 6.6 2.9 4.6 1.3 Iris-versicolor
20 5.2 2.7 3.9 1.4 Iris-versicolor
21 6.3 3.3 6.0 2.5 Iris-virginica
22 5.8 2.7 5.1 1.9 Iris-virginica
23 7.1 3.0 5.9 2.1 Iris-virginica
24 6.3 2.9 5.6 1.8 Iris-virginica
25 6.5 3.0 5.8 2.2 Iris-virginica
26 7.6 3.0 6.6 2.1 Iris-virginica
27 4.9 2.5 4.5 1.7 Iris-virginica
28 7.3 2.9 6.3 1.8 Iris-virginica
29 6.7 2.5 5.8 1.8 Iris-virginica
30 7.2 3.6 6.1 2.5 Iris-virginica
;
run;

/* Checking the contents of the datasets */
proc means 
	data=work.iris N Nmiss mean median max min;
	var sepallengthcm--petalwidthcm;
run;

/* Perfoming Cluster Analysis */
ods graphics on;
proc cluster 
	data = work.iris 
	method = centroid ccc 
	print=15 
	outtree=Work.IRIS;
	var sepallengthcm--petalwidthcm;
run;
ods graphics off;

/* Retaining 3 clusters */
proc tree noprint ncl=3 
	out=Work.IRIS;
	copy sepallengthcm--petalwidthcm;
run;

/* To create a Scatterplot */
proc candisc 
	out = work.IRIS;
	class cluster;
	var petalwidthcm: sepallengthcm:;
run;

proc sgplot 
	data = Work.IRIS;
	title "Cluster Analysis for IRIS datasets";
	scatter y = can2 x = can1 / group = cluster 
	transparency=0.1;
run;


