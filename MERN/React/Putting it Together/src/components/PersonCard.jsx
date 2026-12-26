import { useState } from "react";

const PersonCard = (props) => {
    const { firstName, lastName, color } = props;
    const [age, setAge] = useState(props.age);

    const handleClick = () => {
        setAge((prevAge) => prevAge + 1);
    };

    return (
        <div>
            <h1>{firstName} {lastName}</h1>
            <p>Age: {age}</p>
            <p>Hair Color: {color}</p>
            <button onClick={handleClick}>
                Birthday Button for {firstName} {lastName}
            </button>
        </div>
    );
};

export default PersonCard;