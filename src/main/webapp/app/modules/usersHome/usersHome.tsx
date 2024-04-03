import React, { useState, useEffect } from 'react';
import { Navigate, useLocation, useNavigate } from 'react-router-dom';
import {authenticate, login} from "app/shared/reducers/authentication";
import LoginModal from "app/modules/login/login-modal";
import {useAppDispatch, useAppSelector} from "app/config/store";
import {hasAnyAuthority} from "app/shared/auth/private-route";
import {AUTHORITIES} from "app/config/constants";
import { Row, Col, Alert, Button, Form, Modal, ModalHeader, ModalBody, ModalFooter } from 'reactstrap';
import { Translate, translate, ValidatedField } from 'react-jhipster';


export const UsersHome = () => {
  const dispatch = useAppDispatch();
  const navigate = useNavigate();
  const pageLocation = useLocation();
  const showModalLogin = useAppSelector(state => state.authentication.showModalLogin);
  const [showModal, setShowModal] = useState(showModalLogin);
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const userAuthorities = useAppSelector(state => state.authentication.account.authorities);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const isAdmin = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities, [AUTHORITIES.ADMIN]));
  const isATvetAdmin = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities, [AUTHORITIES.TVET_ADMIN]));
  const account = useAppSelector(state => state.authentication.account);
  const handleClose = () => {
    setShowModal(false);
    navigate('/');
  };
  const handleLogin = (username: string, password: string, rememberMe = false) => dispatch(login(username, password, rememberMe));
  const {from} = pageLocation.state || {from: {pathname: '/', search: pageLocation.search}};
  if (isAuthenticated) {
    return <div>user autenthicated</div>
  } else {
    return <LoginModal showModal={showModal} handleLogin={handleLogin} handleClose={handleClose}
                       loginError={loginError}/>;

  }
}
export default UsersHome;
