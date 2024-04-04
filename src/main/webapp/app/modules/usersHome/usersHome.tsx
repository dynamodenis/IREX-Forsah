import React, { useState, useEffect } from 'react';
import { Navigate, useLocation, useNavigate } from 'react-router-dom';
import LoginModal from "app/modules/login/login-modal";
import {useAppDispatch, useAppSelector} from "app/config/store"

export const UsersHome = () => {
  const dispatch = useAppDispatch();
  const navigate = useNavigate();
  const pageLocation = useLocation();
  const showModalLogin = useAppSelector(state => state.authentication.showModalLogin);
  const [showModal, setShowModal] = useState(showModalLogin);
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const account = useAppSelector(state => state.authentication.account);

  const handleClose = () => {
    setShowModal(false);
    navigate('/');
  };
  const {from} = pageLocation.state || {from: {pathname: '/', search: pageLocation.search}};

  return (
    <div>
      <p>Users Home</p>
      {isAuthenticated && account && (
        <div>
          <p>User Role: {account.authorities.join(', ')}</p>
        </div>
      )}
    </div>
  )
}
export default UsersHome;
