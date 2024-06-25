import React, { useState, useEffect } from 'react';
import { BrowserRouter, useLocation } from 'react-router-dom';

const RouterWrapper = ({ children }) => {
  const location = useLocation();
  const [isHome, setIsHome] = useState(location.pathname === '/');

  useEffect(() => {
    setIsHome(location.pathname === '/');
  }, [location]);

  const baseHref = document.querySelector('base').getAttribute('href').replace(/\/$/, '');

  return (
    <BrowserRouter basename={baseHref}>
      {React.cloneElement(children, {isHome})}
    </BrowserRouter>
  );
}
export default RouterWrapper;
