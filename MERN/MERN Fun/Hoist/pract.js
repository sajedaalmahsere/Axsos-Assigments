// const person = {
//     firstName: "Bob",
//     lastName: "Marley",
//     email: "bob@marley.com"
// };

// const { email } = person;
// console.log(email); 

// const animals = ["horse", "dog", "fish", "cat", "bird"];
// const [firstAnimal, secondAnimal, thirdAnimal,...fifthAnimal] = animals;
// console.log(fifthAnimal);

// const password = "12345";
// // const { password } = person;
// const { password: hashedPassword } = person;
// console.log(password);       // 12345
// console.log(hashedPassword); // sekureP@ssw0rd9

// const person = {
//     firstName: "Bob",
//     email: "bob@gmail.com",
//     addresses: [
//         {
//             address: "1600 Pennsylvania Avenue",
//             city: "Washington"
//         },
//         {
//             address: "221B Baker St.",
//             city: "London"
//         }
//     ]
// };

const person = {
    firstName: 'Bob',
    lastName: 'Marley',
    email: 'bob@marley.com',
    password: '123456',
    username: 'barley'
};

const { firstName, lastName, ...attributes } = person;

