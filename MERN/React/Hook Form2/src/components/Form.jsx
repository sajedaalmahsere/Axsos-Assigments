import React, { useState } from 'react'

const Form = () => {
    const[firstname,setFirstname] = useState("");
    const[lastname,setLastName] = useState("");
    const[email,setEmail] = useState("");
    const[password,setPassword] = useState("");
    const[confirmpassword, setConfirmpassword] = useState("");

    const createUser = (e) => {
        e.preventDefult();
        const newUser = {
            firstname:firstname,
            lastname:lastname,
            email:email,
            password:password,
            confirmpassword:confirmpassword
        }
    }
  return (
    <>
    <form>
        <div>
            <label htmlFor="firstname">First Name:</label>
            <input type='text' onChange={(e) => setFirstname(e.target.value)} value={firstname}/>
        </div>
        <div>
            <label htmlFor="lastname">Last Name:</label>
            <input type='text' onChange={(e) => setLastName(e.target.value)} value={lastname}/>
        </div>
        <div>
            <label htmlFor="email">Email:</label>
            <input type='text' onChange={(e) => setEmail(e.target.value)} value={email}/>
        </div>
        <div>
            <label htmlFor="password">Password:</label>
            <input type='password' onChange={(e) => setPassword(e.target.value)} value={password}/>
        </div>
        <div>
            <label htmlFor="confirmpassword">Confirm Password:</label>
            <input type='password' onChange={(e) => setConfirmpassword(e.target.value)} value={confirmpassword}/>
        </div>
        <input type='submit' value='submit'/>
    </form>
    <p>Your Data here</p>
    <p>First Name:{firstname}</p>
    <p>Last Name: {lastname}</p>
    <p>Email: {email}</p>
    <p>Password: {password}</p>
    <p>Confirm Password: {confirmpassword}</p>
    </>
  )
}

export default Form
