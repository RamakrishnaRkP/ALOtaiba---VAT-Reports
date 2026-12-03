pageextension 50184 "GLEntriesListPage_Ext" extends "General Ledger Entries"
{
    layout
    {
        addafter("Source No.")
        {
            field(SourceName; SourceName)
            {
                Caption = 'Source Name';
                ApplicationArea = All;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Clear(SourceName);
        if Rec."Source Type" = Rec."Source Type"::Customer then
            if CustRec.Get(Rec."Source No.") then
                SourceName := CustRec.Name;

        if Rec."Source Type" = Rec."Source Type"::Vendor then
            if VendRec.Get(Rec."Source No.") then
                SourceName := VendRec.Name;

        if Rec."Source Type" = Rec."Source Type"::"Bank Account" then
            if BanAcctRec.Get(Rec."Source No.") then
                SourceName := BanAcctRec.Name;

        if Rec."Source Type" = Rec."Source Type"::"Fixed Asset" then
            if FARec.Get(Rec."Source No.") then
                SourceName := FARec.Description;

        if Rec."Source Type" = Rec."Source Type"::Employee then
            if EmployeeRec.Get(Rec."Source No.") then
                SourceName := EmployeeRec."First Name" + EmployeeRec."Middle Name" + EmployeeRec."Last Name";
    end;

    var
        SourceName: Text[100];
        CustRec: Record Customer;
        VendRec: Record Vendor;
        BanAcctRec: Record "Bank Account";
        EmployeeRec: Record Employee;
        FARec: Record "Fixed Asset";
}