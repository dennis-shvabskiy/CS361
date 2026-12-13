map;

fun f(x) = if x = 0 then 1 else 5;
map f [1,2,4];

map f;

datatype 'a BinaryTree = btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

btempty;

val t1 = bt(1, btempty, btempty);

val t2 = bt(2, bt(3, btempty, btempty), bt(4, btempty, btempty));