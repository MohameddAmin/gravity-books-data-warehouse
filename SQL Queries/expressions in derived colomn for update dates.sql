ISNULL(OLD_order_received_date_key) && 
!ISNULL(Order_Received_Date_sk) &&
(ISNULL([OLD_pending_delivery_date_key]) || [Order_Received_Date_sk] < [OLD_pending_delivery_date_key]) &&
(ISNULL([OLD_delivery_in_progress_date_key]) || [Order_Received_Date_sk] < [OLD_delivery_in_progress_date_key]) &&
(ISNULL([OLD_delivered_date_key]) || [Order_Received_Date_sk] < [OLD_delivered_date_key]) &&
(ISNULL([OLD_cancelled_date_key]) || [Order_Received_Date_sk] < [OLD_cancelled_date_key]) &&
(ISNULL([OLD_returned_date_key]) || [Order_Received_Date_sk] < [OLD_returned_date_key])
? Order_Received_Date_sk : OLD_order_received_date_key

ISNULL(OLD_order_received_date_key) && !ISNULL(Order_Received_Date_sk) && (ISNULL([OLD_pending_delivery_date_key]) || [Order_Received_Date_sk] < [OLD_pending_delivery_date_key]) && (ISNULL([OLD_delivery_in_progress_date_key]) || [Order_Received_Date_sk] < [OLD_delivery_in_progress_date_key]) && (ISNULL([OLD_delivered_date_key]) || [Order_Received_Date_sk] < [OLD_delivered_date_key]) && (ISNULL([OLD_cancelled_date_key]) || [Order_Received_Date_sk] < [OLD_cancelled_date_key]) && (ISNULL([OLD_returned_date_key]) || [Order_Received_Date_sk] < [OLD_returned_date_key]) ? Order_Received_Date_sk : OLD_order_received_date_key

ISNULL([OLD_pending_delivery_date_key]) && 
!ISNULL([pending_date_sk]) &&
(ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [pending_date_sk]) &&
(ISNULL([OLD_delivery_in_progress_date_key]) || [pending_date_sk] < [OLD_delivery_in_progress_date_key]) &&
(ISNULL([OLD_delivered_date_key]) || [pending_date_sk] < [OLD_delivered_date_key]) &&
(ISNULL([OLD_cancelled_date_key]) || [pending_date_sk] < [OLD_cancelled_date_key]) &&
(ISNULL([OLD_returned_date_key]) || [pending_date_sk] < [OLD_returned_date_key])
? [pending_date_sk] : [OLD_pending_delivery_date_key]

ISNULL([OLD_pending_delivery_date_key]) && !ISNULL([pending_date_sk]) && (ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [pending_date_sk]) && (ISNULL([OLD_delivery_in_progress_date_key]) || [pending_date_sk] < [OLD_delivery_in_progress_date_key]) && (ISNULL([OLD_delivered_date_key]) || [pending_date_sk] < [OLD_delivered_date_key]) && (ISNULL([OLD_cancelled_date_key]) || [pending_date_sk] < [OLD_cancelled_date_key]) && (ISNULL([OLD_returned_date_key]) || [pending_date_sk] < [OLD_returned_date_key]) ? [pending_date_sk] : [OLD_pending_delivery_date_key]

ISNULL([OLD_delivery_in_progress_date_key]) && 
!ISNULL([in_progress_date_sk]) && 
(ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [in_progress_date_sk]) && 
(ISNULL([OLD_pending_delivery_date_key]) || [in_progress_date_sk] > [OLD_pending_delivery_date_key]) && 
(ISNULL([OLD_delivered_date_key]) || [in_progress_date_sk] < [OLD_delivered_date_key]) && 
(ISNULL([OLD_cancelled_date_key]) || [in_progress_date_sk] < [OLD_cancelled_date_key]) && 
(ISNULL([OLD_returned_date_key]) || [in_progress_date_sk] < [OLD_returned_date_key]) 
? [in_progress_date_sk] : [OLD_delivery_in_progress_date_key]

ISNULL([OLD_delivery_in_progress_date_key]) && !ISNULL([in_progress_date_sk]) && (ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [in_progress_date_sk]) && (ISNULL([OLD_pending_delivery_date_key]) || [in_progress_date_sk] > [OLD_pending_delivery_date_key]) && (ISNULL([OLD_delivered_date_key]) || [in_progress_date_sk] < [OLD_delivered_date_key]) && (ISNULL([OLD_cancelled_date_key]) || [in_progress_date_sk] < [OLD_cancelled_date_key]) && (ISNULL([OLD_returned_date_key]) || [in_progress_date_sk] < [OLD_returned_date_key]) ? [in_progress_date_sk] : [OLD_delivery_in_progress_date_key]

