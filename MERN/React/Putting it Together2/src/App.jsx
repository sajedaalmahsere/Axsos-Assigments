import PersonCard from "./components/PersonCard"


function App() {
  

  return (
    <>
      <PersonCard firstName ="Doe" lastName="Jane" age={45} color="Black"/>
      <PersonCard firstName ="Smith" lastName="John" age={88} color="Brown"/>
    </>
  )
}

export default App
