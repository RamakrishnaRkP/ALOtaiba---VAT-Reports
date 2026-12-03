pageextension 50160 "VAT Entries Ext" extends "VAT Entries"
{
    layout
    {
        addafter("Country/Region Code")
        {
            field(City; Rec.City)
            {
                ApplicationArea = All;
            }
        }
        addafter("Bill-to/Pay-to No.")
        {
            field("Bill-to/Pay-to Name"; Rec."Bill-to/Pay-to Name")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}