import { useState, useRef } from 'react';

export default function Player() {
  const [enteredPlayername, setEnteredPlayername] = useState('');
  // const [submitted, setSubmitted] = useState(false);
  const playerName = useRef('');

  function handleChange(event){
    // setSubmitted(false)
    // setEnteredPlayername(playerName.current.value)
  }

  function handleClick(event){
    // setSubmitted(true)
    setEnteredPlayername(playerName.current.value)
    playerName.current.value = ''
  }

  return (
    <section id="player">
      <h2>Welcome { enteredPlayername ? enteredPlayername :  ' unknown entity' }</h2>
      <p>
        <input ref={playerName} type="text"/>
        <button onClick={handleClick}>Set Name</button>
      </p>
    </section>
  );
}
