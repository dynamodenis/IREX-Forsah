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
    <div className="container user-home">
      <h1 className="pt-5 pb-2">Welcome!</h1>
      {isAuthenticated && account && (
        <div>
          <p className="lead py-2 px-3 rounded"><span className="role-label">Your user role is:</span> {account.authorities.join(', ')  }</p>
          {Object.entries(surveysByInstitution).map(([institution, surveys]) => (
            <div key={institution} className="card survey-card my-3 mb-5">
              <div className="card-header">
                <h3 className="pt-2">Institution: {institution}</h3>
              </div>
              <div className="card-body pb-1 pt-4 border-0">
                {(surveys as Survey[]).map((survey) => (
                  <div key={`${survey.institutionName}-${survey.surveyName}`} className="row mb-3">
                    <div className="col">
                      <h5>
                      <span className="survey-label">Survey name: </span>
                        <a href={`${survey.link}`} target="_blank" rel="noopener noreferrer">
                         {survey.surveyName}
                        </a>
                      </h5>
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
