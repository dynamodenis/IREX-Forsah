import React, {useState, useEffect} from 'react';
import {Navigate, useLocation, useNavigate} from 'react-router-dom';
import {useAppDispatch, useAppSelector} from "app/config/store"
import {getUserSurveys, userHomeSlice} from "./user-home.reducer";
import Survey from "./types"
import {Translate, translate} from 'react-jhipster';
import 'bootstrap/dist/css/bootstrap.min.css'; // Import Bootstrap CSS
import { Container, Row, Col, Alert, Nav, NavItem, NavLink } from 'reactstrap';

export const UsersHome = () => {
  const dispatch = useAppDispatch();
  const navigate = useNavigate();
  const pageLocation = useLocation();
  const showModalLogin = useAppSelector(state => state.authentication.showModalLogin);
  const [showModal, setShowModal] = useState(showModalLogin);
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const account = useAppSelector(state => state.authentication.account);

  const [activeTab, setActiveTab] = useState('1');

  const toggle = tab => {
    if (activeTab !== tab) setActiveTab(tab);
  };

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
      const {institutionName} = survey;
      if (!acc[institutionName]) {
        acc[institutionName] = [];
      }
      acc[institutionName].push(survey);
    });
    return acc;
  }, {} as { [key: string]: Survey[] });

  return (
    <div className="container-fluid user-home">

    <Container fluid={true}>
      <Row>
        {/* Sidebar */}
        <Col md="3" className="sidebar">
          <div className="menu-label"><Translate contentKey="global.menu.platformmenu"/></div>
          <Nav vertical>
            <NavItem className="active">
              <NavLink href="#"><span className="icon home-icon"/>
              <img src="/content/images/icons/home-icon.svg" alt="home icon" />
              <Translate contentKey="global.menu.home"/></NavLink>
            </NavItem>
            <NavItem>
              <NavLink href="#"><span className="icon dv-icon"/>
              <img src="/content/images/icons/data-viz-icon.svg" alt="data visualization icon" />
              <Translate contentKey="global.menu.datavisualization"/></NavLink>
            </NavItem>
            <NavItem>
              <NavLink href="#"><span className="icon dc-icon"/>
              <img src="/content/images/icons/data-collection-icon.svg" alt="data collection icon" />
              <Translate contentKey="global.menu.datacollection"/></NavLink>
            </NavItem>
            <NavItem>
              <NavLink href="#"><span className="icon dc-icon"/>
              <img src="/content/images/icons/user-management-icon.svg" alt="user icon" />
              <Translate contentKey="global.menu.usermanagement"/></NavLink>
            </NavItem>
              <NavItem>
              <NavLink href="#">
              <img src="/content/images/icons/institution-icon.svg" alt="institution icon" />
              <Translate contentKey="global.menu.institutionmanagement"/></NavLink>
            </NavItem>
            <NavItem>
              <NavLink href="#"><span className="icon fm-icon"/>
              <img src="/content/images/icons/form-management-icon.svg" alt="form management icon" />
              <Translate contentKey="global.menu.formmanagement"/></NavLink>
            </NavItem>
            <NavItem>
              <NavLink href="#">
              <img src="/content/images/icons/settings-icon.svg" alt="settings icon" />
              <Translate contentKey="global.menu.account.settings"/></NavLink>
            </NavItem>
          </Nav>
        </Col>

        <Col md="9" className="user-content">
          <h1><Translate contentKey="home.greeting"/></h1>


          {isAuthenticated && account && (
            <div>
              <Row className="banner">
                <p><span ><Translate contentKey="main.welcome"  interpolate={{login: account.login}}>Welcome !
                  Below are the survey forms assigned to you.
                  Forms marked as 'pending' are awaiting your input. Remember, when you complete a form, its status will change to
                  'answered'.
                  When you fill out the "Step 1" form of a section, the information submitted will be automatically retrieved
                  and populated into the corresponding "Step 2" form of the same section.
                  This means that you don't need to re-enter the same information when progressing to the next step</Translate></span></p>
              </Row>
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



        </Col>
      </Row>
    </Container>


    </div>
  )
}
export default UsersHome;
