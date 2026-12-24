/* Retail Analysis */

/* Step 1: Import the data */
/* The original reads Project 04_Retail Analysis_Dataset.xlsx with PROC IMPORT from a SAS Studio path.
   Here the same columns are read from inline rows so the script is self-contained. */
libname Training '.';

data TRAINING.RetailAnalysis;
infile datalines;
input Order_ID Products :$8. Sales Quantity Discount Profit Shipping_Cost;
datalines;
1 Product1 143.89 8 0.15 191.7 19.17
2 Product1 62.16 4 0.2 200.8 20.08
3 Product1 51.29 3 0.1 73.9 7.39
4 Product1 137.16 9 0 246.3 24.63
5 Product1 155.77 7 0.2 267.0 26.7
6 Product1 139.8 1 0 42.6 4.26
7 Product1 145.55 4 0.2 31.4 3.14
8 Product1 79.16 8 0.2 340.1 34.01
9 Product2 68.04 9 0.1 209.9 20.99
10 Product2 94.88 2 0.1 174.6 17.46
11 Product2 159.48 9 0 289.0 28.9
12 Product2 130.96 6 0.2 129.8 12.98
13 Product2 107.58 2 0 172.2 17.22
14 Product2 86.38 5 0 342.0 34.2
15 Product2 65.62 1 0 198.6 19.86
16 Product2 90.37 7 0.2 259.2 25.92
17 Product3 80.43 5 0.1 146.4 14.64
18 Product3 130.96 7 0 71.1 7.11
19 Product3 41.31 2 0.15 322.9 32.29
20 Product3 121.85 3 0.05 190.0 19.0
21 Product3 158.23 4 0.05 179.3 17.93
22 Product3 53.98 7 0.15 396.2 39.62
23 Product3 72.38 1 0.2 135.6 13.56
24 Product3 65.29 1 0.15 398.4 39.84
25 Product4 45.05 2 0.05 101.0 10.1
26 Product4 41.15 5 0.2 145.0 14.5
27 Product4 86.34 5 0 54.2 5.42
28 Product4 41.86 4 0.1 161.2 16.12
29 Product4 55.27 8 0.2 203.8 20.38
30 Product4 143.98 3 0.05 258.4 25.84
31 Product4 149.01 5 0.2 114.8 11.48
32 Product4 59.02 4 0.2 94.7 9.47
33 Product5 145.86 7 0.2 49.8 4.98
34 Product5 52.46 1 0 214.7 21.47
35 Product5 68.61 5 0.15 117.7 11.77
36 Product6 75.21 8 0.05 373.1 37.31
37 Product6 55.17 2 0.15 232.6 23.26
38 Product6 73.63 2 0.05 304.6 30.46
39 Product7 72.3 2 0.15 114.6 11.46
40 Product7 61.15 1 0.1 221.8 22.18
41 Product7 51.06 3 0.05 358.6 35.86
42 Product8 118.83 6 0.2 242.1 24.21
43 Product8 110.79 3 0 200.4 20.04
44 Product8 124.12 6 0 28.1 2.81
45 Product9 97.87 2 0.1 141.2 14.12
46 Product9 49.03 2 0.2 159.8 15.98
47 Product9 148.02 1 0.05 321.4 32.14
;
run;

PROC CONTENTS DATA=TRAINING.RetailAnalysis; RUN;

/* Step 2: Compute the Total Sales */
data Training.RetailAnalysis;
set Training.RetailAnalysis;
Total_Sales = sales*quantity;
run;

/* Step 3: Model Total_Sales (Dependent variable) against the other independent variables */
PROC REG DATA=training.retailanalysis;
MODEL Total_Sales= Quantity Discount Profit Shipping_Cost;
run;

/* Since the Shipping cost variable is a multiple(0.1) of Profit variable, it can be dropped from the model */
PROC REG DATA=training.retailanalysis;
MODEL Total_Sales= Quantity Discount Profit;
run;

/* Discount variable is insignificant. Hence can be omitted from the model */
PROC REG DATA=training.retailanalysis;
MODEL Total_Sales= Quantity Profit;
run;

/* From the above model we can conclude that  */
/* 1) The independent variables Quantity & Profit have p-values < 0.05, hence both are significant  */
/* 2) The model is 87.81% accurate (adjusted R-square value).  */
/* 3) The linear equation is Total_Sales = -333.042 + 166.88 * Quantity + 4.1 * Profit */
/* From the above equation we can predict Total_Sales values for given Quantity & Profit */

/* Step 4: Checking the predicted values in the output dataset */
PROC REG DATA=training.retailanalysis;
MODEL Total_Sales= Quantity Profit;
output out = PredictedSales p=Total_Sales_Predicted;
run;

/* From the above output predicted value, we can notice that Product2 has -ve predictions */
