import { useState, useEffect } from 'react';

const Pokemon = () => {

    // Store the Pokemon data
    const [pokemon, setPokemon] = useState([]);
    // Fetch Pokemon from API
    const getPokemon = async() => {
        try{
            // 1. Send API request
            const response = await fetch("https://pokeapi.co/api/v2/pokemon");

            // 2. Check if the response is successful
            if(!response.ok){
                throw new Error("API request failed");
            }

            // 3. Convert response to JSON
            const data  = await response.json()

            // Store the results in state
            setPokemon(data.results);

        } catch(error){
            // 5. Handle errors
            console.log(error)
        }
    }


    return (
        <div>
            <button onClick={getPokemon}>Pekemon</button>
            <ul>{pokemon.map((p,index) => (
                <li key={index}>{p.name}</li>
            ))}</ul>
        </div>
    )
}

export default Pokemon

//async: Declares a function that works asynchronously and returns a Promise.
