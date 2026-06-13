/****************************************************************************
 * t001_corr_esophagus_threat_control
 *
 * Source: workpackage_2/WP2_Code_final.sas (mediation-analysis section).
 * The PROC CORR statements below are reproduced from the original program;
 * only the dataset reference was changed from the user LIBNAME-qualified
 * wp2.wp2_datawide to the inline wp2_datawide dataset built in autoexec.sas.
 *
 * Pearson and Spearman correlations among the esophagus reaction-time, fear,
 * and intensity summary scores under the control and threat conditions.
 ****************************************************************************/

*explore correlations between RT and Fear with Intensity;
ods graphics on;
proc corr data=wp2_datawide pearson spearman plots=all;
var Intensity_Esophagus_Control Intensity_Esophagus_Threat;
with RT_Esophagus_Control RT_Esophagus_Threat Fear_Esophagus_Control Fear_Esophagus_Threat;
run;

*explore correlations between threat-control for each variable;
ods graphics on;
proc corr data=wp2_datawide pearson spearman plots=all;
var Intensity_Esophagus_Control RT_Esophagus_Control Fear_Esophagus_Control ;
with Intensity_Esophagus_Threat RT_Esophagus_Threat  Fear_Esophagus_Threat;
run;
