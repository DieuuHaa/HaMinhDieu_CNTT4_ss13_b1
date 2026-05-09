use rikkeiClinicDB;
-- A 
-- câu lệnh tái hiện lỗi 
update Appointments
set appointment_date = '2025-01-01 08:00:00'
where appointment_id = 104;
-- sự khác biệt OLD.appointment_date và NEW.appointment_date
	-- OLD.appointment_date là gtri cũ trước khi update 
    -- NEW.appointment_date là giá trị mới sau khi update
-- đoạn mã ko chặn đc lỗi vì nó đang ktra lỗi cũ thay vì ktra lỗi mới 
-- B
drop trigger PreventPastAppointments;
delimiter //
create trigger PreventPastAppointments
before update on Appointments
for each row 
begin
    if new.appointment_date < now() then
        signal sqlstate '45000'
        set message_text = 'Khong duoc doi lich kham ve qua khu';
    end if;
end //
delimiter ;