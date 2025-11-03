import React from 'react';

const GreetingComponent = ({ name, greeting = "Hello" }) => {
  return (
    <div className="greeting-container">
      <h1>{greeting}, {name}!</h1>
      <p>Welcome to our application.</p>
    </div>
  );
};

export default GreetingComponent;