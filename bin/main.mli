type 'a btree = Leaf | Node of 'a * 'a btree * 'a btree
val my_tree : int btree
val tree_size : 'a btree -> int
val tree_sum : int btree -> int
val insert_nodes : 'a btree -> 'a list -> 'a btree
val insert_node : 'a btree -> 'a -> 'a btree
val has_node : 'a btree -> 'a -> bool
