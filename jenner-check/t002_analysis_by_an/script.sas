proc format;
    value deathrate_bins
        low   -05.85 ="Q1 Death Rate"
        05.85<-07.84 ="Q2 Death Rate"
        07.84<-10.62 ="Q3 Death Rate"
        10.62<-high  ="Q4 Death Rate"
    ;
    value Net_Migration_bins
        low   --0.95 ="Q1 Net Migration"
        -0.95<- 0    ="Q2 Net Migration"
         0   <- 1.01 ="Q3 Net Migration"
         1.01<- high ="Q4 Net Migration"
    ;
    value Literacy_bin
        1-<50 = "Under 50% Literacy"
        50-99.9 = "Over 50% Literacy"
        100 = "100% Literacy"
    ;
run;

data cotw_raw;
    length Country $44 Region $44;
    infile datalines dsd dlm='|' truncover;
    input Country $ Population Net_Migration Infant_Mortality GDP Literacy Deathrate;
datalines;
Afghanistan|31056997|23.06|163.07|700|36|20.34
Albania|3581655|-4.93|21.52|4500|86.5|5.22
Algeria|32930091|-0.39|31|6000|70|4.61
American Samoa|57794|-20.71|9.27|8000|97|3.27
Andorra|71201|6.6|4.05|19000|100|6.25
Angola|12127071|0|191.19|1900|42|24.2
Anguilla|13477|10.76|21.03|8600|95|5.34
Antigua & Barbuda|69108|-6.15|19.46|11000|89|5.37
Argentina|39921833|0.61|15.18|11200|97.1|7.55
Armenia|2976372|-6.47|23.28|3500|98.6|8.23
Aruba|71891|0|5.89|28000|97|6.68
Australia|20264082|3.98|4.69|29000|100|7.51
Austria|8192880|2|4.66|30000|98|9.76
Azerbaijan|7961619|-4.9|81.74|3400|97|9.75
Bahamas, The|303770|-2.2|25.21|16700|95.6|9.05
Bahrain|698585|1.05|17.27|16900|89.1|4.14
Bangladesh|147365352|-0.71|62.6|1900|43.1|8.27
Barbados|279912|-0.31|12.5|15700|97.4|8.67
Belarus|10293011|2.54|13.37|6100|99.6|14.02
Belgium|10379067|1.23|4.68|29100|98|10.27
Belize|287730|0|25.69|4900|94.1|5.72
Benin|7862944|0|85|1100|40.9|12.22
Bermuda|65773|2.49|8.53|36000|98|7.74
Bhutan|2279723|0|100.44|1300|42.2|12.7
Bolivia|8989046|-1.32|53.11|2400|87.2|7.53
Bosnia & Herzegovina|4498976|0.31|21.05|6100|.|8.27
Botswana|1639833|0|54.58|9000|79.8|29.5
Brazil|188078227|-0.03|29.61|7600|86.4|6.17
British Virgin Is.|23098|10.01|18.05|16000|97.8|4.42
Brunei|379444|3.59|12.61|18600|93.9|3.45
Bulgaria|7385367|-4.58|20.55|7600|98.6|14.27
Burkina Faso|13902972|0|97.57|1100|26.6|15.6
Burma|47382633|-1.8|67.24|1800|85.3|9.83
Burundi|8090068|-0.06|69.29|600|51.6|13.46
Cambodia|13881427|0|71.48|1900|69.4|9.06
Cameroon|17340702|0|68.26|1800|79|13.47
Canada|33098932|5.96|4.75|29800|97|7.8
Cape Verde|420979|-12.07|47.77|1400|76.6|6.55
Cayman Islands|45436|18.75|8.19|35000|98|4.89
Central African Rep.|4303356|0|91|1100|51|18.65
Chad|9944201|-0.11|93.82|1200|47.5|16.38
Chile|16134219|0|8.8|9900|96.2|5.81
China|1313973713|-0.4|24.18|5000|90.9|6.97
Colombia|43593035|-0.31|20.97|6300|92.5|5.58
Comoros|690948|0|74.93|700|56.5|8.2
Congo, Dem. Rep.|62660551|0|94.69|700|65.5|13.27
Congo, Repub. of the|3702314|-0.17|93.86|700|83.8|12.93
Cook Islands|21388|.|.|5000|95|.
Costa Rica|4075261|0.51|9.95|9100|96|4.36
Cote d'Ivoire|17654843|-0.07|90.83|1400|50.9|14.84
Croatia|4494749|1.58|6.84|10600|98.5|11.48
Cuba|11382820|-1.58|6.33|2900|97|7.22
Cyprus|784301|0.43|7.18|19200|97.6|7.68
Czech Republic|10235455|0.97|3.93|15700|99.9|10.59
Denmark|5450661|2.48|4.56|31100|100|10.36
Djibouti|486530|0|104.13|1300|67.9|19.31
Dominica|68910|-13.87|14.15|5400|94|6.73
Dominican Republic|9183984|-3.22|32.38|6000|84.7|5.73
East Timor|1062777|0|47.41|500|58.6|6.24
Ecuador|13547510|-8.58|23.66|3300|92.5|4.23
Egypt|78887007|-0.22|32.59|4000|57.7|5.23
El Salvador|6822378|-3.74|25.1|4800|80.2|5.78
Equatorial Guinea|540109|0|85.13|2700|85.7|15.06
Eritrea|4786994|0|74.87|700|58.6|9.6
Estonia|1324333|-3.16|7.87|12300|99.8|13.25
Ethiopia|74777981|0|95.32|700|42.7|14.86
Faroe Islands|47246|1.41|6.24|22000|.|8.7
Fiji|905949|-3.14|12.62|5800|93.7|5.65
Finland|5231372|0.95|3.57|27400|100|9.86
France|60876136|0.66|4.26|27600|99|9.14
French Guiana|199509|6.27|12.07|8300|83|4.88
French Polynesia|274578|2.94|8.44|17500|98|4.69
Gabon|1424906|0|53.64|5500|63.2|12.25
Gambia, The|1641564|1.57|72.02|1700|40.1|12.25
Gaza Strip|1428757|1.6|22.93|600|.|3.8
Georgia|4661473|-4.7|18.59|2500|99|9.23
Germany|82422299|2.18|4.16|27600|99|10.62
Ghana|22409572|-0.64|51.43|2200|74.8|9.72
Gibraltar|27928|0|5.13|17500|.|9.31
Greece|10688058|2.35|5.53|20000|97.5|10.24
Greenland|56361|-8.37|15.82|20000|.|7.84
Grenada|89703|-13.92|14.62|5000|98|6.88
Guadeloupe|452776|-0.15|8.6|8000|90|6.09
Guam|171019|0|6.94|21000|99|4.48
Guatemala|12293545|-1.67|35.93|4100|70.6|5.2
Guernsey|65409|3.84|4.71|20000|.|10.01
Guinea|9690222|-3.06|90.37|2100|35.9|15.48
Guinea-Bissau|1442029|-1.57|107.17|800|42.4|16.53
Guyana|767245|-2.07|33.26|4000|98.8|8.28
Haiti|8308504|-3.4|73.45|1600|52.9|12.17
Honduras|7326496|-1.99|29.32|2600|76.2|5.28
Hong Kong|6940432|5.24|2.97|28800|93.5|6.29
Hungary|9981334|0.86|8.57|13900|99.4|13.11
Iceland|299388|2.38|3.31|30900|99.9|6.72
India|1095351995|-0.07|56.29|2900|59.5|8.18
Indonesia|245452739|0|35.6|3200|87.9|6.25
Iran|68688433|-0.84|41.58|7000|79.4|5.55
Iraq|26783383|0|50.25|1500|40.4|5.37
Ireland|4062235|4.99|5.39|29600|98|7.82
Isle of Man|75441|5.36|5.93|21000|.|11.19
;
run;

