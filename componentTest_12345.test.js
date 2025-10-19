import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title correctly', () => {
    render(<MyComponent title="Test Title" />);
    
    const titleElement = screen.getByText(/Test Title/i);
    expect(titleElement).toBeInTheDocument();
  });

  test('renders children when provided', () => {
    render(<MyComponent title="Test Title">Test Children</MyComponent>);
    
    const childElement = screen.getByText(/Test Children/i);
    expect(childElement).toBeInTheDocument();
  });

  test('does not render children when not provided', () => {
    render(<MyComponent title="Test Title" />);
    
    const childElement = screen.queryByText(/Test Children/i);
    expect(childElement).not.toBeInTheDocument();
  });

  test('has correct class name', () => {
    render(<MyComponent title="Test Title" />);
    
    const componentElement = screen.getByTestId('my-component');
    expect(componentElement).toHaveClass('my-component');
  });
});