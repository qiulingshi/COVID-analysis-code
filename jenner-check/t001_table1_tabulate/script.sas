PROC FORMAT;
    VALUE type
      1 = 'Symptomatic cases'
      2 = 'Asymptomatic cases'
	  3 = 'Negative close contacts';

    VALUE generation
      1 = 'G1' 2 = 'G2' 3 = 'G3' 4 = 'G4' 5 = 'G5'
      6 = 'Close contacts of G5'
      9 = 'Cases with cluster unknown'
	  10 = 'Negative close contacts of cases with cluster unknown'
	  .='Negative close contacts with source case unknown';
RUN;


proc tabulate data=A.cqmu missing;
 class group group_gen;
 tables group_gen,group*(n*f=4.0 rowpctn)
  all="Total close contacts";

 label group_gen="Generation";
 label group="Group of Participants";

 format group type.;
 format group_gen generation.;
