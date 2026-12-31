import { useState } from 'react';

const Input = () => {
    const [input, setInput] = useState("")
    const [val, setVal] = useState("")
    
    const createInput = (e) => {
        e.preventDefault();
        setVal(input);
    
    };

  return (
    <>
    <form onSubmit={createInput}>
        <label htmlFor='input'>Input: </label>
        <input type="text" value={input} onChange={(e) => setInput(e.target.value)}/>
        <input type="submit" value="Submit"/>
    </form>
    <p>{val}</p>
    </>
  )
}

export default Input
