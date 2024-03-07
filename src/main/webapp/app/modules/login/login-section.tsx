import React, { useState, useEffect } from 'react';
import { Navigate, useLocation, useNavigate } from 'react-router-dom';

import { useAppDispatch, useAppSelector } from 'app/config/store';
import { login } from 'app/shared/reducers/authentication';
import LoginForm from './login-form';

export const LoginSection = () => {
  const dispatch = useAppDispatch();
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const navigate = useNavigate();
  const pageLocation = useLocation();


  const handleLogin = (username: string, password: string, rememberMe = false) => dispatch(login(username, password, rememberMe));


  const { from } = pageLocation.state || { from: { pathname: '/', search: pageLocation.search } };
  if (isAuthenticated) {
    return <Navigate to={from} replace />;
  }
  return (
    <div id="login-section">
      <LoginForm handleLogin={handleLogin} loginError={false}/>
    </div>
  );
};

export default LoginSection;
