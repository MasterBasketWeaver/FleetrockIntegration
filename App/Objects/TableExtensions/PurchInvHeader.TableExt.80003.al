tableextension 80003 "FRI Purch. Inv. Header" extends "Purch. Inv. Header"
{
    fields
    {
        field(80000; "FRI Fleetrock ID"; Text[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Fleetrock ID';
        }
    }

    keys
    {
        key(FleetrockID; "FRI Fleetrock ID") { }
    }
}