proc sort
        nodupkey
        data=cotw_raw
        out=_null_
    ;
    by Country;
run;

data COTW_analytic_file;
    retain
        Country Population Net_Migration Literacy Deathrate GDP Infant_mortality
    ;
    keep
        Country Population Net_Migration Literacy Deathrate GDP Infant_mortality
    ;
    set cotw_raw;
run;

proc means mean noprint data=COTW_analytic_file;
    class Country;
    var net_migration;
    output out=COTW_analytic_file_temp_mp;
run;

proc sort data=COTW_analytic_file_temp_mp (where=(_STAT_="MEAN"));
    by descending net_migration;
run;

proc means mean noprint data=COTW_analytic_file;
    class Country;
    var GDP;
    output out=COTW_analytic_file_temp;
run;

proc sort data=COTW_analytic_file_temp (where=(_STAT_="MEAN"));
    by descending GDP;
run;

title1
    "Research Question: What are the top 20 countries with the highest values of GDP ?"
    ;
title2
    "Rationale: This should help identify contries with the highest GDP - GDP represents the health of a country's economy. It also represents the standard of living of the country."
    ;
footnote1
    "Based on the above output, except for USA at rank 3, 9 of the 10 countries having the highest GDP are small-sized countries in Europe,with Luxembourg ranked no.1."
    ;
footnote2
    "These top 10 highest-GDP countries have the minimum GDP value of 30000(USD)per capita."
    ;
proc print
        noobs
        data=COTW_analytic_file_temp(obs=20)
    ;
    id Country;
    var GDP;
run;
title;
footnote;

title1
    "Research Question: Is there a correlation between GDP and net_migration?"
    ;
proc corr
        data = COTW_analytic_file
        PEARSON SPEARMAN
    ;
    var net_migration GDP;
run;
title;
footnote;

title1
    "Research Question: literacy percentages"
    ;
proc means
        min q1 median q3 max
        data= COTW_analytic_file
    ;
    var Literacy;
run;

proc freq
         data=COTW_analytic_file
    ;
    table Literacy;
    format Literacy Literacy_bin.;
run;
title;
footnote;
