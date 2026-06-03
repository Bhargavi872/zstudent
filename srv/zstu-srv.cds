using zstu as zstudent from '../db/zstu-model';
service ZSTUService {
    @odata.draft.enabled
  entity Students as select from zstudent.student;
}

annotate ZSTUService.Students with @UI.LineItem : [
  {Value: id,Label:'Student ID'},
  {Value: name,Label:'Student Name'},
  {Value: age,Label:'Age'},
  {Value: grade,Label:'Grade'}
];

annotate ZSTUService.Students with @UI.Facets :[
    {
        $Type : 'UI.ReferenceFacet',
        Label : 'Student Information',
        Target : '@UI.Identification'
    }
];

annotate ZSTUService.Students with @UI.Identification : [
  {Value: id, Label:'Student ID'},
    {Value: name,Label:'Student Name'},
  {Value: age,Label:'Age'},
  {Value: grade,Label:'Grade'}
];
