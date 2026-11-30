@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'First CDS view'
@Metadata.ignorePropagatedAnnotations: true
@UI.headerInfo: {
    typeName: 'Agency',
    typeNamePlural: 'Agencies',
    title: { type: #STANDARD, value: 'FullName' }
}
define view entity Z_first_cds_view 
as select from /dmo/agency
{
     @UI.lineItem: [{ position: 10, label: 'Agency ID' }]
     @UI.selectionField: [{ position: 10 }]
 key agency_id as AgentID,
     @EndUserText.label: 'Full Name'
     @UI.lineItem: [{ position: 40, label: 'Full Name' }]
     @UI.selectionField: [{ position: 10 }]
     name as FullName,
     @UI.lineItem: [{ position: 10, label: 'Email Address' }]
     @UI.selectionField: [{ position: 10 }]
     email_address as EmailID,
     @UI.lineItem: [{ position: 50, label: 'Phone Number' }]
     @UI.selectionField: [{ position: 10 }]
     phone_number as PhoneNumber
}
