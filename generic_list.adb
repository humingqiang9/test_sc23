-- Generic package body for lists in Ada
with Ada.Unchecked_Deallocation;

package body Generic_List is

    procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);

    function Create return List is
        Result : List;
    begin
        return Result;
    end Create;

    procedure Append(L : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => null);
    begin
        if L.Head = null then
            L.Head := New_Node;
        else
            declare
                Current : Node_Ptr := L.Head;
            begin
                while Current.Next /= null loop
                    Current := Current.Next;
                end loop;
                Current.Next := New_Node;
            end;
        end if;
        L.Size := L.Size + 1;
    end Append;

    function Get(L : in List; Index : in Positive) return Item_Type is
        Current : Node_Ptr := L.Head;
        Counter : Positive := 1;
    begin
        if Index > L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;

        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;

        return Current.Data;
    end Get;

    procedure Set(L : in out List; Index : in Positive; Item : in Item_Type) is
        Current : Node_Ptr := L.Head;
        Counter : Positive := 1;
    begin
        if Index > L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;

        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;

        Current.Data := Item;
    end Set;

    function Length(L : in List) return Natural is
    begin
        return L.Size;
    end Length;

    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;

    procedure Remove(L : in out List; Index : in Positive) is
        Current : Node_Ptr;
        To_Remove : Node_Ptr;
    begin
        if Index > L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;

        if Index = 1 then
            To_Remove := L.Head;
            L.Head := L.Head.Next;
        else
            Current := L.Head;
            for I in 2 .. Index - 1 loop
                Current := Current.Next;
            end loop;
            To_Remove := Current.Next;
            Current.Next := To_Remove.Next;
        end if;

        Free(To_Remove);
        L.Size := L.Size - 1;
    end Remove;

    procedure Clear(L : in out List) is
        Current : Node_Ptr := L.Head;
        To_Remove : Node_Ptr;
    begin
        while Current /= null loop
            To_Remove := Current;
            Current := Current.Next;
            Free(To_Remove);
        end loop;
        L.Head := null;
        L.Size := 0;
    end Clear;

end Generic_List;