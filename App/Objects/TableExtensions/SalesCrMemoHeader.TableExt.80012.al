tableextension 80012 "FRI Sales Cr.Memo Header" extends "Sales Cr.Memo Header"
{
    fields
    {
        field(80000; "FRI Fleetrock ID"; Text[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Fleetrock ID';
        }
        field(80005; "FRI Sent Payment"; Boolean)
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Sent Payment';
        }
        field(80006; "FRI Sent Payment DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Sent Payment DateTime';
        }
        field(80010; "FRI Load Number"; Code[35])
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Load Number';
        }
    }

    keys
    {
        key(FleetrockID; "FRI Fleetrock ID") { }
    }
}