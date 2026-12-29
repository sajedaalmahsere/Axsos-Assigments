import { useState } from 'react';


const BoxForm = (props) => {
    const [color, setColor] = useState("");

    const handleSubmit = (e) => {
        e.preventDefault();
        setColor("")

    };

    return (
        <form onSubmit={ handleSubmit }>
            <label htmlFor="color">Color </label>
            <input id="color" type="text" onChange={ (e) => setColor(e.target.value) } value={ color }/>
             <div style={{backgroundColor: color, wi}}>
                
             </div>
            <input type="submit" value="Add" />
        </form>
    );
};

export default BoxForm;