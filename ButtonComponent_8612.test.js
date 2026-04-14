import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';

// Sample React Component for testing
const Button = ({ label, onClick, disabled = false }) => {
  return (
    <button onClick={onClick} disabled={disabled}>
      {label}
    </button>
  );
};

describe('Button Component', () => {
  test('renders button with correct label', () => {
    render(<Button label="Click Me" />);
    expect(screen.getByRole('button', { name: /click me/i })).toBeInTheDocument();
  });

  test('calls onClick handler when clicked', () => {
    const handleClick = jest.fn();
    render(<Button label="Click Me" onClick={handleClick} />);
    
    fireEvent.click(screen.getByRole('button', { name: /click me/i }));
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<Button label="Click Me" disabled={true} />);
    
    expect(screen.getByRole('button', { name: /click me/i })).toBeDisabled();
  });

  test('is not disabled when disabled prop is false', () => {
    render(<Button label="Click Me" disabled={false} />);
    
    expect(screen.getByRole('button', { name: /click me/i })).not.toBeDisabled();
  });
});
