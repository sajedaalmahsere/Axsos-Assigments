import React from "react";
import {Routes, Route} from "react-router";
function App() {
  return (
    <div>
      <Routes>
        <Route path="/home" element={<Home/>}/>
      </Routes>
    </div>
  )
}

export default App
