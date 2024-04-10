import React, { useState, useEffect } from 'react';
import { Navigate, useLocation, useNavigate } from 'react-router-dom';
import {useAppDispatch, useAppSelector} from "app/config/store"
import {getUserSurveys, userHomeSlice } from "./user-home.reducer";
import Survey from "./types"
import 'bootstrap/dist/css/bootstrap.min.css'; // Import Bootstrap CSS

export const UsersHome = () => {
  const dispatch = useAppDispatch();
  const navigate = useNavigate();
  const pageLocation = useLocation();
  const showModalLogin = useAppSelector(state => state.authentication.showModalLogin);
  const [showModal, setShowModal] = useState(showModalLogin);
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const account = useAppSelector(state => state.authentication.account);

  useEffect(() => {
    if (account && account.login) {
      dispatch(getUserSurveys(account.login));
    }
  }, [account]);

  const handleClose = () => {
    setShowModal(false);
    navigate('/');
  };
  const {from} = pageLocation.state || {from: {pathname: '/', search: pageLocation.search}};
  const userSurveys = useAppSelector(state => state.userHomeSlice.surveys);

  // Group surveys by institution
  const surveysByInstitution = userSurveys.reduce((acc, surveyGroup: Survey[]) => {
    surveyGroup.forEach(survey => {
      const { institutionName } = survey;
      if (!acc[institutionName]) {
        acc[institutionName] = [];
      }
      acc[institutionName].push(survey);
    });
    return acc;
  }, {} as { [key: string]: Survey[] });

  return (
    <div className="container">
      <h1 className="my-3">Users Home</h1>
      {isAuthenticated && account && (
        <div>
          <p className="lead">User Role: {account.authorities.join(', ')}</p>
          {Object.entries(surveysByInstitution).map(([institution, surveys]) => (
            <div key={institution} className="card my-3">
              <div className="card-header">
                <h3>Institution: {institution}</h3>
              </div>
              <div className="card-body">
                {(surveys as Survey[]).map((survey) => (
                  <div key={`${survey.institutionName}-${survey.surveyName}`} className="row mb-3">
                    <div className="col">
                      <h4>
                        <a href={`${survey.link}?locator=${survey.locatorId}`} target="_blank" rel="noopener noreferrer">
                          Survey name: {survey.surveyName}
                        </a>
                      </h4>
                    </div>
                    <div className="col">
                      <p>Status: {survey.status}</p>
                    </div>
                    <div className="col">
                      <p>Comment: {survey.comment}</p>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  )
}
export default UsersHome;
