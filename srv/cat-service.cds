using { approval.db.transactional as db } from '../db/schema';

service ApprovalService @(path: '/approval') {


  entity Requests as projection on db.Requests;

  
  entity Items        as projection on db.Items;
  entity Attachments  as projection on db.Attachments;
  entity ProcessLogs  as projection on db.ProcessLogs;


 
  action submitRequest(requestId : UUID) returns String;

  // Approve Request (L1 → L2 → L3)
  action approveRequest(
    requestId : UUID,
    comments  : String
  ) returns String;

  // Reject Request
  action rejectRequest(
    requestId : UUID,
    comments  : String
  ) returns String;

}