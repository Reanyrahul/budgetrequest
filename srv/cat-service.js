import cds from '@sap/cds';

export default class BudgetRequestService extends cds.ApplicationService {
  async init() {
    const { Status } = this.entities;
    const { INSERT, SELECT } = cds.ql;

    this.on('status', async (req) => {
      const status = {
        ID: cds.utils.uuid(),
        currentstatus: req.data.currentstatus,
        currentapprover: req.data.currentapprover,
        employeeID: req.data.employeeID,
        feedback: req.data.feedback,
      };

      await INSERT.into(Status).entries(status);
      return SELECT.one.from(Status).where({ ID: status.ID });
    });

    return super.init();
  }
}
