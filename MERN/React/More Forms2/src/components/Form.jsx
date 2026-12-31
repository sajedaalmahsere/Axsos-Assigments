import React, { useState } from 'react';

const Form = (props) => {
    const [firstname, setFirstname] = useState("");
    const [firstnameError, setFirstnameError] = useState("");

    const [lastname, setLastname] = useState("");
    const [lastnameError, setLastnameError ] = useState("");

    const [email, setEmail] = useState("");
    const [emailError, setEmailError] = useState("");

    const [password, setPassword] = useState("");
    const [passwordError, setPasswordError] = useState("");

    const [confirmpassword, setConfirmPassword] = useState("");
    const [confirmpasswordError, setConfirmPasswordError] = useState("");

    const[validateError, setValidateError] = useState("")

    const createUser = (e) => {
        // we must prevent the default refresh of the browser to keep our state from being reset
        e.preventDefault();
        validate()
            
            // create a javascript object to hold all of the values
            const newUser = { firstname, lastname,email,password,confirmpassword};
            setFirstname("")
            setLastname("")
            setEmail("")
            setPassword("")
            setConfirmPassword("")

    };
    const validate =(e) => {
        if (firstname === "" && lastname === "" && email === "" && password === "" && confirmpassword === ""){
            setValidateError("The fields is empty")
        }else{
            setValidateError("")
        }
    }

    const Firstname = (e) =>{
        setFirstname(e.target.value);
        if(e.target.value.length < 2){
            setFirstnameError("this field must be at least 2 characters")
        }else{
            setFirstnameError("")
        }
    }

    const Lastname = (e) => {
        setLastname(e.target.value);
        if(e.target.value.length < 2){
            setLastnameError("this field must be at least 2 characters")
        }else{
            setLastnameError("")
        }
    }

    const Email = (e) => {
        setEmail(e.target.value);
        if(e.target.value.length < 5){
            setEmailError("this field must be at least 5 characters")
        }else{
            setEmailError("")
        }
    }

    const Password = (e) => {
        setPassword(e.target.value);
        if(e.target.value.length < 8){
            setPasswordError("this field must be at least 8 characters")
        }else{
            setPasswordError("")
        }
    }

    const ConfirmPassword = (e) => {
        setConfirmPassword(e.target.value);
        if(e.target.value !== password ){
            setConfirmPasswordError("Passwords do not match")
        }else {
        setConfirmPasswordError("");
        }
    }

    return(
        <>
        <form onSubmit={ createUser }>
            <div>
                <label>First Name: </label>
                <input type="text" value={firstname} onChange={Firstname} />
                {firstnameError ? <p>{firstnameError}</p>: ""}
            </div>
            <div>
                <label>Last Name: </label>
                <input type="text" value={lastname} onChange={Lastname} />
                {lastnameError ? <p>{lastnameError}</p> : ""}
            </div>
            <div>
                <label>Email Address: </label>
                <input type="text" value={email} onChange={Email} />
                {emailError ? <p>{emailError}</p> : ""}
            </div>
            <div>
                <label>Password: </label>
                <input type="password" value={password} onChange={Password} />
                {passwordError ? <p>{passwordError}</p> : ""}
            </div>
            <div>
                <label>Confirm Password: </label>
                <input type="password" value={confirmpassword} onChange={ ConfirmPassword} />
                {confirmpasswordError ? <p>{confirmpasswordError}</p> : ""}
            </div>
            <input type="submit" value="Create User"/>
            {validateError ? <p>{validateError}</p> : ""}
            
        </form>
        <h3>Your Data</h3>
        <p>First Name: {firstname}</p>
        <p>Last Name: {lastname}</p>
        <p>Email: {email}</p>
        <p>Password: {password}</p>
        <p>Confirm Password: {confirmpassword}</p>
        </>
        
    );
};

export default Form;