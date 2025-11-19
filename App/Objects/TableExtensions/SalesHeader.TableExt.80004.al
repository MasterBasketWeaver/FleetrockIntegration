tableextension 80004 "FRI Sales Header" extends "Sales Header"
{
    fields
    {
        field(80000; "FRI Fleetrock ID"; Text[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Fleetrock ID';
        }
        field(80010; "FRI Load Number"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Load Number';
        }
    }

    keys
    {
        key(FleetrockID; "FRI Fleetrock ID") { }
    }
}