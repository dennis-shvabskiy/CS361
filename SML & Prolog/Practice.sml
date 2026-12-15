(* Practice examples based on Slides.sml.
   Load in Standard ML of New Jersey with: use "Practice.sml"; *)

(* Basic values, booleans, and arithmetic *)
3;
3 + 2;
not true;
true andalso false;

val three = 3;
val five = three + 2;
three + five;

fun double (x : int) = 2 * x;
double 12;

fun max3 (x : int, y : int, z : int) =
    if x >= y andalso x >= z then x
    else if y >= z then y else z;
max3 (3, 9, 2);

(* Recursive functions *)
fun factorial 0 = 1
  | factorial n = n * factorial (n - 1);
factorial 5;

fun gcd (m : int, n : int) =
    if m = n then m
    else if m > n then gcd (m - n, n)
    else gcd (m, n - m);
gcd (12, 30);

(* Tuples and tuple selection *)
val point = (4, 7);
val mixed = (4, (5.0, 6));
#1 point;
#2 (#2 mixed);

(* Lists, cons, equality, and list operations *)
val numbers = [1, 2, 3, 4];
val nested = [[1, 2], [3], [4, 5]];
hd numbers;
tl numbers;
5 :: numbers;
[1, 2, 3] = 1 :: [2, 3];

fun concat (xs, ys) =
    if xs = [] then ys
    else hd xs :: concat (tl xs, ys);
concat ([1, 2], [3, 4]);

fun listLength xs =
    if xs = [] then 0
    else 1 + listLength (tl xs);
listLength ["red", "green", "blue"];

fun doubleAll xs =
    if xs = [] then []
    else (2 * hd xs) :: doubleAll (tl xs);
doubleAll [1, 3, 5];

fun reverse xs =
    if xs = [] then []
    else reverse (tl xs) @ [hd xs];
reverse [1, 2, 3];

(* Pattern matching and higher order functions *)
fun fact 0 = 1
  | fact n = n * fact (n - 1);

fun applyEach (f, xs) =
    case xs of
        [] => []
      | x :: rest => f x :: applyEach (f, rest);

fun square (x : int) = x * x;
applyEach (square, [2, 3, 4]);
applyEach (double, [1, 3, 5]);
map square [2, 3, 4];

(* A natural number datatype and recursive operations *)
datatype Nat = Zero | Suc of Nat;

fun natPlus n Zero = n
  | natPlus n (Suc p) = Suc (natPlus n p);

fun natToInt Zero = 0
  | natToInt (Suc n) = 1 + natToInt n;

fun intToNat 0 = Zero
  | intToNat n = Suc (intToNat (n - 1));

natToInt (natPlus (intToNat 2) (intToNat 3));

(* Binary trees, tree traversal, and lookup *)
datatype 'a BinaryTree = Empty | Node of 'a * 'a BinaryTree * 'a BinaryTree;

fun treeLabel Empty = NONE
  | treeLabel (Node (value, _, _)) = SOME value;

fun inorder Empty = []
  | inorder (Node (value, left, right)) =
        inorder left @ [value] @ inorder right;

fun preorder Empty = []
  | preorder (Node (value, left, right)) =
        value :: (preorder left @ preorder right);

fun postorder Empty = []
  | postorder (Node (value, left, right)) =
        postorder left @ postorder right @ [value];

fun lookup (Empty, _) = false
  | lookup (Node (value : int, left, right), target) =
        if target = value then true
        else if target < value then lookup (left, target)
        else lookup (right, target);

val sampleTree =
    Node (4,
          Node (2, Node (1, Empty, Empty), Node (3, Empty, Empty)),
          Node (6, Node (5, Empty, Empty), Node (7, Empty, Empty)));

treeLabel sampleTree;
lookup (sampleTree, 5);
lookup (sampleTree, 9);
inorder sampleTree;
preorder sampleTree;
postorder sampleTree;
