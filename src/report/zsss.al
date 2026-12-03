report 50154 UpdateVATEntries
{
    Caption = 'UpdateVATEntries';
    UsageCategory = Administration;
    ApplicationArea = All;
    Permissions = tabledata "VAT Entry" = RIMD;
    ProcessingOnly = true;
    dataset
    {
        dataitem(VATEntry; "VAT Entry")
        {
            trigger OnAfterGetRecord()
            var
                CustRec: Record Customer;
                VendRec: Record Vendor;
            begin
                if CustRec.Get(VATEntry."Bill-to/Pay-to No.") then
                    VATEntry."Bill-to/Pay-to Name" := CustRec.Name
                else if VendRec.Get(VATEntry."Bill-to/Pay-to No.") then
                    VATEntry."Bill-to/Pay-to Name" := VendRec.Name;

                VATEntry.Modify();
            end;
        }
    }
}