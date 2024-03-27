import React, { useState, useEffect } from 'react';
import { Navigate, useLocation, useNavigate } from 'react-router-dom';


export const usersHome = () => {
  const navigate = useNavigate();
  const pageLocation = useLocation();
  const { from } = pageLocation.state || { from: { pathname: '/', search: pageLocation.search } };
  return <Navigate to={from} replace />;
}

export default usersHome;
