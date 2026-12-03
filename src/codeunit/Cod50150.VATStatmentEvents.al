codeunit 50150 "VAT Statment Events"
{
    [EventSubscriber(ObjectType::Report, Report::"VAT Statement", 'OnCalcLineTotalOnVATEntryTotalingOnAfterVATEntrySetFilters', '', false, false)]
    local procedure OnCalcLineTotalOnVATEntryTotalingOnAfterVATEntrySetFilters(VATStmtLine: Record "VAT Statement Line"; var VATEntry: Record "VAT Entry"; Selection: Enum "VAT Statement Report Selection")
    begin
        if VATStmtLine.City <> '' then
            VATEntry.SetRange(City, VATStmtLine.City);
    end;

    [EventSubscriber(ObjectType::Page, Page::"VAT Statement Preview Line", 'OnBeforeOpenPageVATEntryTotaling', '', false, false)]
    local procedure OnBeforeOpenPageVATEntryTotaling(var VATEntry: Record "VAT Entry"; var VATStatementLine: Record "VAT Statement Line"; var GLEntry: Record "G/L Entry")
    begin
        if VATStatementLine.City <> '' then
            VATEntry.SetRange(City, VATStatementLine.City);
    end;

    [EventSubscriber(ObjectType::Table, database::"VAT Entry", 'OnAfterCopyFromGenJnlLine', '', false, false)]
    procedure OnAfterCopyFromGenJnlLine(var VATEntry: Record "VAT Entry"; GenJournalLine: Record "Gen. Journal Line")
    var
        CustRec: Record Customer;
        VendRec: Record Vendor;
    begin
        if CustRec.Get(VATEntry."Bill-to/Pay-to No.") then
            VATEntry."Bill-to/Pay-to Name" := CustRec.Name
        else if VendRec.Get(VATEntry."Bill-to/Pay-to No.") then
            VATEntry."Bill-to/Pay-to Name" := VendRec.Name;
    end;

}