@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface view of ac re'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZI_AR_s as select from zcim_abap_ar
association to parent ZI_STUDENT_VIEW as _student on $projection.Id = _student.Id
association to ZI_COURSE_VIEW as _course on $projection.Course = _course.value
association to ZI_SEM_VIEW as _semester on $projection.Semester = _semester.value
association to ZI_SEMRES_VIEW as _semres on $projection.Semresult = _semres.Value
{

     key id as Id,
     key course as Course,
     key semester as Semester,
     _course.Description as course_desc,
     _semester.Description as semester_desc,
     semresult as Semresult,
     _semres.Description as semres_desc,
     _student
     
}
