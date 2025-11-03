import React, { useState } from 'react';

const CounterComponent = () => {
  const [count, setCount] = useState(0);

  const increment = () => {
    setCount(count + 1);
  };

  const decrement = () => {
    setCount(count - 1);
  };

  const reset = () => {
    setCount(0);
  };

  return (
    <div style={{ padding: '20px', textAlign: 'center' }}>
      <h2>Contador: {count}</h2>
      <div>
        <button onClick={increment} style={{ margin: '5px', padding: '10px' }}>
          Incrementar
        </button>
        <button onClick={decrement} style={{ margin: '5px', padding: '10px' }}>
          Decrementar
        </button>
        <button onClick={reset} style={{ margin: '5px', padding: '10px' }}>
          Resetar
        </button>
      </div>
    </div>
  );
};

export default CounterComponent;