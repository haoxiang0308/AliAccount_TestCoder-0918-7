import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders with empty props gracefully', () => {
    render(<SampleComponent title="" description="" />);
    
    expect(screen.getByText('')).toBeInTheDocument();
  });

  test('applies correct class name to container', () => {
    const { container } = render(<SampleComponent title="Test" description="Desc" />);
    
    expect(container.firstChild).toHaveClass('sample-component');
  });
});