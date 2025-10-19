import React from 'react';

const MyComponent = ({ title, children }) => {
  return (
    <div className="my-component" data-testid="my-component">
      <h1>{title}</h1>
      {children && <p>{children}</p>}
    </div>
  );
};

export default MyComponent;