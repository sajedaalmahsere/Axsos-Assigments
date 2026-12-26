import './App.css';
import PersonCard from './components/PersonCard';

function App() {
  return (
    <div className="App">
      <PersonCard firstName="Jane" lastName="Doe" age={45} color="Black" />
      <PersonCard firstName="John" lastName="Smith" age={88} color="Brown" />
      <PersonCard firstName="Maya" lastName="Haddad" age={29} color="Red" />
      <PersonCard firstName="Omar" lastName="Rivera" age={62} color="Gray" />
    </div>
  );
}

export default App;