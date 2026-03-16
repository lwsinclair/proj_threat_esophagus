***********************
DATA IMPORT
***********************;

/* ====== SET THE PATH TO YOUR DATA ====== */
/* Users: change this to the folder where the data is stored on your system */
%let data_folder = /path/to/your/data;

/* ====== ASSIGN LIBRARY ====== */
libname wp2 "&data_folder";

/* ====== LOAD DATA ====== */
/* Now the datasets are available as wp2.wp2_datalong, wp2.wp2_datawide, wp2.wp2_datawide_merged */

data wp2.wp2_datalong;
    set wp2_datalong;
run;

data wp2.wp2_datawide;
    set wp2.wp2_datawide;
run;

data wp2.wp2_datawide_merged;
    set wp2.wp2_datawide_merged;
run;

**************
*MIXED MODELS
**************;

*Reaction time; 
proc mixed data=wp2.wp2_dataLong plots=all;
class participant BlockNumber conditionCoded group trialByBlock location;
model BC_RT = conditionCoded | location / solution ddfm=kr2 influence residual cl covb e3; 
random BlockNumber / subject = participant type=arh(1) g gcorr;
repeated BlockNumber trialByBlock / subject=participant group=group type=un@ar(1) r rcorr;
lsmeans conditionCoded / e;
lsmeans location / e ;
lsmeans conditionCoded*location / slice=conditionCoded slice=location e;
run;
* model with random and repeated fits better than either of those alone;

*Intensity; 
proc mixed data=wp2.wp2_dataLong plots=all;
class participant BlockNumber conditionCoded group trialByBlock location;
model BC_RatingIntensity100 = conditionCoded | location / solution ddfm=kr2 influence residual cl covb e3; 
random BlockNumber / subject = participant type=arh(1) g gcorr;
repeated BlockNumber trialByBlock / subject=participant type=un@ar(1) r rcorr;
lsmeans conditionCoded / e;
lsmeans location / e;
lsmeans conditionCoded*location / slice=conditionCoded slice=location e;
lsmestimate conditionCoded*location
   'condition 1 versus condition -1 in location 1'  1 0 -1 0,
   'condition 1 versus condition -1 in location -1' 0 1 0 -1
   / adjust=bon stepdown;

lsmestimate conditionCoded*location
   'condition 1 versus condition -1 in location 1 vs -1' 1 -1 -1 1;

lsmestimate conditionCoded*location
   'location 1 versus location -1 in condition 1'   1 -1 0 0,
   'location 1 versus location -1 in condition -1'  0 0 1 -1
   / adjust=bon stepdown;
run;
* model with random and repeated fits better than either of those alone;

*Fear;
proc mixed data=wp2.wp2_dataLong plots=all;
class participant BlockNumber conditionCoded group trialByBlock location;
model BC_FearRating = conditionCoded | location / solution ddfm=kr2 influence residual cl covb e3; 
random BlockNumber / subject = participant group=group type=arh(1) g gcorr;
repeated BlockNumber trialByBlock / subject=participant type=un@cs r rcorr;
lsmeans conditionCoded / e;
lsmeans location / e;
lsmeans conditionCoded*location / slice=conditionCoded slice=location e;
run;

*********************
MEDIATION ANALYSES
*********************;

*Note: you need to first run the MEMOIRE;

*explore correlations between RT and Fear with Intensity;
ods graphics on;
proc corr data=wp2.wp2_datawide pearson spearman plots=all;
var Intensity_Esophagus_Control Intensity_Esophagus_Threat;
with RT_Esophagus_Control RT_Esophagus_Threat Fear_Esophagus_Control Fear_Esophagus_Threat;
run;

*explore correlations between threat-control for each variable;
ods graphics on;
proc corr data=wp2.wp2_datawide pearson spearman plots=all;
var Intensity_Esophagus_Control RT_Esophagus_Control Fear_Esophagus_Control ;
with Intensity_Esophagus_Threat RT_Esophagus_Threat  Fear_Esophagus_Threat;
run;

*create delta variable for mediation;
data wp2.wp2_datawide;
set wp2.wp2_datawide;
FearDiff_Esophagus = Fear_Esophagus_Threat - Fear_Esophagus_Control;
run;

*Reaction time mediating for esophagus;
%MEMORE (data=WP2.WP2_DataWide, Y = Intensity_Esophagus_Threat Intensity_Esophagus_Control, M = RT_Esophagus_Threat RT_Esophagus_Control, model = 1);
*X not associated with M

*Fear mediating for esophagus;
%MEMORE (data=WP2.WP2_DataWide, Y = Intensity_Esophagus_Threat Intensity_Esophagus_Control, M = Fear_Esophagus_Threat Fear_Esophagus_Control, model = 1);
*M not associated with Y


*********************
MODERATION ANALYSES
*********************;

*explore correlations between variables of interest;
proc corr data=WP2.WP2_DataWide_Merged pearson spearman plots=all;
var Intensity_Esophagus_Control Intensity_Esophagus_Threat 
	Fear_Esophagus_Control Fear_Esophagus_Threat ;
with ius_total fopq_total ehas_hypervigilance;
run;

*IUS moderation;
*Intensity;
%MEMORE (data=WP2.WP2_DataWide_Merged, Y = Intensity_Esophagus_Threat Intensity_Esophagus_Control, w=ius_total, JN=1, center=1, plot=1, quantile=1, model = 2);

*Fear;
%MEMORE (data=WP2.WP2_DataWide_Merged, Y = Fear_Esophagus_Threat Fear_Esophagus_Control, w=ius_total, JN=1, center=1, plot=1, quantile=1, model = 2);


*Fear of Pain moderation;
*Intensity;
%MEMORE (data=WP2.WP2_DataWide_Merged, Y = Intensity_Esophagus_Threat Intensity_Esophagus_Control, w=fopq_total, JN=1, center=1, plot=1, quantile=1, model = 2);

*Fear;
%MEMORE (data=WP2.WP2_DataWide_Merged, Y = Fear_Esophagus_Threat Fear_Esophagus_Control, w=fopq_total, JN=1, center=1, plot=1, quantile=1, model = 2);


*EHAS moderation;
*Intensity;
%MEMORE (data=WP2.WP2_DataWide_Merged, Y = Intensity_Esophagus_Threat Intensity_Esophagus_Control, w=ehas_total, JN=1, center=1, plot=1, quantile=1, model = 2);

*Fear;
%MEMORE (data=WP2.WP2_DataWide_Merged, Y = Fear_Esophagus_Threat Fear_Esophagus_Control, w=ehas_total, JN=1, center=1, plot=1, quantile=1, model = 2);


