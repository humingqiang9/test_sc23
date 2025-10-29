with Ada.Text_IO;

procedure Parallel_Message_Printer is
   task type Message_Task;
   
   task body Message_Task is
   begin
      for I in 1..3 loop
         Ada.Text_IO.Put_Line("Parallel task printing message " & Integer'Image(I));
         delay 0.1; -- Small delay to demonstrate parallel execution
      end loop;
   end Message_Task;
   
   -- Create multiple tasks to run in parallel
   First_Task  : Message_Task;
   Second_Task : Message_Task;
   Third_Task  : Message_Task;

begin
   Ada.Text_IO.Put_Line("Main program started");
   Ada.Text_IO.Put_Line("All tasks are running in parallel...");
   
   -- The main program waits for all tasks to complete before ending
   Ada.Text_IO.Put_Line("Main program ending");
end Parallel_Message_Printer;