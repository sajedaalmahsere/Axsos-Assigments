import './App.css';
import PersonCard from "./components/PersonCard"
import New from './components/new';

function App() {

  return (
    <div className="App">
      <PersonCard firstName="Jane" lastName="Doe" age={45} color="Black" />
      <PersonCard firstName="John" lastName="Smith" age={88} color="Brown" />
      <New/>
    </div>
  );
}

export default App;
