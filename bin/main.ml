type 'a btree =
  | Leaf
  | Node of 'a * 'a btree * 'a btree

let my_tree =
  Node (6,
        Node (3, Leaf, Leaf),
        Node (6, Node (9, Leaf, Leaf), Leaf)
  )

let rec tree_size tree =
  match tree with
  | Leaf -> 0
  | Node (v, l, r) -> 1 + tree_size l + tree_size r

let rec tree_sum tree =
  match tree with
  | Leaf -> 0
  | Node (v, l, r) -> v + tree_sum l + tree_sum r

let rec insert_nodes tree nodes =
  match nodes with
  | [] -> tree
  | x :: t -> insert_nodes (insert_node tree x) t

and insert_node tree node =
  match tree with
  | Leaf -> Node (node, Leaf, Leaf)
  | Node (v, l, r) -> 
    if v > node then 
      Node (v, insert_node l node, r) 
    else 
      Node (v, l, insert_node r node)

let rec has_node tree node =
  match tree with
  | Leaf -> false 
  | Node (v, l, r) ->
    if v = node then true
    else 
      if node < v then has_node l node
      else has_node r node

let () = (
  let new_tree = insert_nodes my_tree [6;7;2;1;2;4;3;9;5] in
  print_endline (string_of_int (tree_size new_tree));
  print_endline (string_of_int (tree_sum new_tree));
  print_endline (string_of_bool (has_node new_tree 5))
)