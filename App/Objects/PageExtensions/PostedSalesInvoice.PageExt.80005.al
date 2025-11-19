pageextension 80005 "FRI Posted Sales Invoice" extends "Posted Sales Invoice"
{
    layout
    {
        addlast(General)
        {
            field("FRI Fleetrock ID"; Rec."FRI Fleetrock ID")
            {
                ApplicationArea = all;

                trigger OnDrillDown()
                var
                    SalesHeaderStaging: Record "FRI Sales Header Staging";
                begin
                    SalesHeaderStaging.DrillDown(Rec."FRI Fleetrock ID");
                end;
            }
            field("FRI Load Number"; Rec."FRI Load Number")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action("FRI Send Payment")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = PaymentJournal;
                Caption = 'Send Payment';
                ToolTip = 'Updated the related Fleetrock invoice as paid.';
                Enabled = Rec."FRI Fleetrock ID" <> '';

                trigger OnAction()
                var
                    FleetrockMgt: Codeunit "FRI Fleetrock Mgt.";
                begin
                    Rec.TestField("FRI Fleetrock ID");
                    if Rec."FRI Sent Payment" then
                        Error('Invoice %1 already sent payment at %2', Rec."No.", Rec."FRI Sent Payment DateTime");
                    Rec.CalcFields(Closed, "Remaining Amount");
                    if not Rec.Closed or (Rec."Remaining Amount" > 0) then
                        Error('Invoice %1 is not fully paid.', Rec."No.");
                    FleetrockMgt.UpdatePaidRepairOrder(Rec."FRI Fleetrock ID", CurrentDateTime(), Rec);
                    Rec.Get(Rec."No.");
                    if Rec."FRI Sent Payment" then
                        Message('Payment sent successfully.')
                    else
                        Error('Failed to send payment.');
                end;
            }
        }
    }
}