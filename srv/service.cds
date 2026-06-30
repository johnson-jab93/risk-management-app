using { RiskManagement as my } from '../db/schema.cds';

using { BusinessPartnerA2X as external } from './external/BusinessPartnerA2X';

@path : '/service/RiskManagementService'
service RiskManagementService
{
    @cds.redirection.target
    @odata.draft.enabled
    entity Risk as
        projection on my.Risk;

    @cds.redirection.target
    @odata.draft.enabled
    entity Mitigations as
        projection on my.Mitigations;

    @cds.redirection.target
    @odata.draft.enabled
    entity A_BusinessPartner as
        projection on external.A_BusinessPartner
        {
            BusinessPartner,
            Customer,
            Supplier,
            BusinessPartnerCategory,
            BusinessPartnerFullName,
            BusinessPartnerIsBlocked
        };
}

annotate RiskManagementService with @requires :
[
    'authenticated-user',
    'RiskViewer',
    'RiskManager'
];

// 2. Restrict the Risk entity based on roles
annotate RiskManagementService.Risk with @(restrict : [
    { grant: '*', to: 'RiskManager' },
    { grant: 'READ', to: 'RiskViewer' }
]);

// 3. Restrict the Mitigations entity based on roles
annotate RiskManagementService.Mitigations with @(restrict : [
    { grant: '*', to: 'RiskManager' },
    { grant: 'READ', to: 'RiskViewer' }
]);