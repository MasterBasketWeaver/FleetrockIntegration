tableextension 80002 "FRI Purchase Header" extends "Purchase Header"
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