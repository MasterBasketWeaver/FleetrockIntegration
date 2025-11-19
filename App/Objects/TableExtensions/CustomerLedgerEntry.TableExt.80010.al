tableextension 80010 "FRI Customer Ledger Entry" extends "Cust. Ledger Entry"
{
    fields
    {
        field(80010; "FRI Load Number"; Code[35])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Invoice Header"."FRI Load Number" where("No." = field("Document No.")));
            Editable = false;
            Caption = 'Load Number';
        }
    }
}