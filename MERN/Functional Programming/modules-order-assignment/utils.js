export function calculateOrderTotal(items) {
    let total = 0;

    for (const item of items) {
        total += item.price * item.quantity;
    }

    return total;
}

//My program is split into three modules. 
// data.js shares the order object with a default export, 
// and utils.js shares calculateOrderTotal with a named export. 
// In index.js, I import the order without braces because it is a default export, and the function with braces because it is a named export. 
// Both are local imports, so their paths start with ./. 
// I also import the dayjs package by name and use it to format the order date.