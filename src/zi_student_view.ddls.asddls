@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interfaceEntity'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZI_STUDENT_VIEW as select from zcim_abap
composition[0..*] of  ZI_AR_s as _academicres 
association[0..1] to ZI_GENDER_VIEW as _gender on $projection.Gender = _gender.Value
association to ZI_COURSE_VIEW as _course on $projection.Course = _course.value

{

key id as Id,
firstname as Firstname,
lastname as Lastname,
age as Age,
course as Course,
courseduration as Courseduration,
fee as Fee,
status as Status,
gender as Gender,
dob as Dob,
_gender,
_course,
_gender.Description  as Genderdesc,
_academicres,
last_changed_at,
last_changed_by,
local_last_changed_at

}
