pageextension 50101 "General Ledger Setup_LDR" extends "General Ledger Setup"
{
    layout
    {
        addafter("Allow Posting To")
        {
            field("Permite FileName dupl_LDR"; Rec."Permite FileName dupl_LDR")
            {
                ApplicationArea = All;
                Caption = 'Permite nombre fichero duplicados';
                ToolTip = 'Permite la creación de ficheros con nombres duplicados';
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var

}