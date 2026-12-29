import { useState } from 'react';

const PersonCard = (props) => {
    const { firstName, lastName, age: initialAge, color } = props;
    const [age, setAge] = useState(initialAge)

    const handleAge = () => {
        setAge(age + 1)
    }
    
    return (
    <div>
        <h1>{firstName} {lastName} </h1>
        <p>Age: {age}</p>
        <p>Hair Color: {color}</p>
        <button onClick={handleAge}>
            Birthday Button of {firstName} {lastName}
        </button>
    </div>
    );
}

export default PersonCard;