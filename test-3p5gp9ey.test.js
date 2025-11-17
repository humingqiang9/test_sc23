import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    // Check if title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check if description is rendered
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders different content with different props', () => {
    const { rerender } = render(<SampleComponent title="First Title" description="First Description" />);
    
    expect(screen.getByText('First Title')).toBeInTheDocument();
    expect(screen.getByText('First Description')).toBeInTheDocument();
    
    rerender(<SampleComponent title="Second Title" description="Second Description" />);
    
    expect(screen.getByText('Second Title')).toBeInTheDocument();
    expect(screen.getByText('Second Description')).toBeInTheDocument();
  });

  test('matches snapshot', () => {
    const { asFragment } = render(<SampleComponent title="Snapshot Title" description="Snapshot Description" />);
    expect(asFragment()).toMatchSnapshot();
  });
});