tableextension 80000 "FRI Customer" extends Customer
{
    fields
    {
        field(80000; "FRI Source No."; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
    }
}