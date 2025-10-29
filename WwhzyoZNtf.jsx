import { useState } from 'react';

/**
 * A custom React hook that manages a counter state
 * @param {number} initialValue - The initial value for the counter (default: 0)
 * @returns {object} An object containing the counter value, increment, decrement, and reset functions
 */
export const useCounter = (initialValue = 0) => {
  const [count, setCount] = useState(initialValue);

  const increment = () => {
    setCount(prevCount => prevCount + 1);
  };

  const decrement = () => {
    setCount(prevCount => prevCount - 1);
  };

  const reset = () => {
    setCount(initialValue);
  };

  return {
    count,
    increment,
    decrement,
    reset
  };
};

/**
 * A custom React hook that manages a toggle state
 * @param {boolean} initialValue - The initial value for the toggle (default: false)
 * @returns {object} An object containing the toggle value and toggle function
 */
export const useToggle = (initialValue = false) => {
  const [isToggled, setIsToggled] = useState(initialValue);

  const toggle = () => {
    setIsToggled(prev => !prev);
  };

  const on = () => {
    setIsToggled(true);
  };

  const off = () => {
    setIsToggled(false);
  };

  return {
    isToggled,
    toggle,
    on,
    off
  };
};

/**
 * A custom React hook that manages form input state
 * @param {string|object} initialValue - The initial value for the input
 * @returns {object} An object containing the value, setValue function, and reset function
 */
export const useFormInput = (initialValue = '') => {
  const [value, setValue] = useState(initialValue);

  const handleChange = (e) => {
    setValue(e.target.value);
  };

  const reset = () => {
    setValue(initialValue);
  };

  return {
    value,
    onChange: handleChange,
    setValue,
    reset
  };
};