namespace approval.db;

using {
  cuid,
  managed
} from '@sap/cds/common';

context transactional {


  /**
   * Main Request Table (Header)
   */
  entity Requests : cuid, managed {
    requestId       : String(50);
    title           : String(255);
    description     : String(500);

    requester       : String;
    status          : String(20); // DRAFT, SUBMITTED, L1_APPROVED, L2_APPROVED, APPROVED, REJECTED

    currentLevel    : Integer; // 0 = Draft, 1 = L1, 2 = L2, 3 = L3
    currentApprover : String; // Current approver user ID

    totalAmount     : Decimal(15, 2);

    Items           : Composition of many Items
                        on Items.request = $self;

    Attachments     : Composition of many Attachments
                        on Attachments.request = $self;

    Logs            : Composition of many ProcessLogs
                        on Logs.request = $self;
  }


  /**
   * Items Table (Child)
   */
  entity Items : cuid {
    request     : Association to Requests;

    itemNo      : Integer;
    description : String(255);
    quantity    : Decimal(10, 2);
    price       : Decimal(15, 2);
    amount      : Decimal(15, 2);
  }


  /**
   * Attachments Table
   */
  entity Attachments : cuid, managed {
    request   : Association to Requests;

    fileName  : String(255);
    mediaType : String(100);
    content   : LargeBinary; // File storage
  }


  /**
   * Process Logs (Approval History)
   */
  entity ProcessLogs : cuid, managed {
    request    : Association to Requests;

    level      : Integer; // L1 = 1, L2 = 2, L3 = 3
    approver   : String;

    action     : String(20); // APPROVED, REJECTED, SUBMITTED
    comments   : String(500);

    actionDate : Timestamp;
  }


}
