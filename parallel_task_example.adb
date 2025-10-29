with Ada.Text_IO;

procedure parallel_task_example is
   task type Printer_Task;
   
   task body Printer_Task is
      Task_Id : Integer;
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Parallel task printing message " & Integer'Image(I));
         delay 0.2; -- Small delay to allow interleaving of output
      end loop;
   end Printer_Task;
   
   -- Declare three instances of the task
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Ada.Text_IO.Put_Line("Main program started");
   Ada.Text_IO.Put_Line("Creating three parallel tasks...");
   
   -- The tasks run concurrently until completion
   Ada.Text_IO.Put_Line("Main program ending");
end parallel_task_example;