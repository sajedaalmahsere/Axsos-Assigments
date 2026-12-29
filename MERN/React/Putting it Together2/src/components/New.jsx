import React, { useState } from 'react'

function sum(num1, num2) {
    return num1 + num2
}

sum(1, 2)


function New(props) {
    const {name:saj} = props
    const[name, setName] = useState(true)

    const handleName = () => {
        setName(!name)
    }
  return (
    <div>
      <h1>{name ? "Sajeda" : "Manar"}</h1>
      <button onClick={handleName} >click</button>
    </div>
  )
}

export default New
