using PurchaseService as service from '../../srv/poservice';
annotate service.PurchaseOrders with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'PONumber',
                Value : PONumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'POType',
                Value : POType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'VendorName',
                Value : VendorName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'PODate',
                Value : PODate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CreatedByUser',
                Value : CreatedByUser,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CompanyCode',
                Value : CompanyCode,
            },
            {
                $Type : 'UI.DataField',
                Label : 'PurchasingOrg',
                Value : PurchasingOrg,
            },
            {
                $Type : 'UI.DataField',
                Label : 'PurchasingGroup',
                Value : PurchasingGroup,
            },
            {
                $Type : 'UI.DataField',
                Label : 'DocumentCurrency',
                Value : DocumentCurrency,
            },
            {
                $Type : 'UI.DataField',
                Label : 'TotalNetAmount',
                Value : TotalNetAmount,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'PONumber',
            Value : PONumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'POType',
            Value : POType,
        },
        {
            $Type : 'UI.DataField',
            Label : 'VendorName',
            Value : VendorName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'PODate',
            Value : PODate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'CreatedByUser',
            Value : CreatedByUser,
        },
    ],
);

