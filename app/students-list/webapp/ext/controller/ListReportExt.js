sap.ui.define([], function () {
    "use strict";

    return {
        openSpreadsheetUploadDialog: async function (oEvent) {
            console.log("Excel Upload button clicked");
            const oView = this.editFlow.getView();
            const oController = oView.getController();
            const oAppComponent = oController.getAppComponent();
            
            oView.setBusy(true);
            try {
                // Check if component already exists, if not create it
                if (!this.spreadsheetUpload) {
                    this.spreadsheetUpload = await oAppComponent.createComponent({
                        usage: "spreadsheetImporter",
                        async: true,
                        componentData: {
                            context: oController,
                            activateDraft: false,
                            tableId: "com.college.studentslist::StudentsList--fe::table::Students::LineItem-innerTable",
                            columns: ["rollNumber", "firstName", "lastName", "email", "phone", "department", "semester", "admissionYear", "isActive"],
                            strict: false,
                            fieldMatchType: "label",
                            entity: "Students",
                            debug: true
                        }
                    });
                    console.log("Component created successfully");
                }
                this.spreadsheetUpload.openSpreadsheetUploadDialog();
            } catch (error) {
                console.error("Error creating component:", error);
            }
            oView.setBusy(false);
        }
    };
});