/****************************************************************************
 * t002_data_step_feardiff
 *
 * Source: workpackage_2/WP2_Code_final.sas (mediation-analysis section).
 * Reproduces the delta-variable DATA step that creates FearDiff_Esophagus
 * (threat minus control fear) for the mediation models. Only the input
 * dataset reference was changed from wp2.wp2_datawide to the inline
 * wp2_datawide dataset built in autoexec.sas; a PROC MEANS summarizes the
 * created variable.
 ****************************************************************************/

*create delta variable for mediation;
data wp2_datawide;
set wp2_datawide;
FearDiff_Esophagus = Fear_Esophagus_Threat - Fear_Esophagus_Control;
run;

proc means data=wp2_datawide n mean std min max;
var Fear_Esophagus_Control Fear_Esophagus_Threat FearDiff_Esophagus;
run;
