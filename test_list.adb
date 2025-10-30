-- Test program for the generic list package
with Generic_List;
with Ada.Text_IO; use Ada.Text_IO;

procedure Test_List is
    package Integer_Lists is new Generic_List(Integer);
    use Integer_Lists;
    
    My_List : List := Create;
begin
    Put_Line("Testing Generic List Package");
    
    -- Test appending items
    Append(My_List, 10);
    Append(My_List, 20);
    Append(My_List, 30);
    
    Put_Line("List length: " & Natural'Image(Length(My_List)));
    
    -- Test getting items
    for I in 1..Length(My_List) loop
        Put_Line("Item at index" & Positive'Image(I) & ": " & Integer'Image(Get(My_List, I)));
    end loop;
    
    -- Test setting an item
    Set(My_List, 2, 25);
    Put_Line("After setting index 2 to 25:");
    Put_Line("Item at index 2: " & Integer'Image(Get(My_List, 2)));
    
    -- Test removing an item
    Remove(My_List, 1);
    Put_Line("After removing item at index 1:");
    Put_Line("List length: " & Natural'Image(Length(My_List)));
    
    for I in 1..Length(My_List) loop
        Put_Line("Item at index" & Positive'Image(I) & ": " & Integer'Image(Get(My_List, I)));
    end loop;
    
    -- Test clearing the list
    Clear(My_List);
    Put_Line("After clearing the list, is empty: " & Boolean'Image(Is_Empty(My_List)));
    
    Put_Line("Test completed successfully!");
end Test_List;