ISNULL([OLD_delivered_date_key]) && 
!ISNULL([delivered_date_sk]) && 
(ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [delivered_date_sk]) && 
(ISNULL([OLD_pending_delivery_date_key]) || [delivered_date_sk] > [OLD_pending_delivery_date_key]) && 
(ISNULL([OLD_delivery_in_progress_date_key]) || [delivered_date_sk] > [OLD_delivery_in_progress_date_key]) && 
(ISNULL([OLD_cancelled_date_key]) || [delivered_date_sk] < [OLD_cancelled_date_key]) && 
(ISNULL([OLD_returned_date_key]) || [delivered_date_sk] < [OLD_returned_date_key]) 
? [delivered_date_sk] : [OLD_delivered_date_key]

ISNULL([OLD_delivered_date_key]) && !ISNULL([delivered_date_sk]) && (ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [delivered_date_sk]) && (ISNULL([OLD_pending_delivery_date_key]) || [delivered_date_sk] > [OLD_pending_delivery_date_key]) && (ISNULL([OLD_delivery_in_progress_date_key]) || [delivered_date_sk] > [OLD_delivery_in_progress_date_key]) && (ISNULL([OLD_cancelled_date_key]) || [delivered_date_sk] < [OLD_cancelled_date_key]) && (ISNULL([OLD_returned_date_key]) || [delivered_date_sk] < [OLD_returned_date_key]) ? [delivered_date_sk] : [OLD_delivered_date_key]

ISNULL([OLD_cancelled_date_key]) && 
!ISNULL([cancelled_date_sk]) && 
(ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [cancelled_date_sk]) && 
(ISNULL([OLD_pending_delivery_date_key]) || [cancelled_date_sk] > [OLD_pending_delivery_date_key]) && 
(ISNULL([OLD_delivery_in_progress_date_key]) || [cancelled_date_sk] > [OLD_delivery_in_progress_date_key]) && 
(ISNULL([OLD_delivered_date_key]) || [cancelled_date_sk] > [OLD_delivered_date_key]) && 
(ISNULL([OLD_returned_date_key]) || [cancelled_date_sk] < [OLD_returned_date_key]) 
? [cancelled_date_sk] : [OLD_cancelled_date_key]

ISNULL([OLD_cancelled_date_key]) && !ISNULL([cancelled_date_sk]) && (ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [cancelled_date_sk]) && (ISNULL([OLD_pending_delivery_date_key]) || [cancelled_date_sk] > [OLD_pending_delivery_date_key]) && (ISNULL([OLD_delivery_in_progress_date_key]) || [cancelled_date_sk] > [OLD_delivery_in_progress_date_key]) && (ISNULL([OLD_delivered_date_key]) || [cancelled_date_sk] > [OLD_delivered_date_key]) && (ISNULL([OLD_returned_date_key]) || [cancelled_date_sk] < [OLD_returned_date_key]) ? [cancelled_date_sk] : [OLD_cancelled_date_key]

ISNULL([OLD_returned_date_key]) && 
!ISNULL([returned_date_sk]) && 
(ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [returned_date_sk]) && 
(ISNULL([OLD_pending_delivery_date_key]) || [returned_date_sk] > [OLD_pending_delivery_date_key]) && 
(ISNULL([OLD_delivery_in_progress_date_key]) || [returned_date_sk] > [OLD_delivery_in_progress_date_key]) && 
(ISNULL([OLD_delivered_date_key]) || [returned_date_sk] > [OLD_delivered_date_key]) && 
(ISNULL([OLD_cancelled_date_key]) || [returned_date_sk] > [OLD_cancelled_date_key]) 
? [returned_date_sk] : [OLD_returned_date_key]

ISNULL([OLD_returned_date_key]) && !ISNULL([returned_date_sk]) && (ISNULL([OLD_order_received_date_key]) || [OLD_order_received_date_key] < [returned_date_sk]) && (ISNULL([OLD_pending_delivery_date_key]) || [returned_date_sk] > [OLD_pending_delivery_date_key]) && (ISNULL([OLD_delivery_in_progress_date_key]) || [returned_date_sk] > [OLD_delivery_in_progress_date_key]) && (ISNULL([OLD_delivered_date_key]) || [returned_date_sk] > [OLD_delivered_date_key]) && (ISNULL([OLD_cancelled_date_key]) || [returned_date_sk] > [OLD_cancelled_date_key]) ? [returned_date_sk] : [OLD_returned_date_key]
