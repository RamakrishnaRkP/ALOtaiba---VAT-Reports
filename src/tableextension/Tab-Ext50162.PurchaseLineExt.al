tableextension 50162 "Purchase Line Ext" extends "Purchase Line"
{
    fields
    {
        field(50150; "RemarksOnVATUsed"; Text[250])
        {
            Caption = 'Remarks On VAT Code Used';
            DataClassification = CustomerContent;
        }
    }

}