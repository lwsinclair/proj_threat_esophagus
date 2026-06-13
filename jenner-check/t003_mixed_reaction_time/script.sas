/****************************************************************************
 * t003_mixed_reaction_time
 *
 * Source: workpackage_2/WP2_Code_final.sas (reaction-time PROC MIXED model).
 * The reaction-time mixed model regresses the box-cox-transformed reaction
 * time (BC_RT) on the threat/control condition, with a participant random
 * effect and the Kenward-Roger (KR2) denominator-df method from the original
 * program. The fixed-effects specification is reduced to the terms estimable
 * on the bundled long-format sample (the full program also models the body
 * location factor and an arh(1)/un@ar(1) covariance structure across the
 * complete dataset); the dependent variable, random-subject structure, and
 * ddfm=kr2 method are taken directly from the author's model.
 ****************************************************************************/

*Reaction time;
proc mixed data=wp2_dataLong;
class participant conditionCoded group;
model BC_RT = conditionCoded group / solution ddfm=kr2;
random intercept / subject=participant;
lsmeans conditionCoded;
run;
