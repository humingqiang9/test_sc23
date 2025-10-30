-- Generic package for lists in Ada
generic
    type Item_Type is private;
package Generic_List is
    
    type List is limited private;
    
    -- Create a new empty list
    function Create return List;
    
    -- Add an item to the end of the list
    procedure Append(L : in out List; Item : in Item_Type);
    
    -- Get the item at a specific index (1-based)
    function Get(L : in List; Index : in Positive) return Item_Type;
    
    -- Set the item at a specific index (1-based)
    procedure Set(L : in out List; Index : in Positive; Item : in Item_Type);
    
    -- Get the length of the list
    function Length(L : in List) return Natural;
    
    -- Check if the list is empty
    function Is_Empty(L : in List) return Boolean;
    
    -- Remove the item at a specific index
    procedure Remove(L : in out List; Index : in Positive);
    
    -- Clear all items from the list
    procedure Clear(L : in out List);
    
private
    type Node;
    type Node_Ptr is access Node;
    
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Natural := 0;
    end record;

end Generic_List;