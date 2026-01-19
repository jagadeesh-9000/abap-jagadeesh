@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'STUDENT'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define root  view entity ZC_STUDENT_VIEW
  provider contract transactional_query as projection on ZI_STUDENT_VIEW
{
@EndUserText.label: 'ID'
 key Id,
 @EndUserText.label: 'Firstname'
 
 Firstname, 
 @EndUserText.label: 'Lastname'
 
 Lastname,
 @EndUserText.label: 'Age'
 
 Age,
 @EndUserText.label: 'Course'
 
 Course,
 @EndUserText.label: 'Courseduration'
 
 
 
 Courseduration,
 @EndUserText.label: 'Status'

 Status,
 @EndUserText.label: 'Gender'
 
 Gender,
 
 Genderdesc,
 @EndUserText.label: 'DOb'
 Dob,
  
 @EndUserText.label: 'Fee'
Fee,
 
 _academicres
}
