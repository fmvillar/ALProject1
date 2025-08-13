codeunit 50100 "Eventos_LDR"
{
    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", OnInsertAttachmentOnBeforeImportStream, '', false, false)]
    local procedure "Document Attachment_OnInsertAttachmentOnBeforeImportStream"(var DocumentAttachment: Record "Document Attachment"; FileName: Text)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        DocumentAttachmentMgmt: Codeunit "Document Attachment Mgmt";
        FileManagement: Codeunit "File Management";
    begin
        if GeneralLedgerSetup.Get() then
            if not GeneralLedgerSetup."Permite FileName dupl_LDR" then
                if DocumentAttachmentMgmt.IsDuplicateFile(DocumentAttachment."Table ID", DocumentAttachment."No.", DocumentAttachment."Document Type", DocumentAttachment."Line No.", FileManagement.GetFileNameWithoutExtension(FileName), FileManagement.GetExtension(FileName)) then
                    Error('Un documento con el mismo nombre ya existe.');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Conf./Personalization Mgt.", OnRoleCenterOpen, '', false, false)]
    local procedure "Conf./Personalization Mgt._OnRoleCenterOpen"()
    begin
        Page.Run((Page::"Sales Order List"));
    end;

}