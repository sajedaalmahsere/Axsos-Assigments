const shoppingCart = [
    { name: "Laptop Stand", price: 25, quantity: 2 },
    { name: "Wireless Mouse", price: 18, quantity: 1 },
    { name: "USB-C Cable", price: 9.5, quantity: 3 }
];

const emptyCart = [];

const itemNames = shoppingCart.map((value) => value.name);
console.log(itemNames);

const itemObject = shoppingCart.map((value) =>{
    return {
        name : value.name,
        price: value.price * value.quantity
    }
} )
console.log(itemObject);

const quantityGreater = shoppingCart.filter((value) => value.quantity > 1);
console.log(quantityGreater);

const lessCost = shoppingCart.filter((value) => value.price <20).map((value) => value.name);
console.log(lessCost);

console.log(shoppingCart);

// map() : I want something different from every item.
// filter() : I want fewer items based on a condition.