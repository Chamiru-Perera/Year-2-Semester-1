CREATE PROCEDURE SetCompleteServiceBooking
    @BookingID INT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM ServiceBooking WHERE BookingID = @BookingID AND Status = 'Awaiting Pickup')
    BEGIN
        UPDATE ServiceBooking
        SET Status = 'Completed'
        WHERE BookingID = @BookingID;
        PRINT 'Service booking marked as Completed..';
        SELECT * FROM ServiceBooking WHERE BookingID = @BookingID;
    END
    ELSE
    BEGIN
        PRINT 'Booking not found or not in Awaiting Pickup status.';
    END
END;

EXEC SetCompleteServiceBooking @BookingID = 10;
