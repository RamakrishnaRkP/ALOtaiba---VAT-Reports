tableextension 50155 "VAT Entry Ext" extends "VAT Entry"
{
    fields
    {
        field(50000; "City"; Text[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Post Code".City;
        }
        field(50001; "Bill-to/Pay-to Name"; Text[100])
        {
            Caption = 'Bill-to/Pay-to Name';
            TableRelation = if (Type = const(Purchase)) Vendor.Name
            else
            if (Type = const(Sale)) Customer.Name;
        }

    }

}