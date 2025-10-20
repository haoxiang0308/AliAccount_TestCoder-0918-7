import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    // Check if the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check if the description is rendered
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders different content when props change', () => {
    const newTitle = 'New Title';
    const newDescription = 'New Description';
    
    render(<SampleComponent title={newTitle} description={newDescription} />);
    
    expect(screen.getByText(newTitle)).toBeInTheDocument();
    expect(screen.getByText(newDescription)).toBeInTheDocument();
  });
});