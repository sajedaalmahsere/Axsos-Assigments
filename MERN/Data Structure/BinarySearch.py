class Node: 
    def __init__(self,value):
        self.value = value
        self.right = None
        self.left = None

class BinarySearchTree: 
    def __init__(self):
        self.root = None

    def add(self,value):
        new_node = Node(value)

        if self.root is None:
            self.root = new_node
            return

        current = self.root

        while True:
            if value < current.value:
                if current.left is None:
                    current.left = new_node 
                    return

                current = current.left

            else:
                if current.right is None:
                    current.right = new_node
                    return

                current = current.right

    def contains(self,value):
        if self.root == None:
            return False

        curr = self.root
        while curr:
            if curr.value == value:
                return True
            elif value < curr.value:
                curr = curr.left
            elif value > curr.value:
                curr = curr.right
        else:
            return False

    def min(self):
        if self.root == None:
            return None

        curr = self.root
        while curr.left:
            curr = curr.left
        return curr

    def max(self):
            if self.root == None:
                return None
    
            curr = self.root
            while curr.right:
                curr = curr.right
            return curr

    def size(self, current):
        if current == None:
            return 0
        left_size = self.size(current.left)
        right_size = self.size(current.right)
        return 1 + left_size + right_size

    def height(self, current):
        if current is None:
            return 0
        left_height = self.height(current.left)
        right_height = self.height(current.right)

        if (left_height > right_height):
            return 1 + left_height
        else:
            return 1 + right_height
        

bst = BinarySearchTree()

bst.add(10)
bst.add(5)
bst.add(15)
bst.add(3)
bst.add(7)

print(bst.contains(7))   # True
print(bst.contains(100)) # False
print(bst.size(bst.root))