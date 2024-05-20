import React, {useState, useEffect} from 'react';
 import {useAppDispatch, useAppSelector} from "app/config/store"
import {hasAnyAuthority} from 'app/shared/auth/private-route';

import {Translate, translate} from 'react-jhipster';
import 'bootstrap/dist/css/bootstrap.min.css'; // Import Bootstrap CSS
import {NavLink, useNavigate, useLocation, Routes, Route} from 'react-router-dom';
import {Container, Row, Col, Alert, Nav, NavItem, Collapse} from 'reactstrap';
import {AUTHORITIES} from "app/config/constants";

/* Pages imports */
import Visualizations from "app/modules/usersHome/visualizations";
import Validation from "app/modules/usersHome/validation";
import DataCollection from "app/modules/usersHome/data-collection";
import Welcome from "app/modules/usersHome/welcome";
import UserManagement from "app/modules/administration/user-management/index";
import InstitutionRoutes from "app/entities/institution/index";
import SurveysRoutes from "app/entities/survey/index";
import Password from "app/modules/account/password/password";
import Settings from "app/modules/account/settings/settings";

export const UsersHome = () => {
  const [currentRoute, setCurrentRoute] = useState('/');
  const pageLocation = useLocation();
  const showModalLogin = useAppSelector(state => state.authentication.showModalLogin);
  const [setShowModal] = useState(showModalLogin);
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const account = useAppSelector(state => state.authentication.account);

  const [isOpenInstitutions, setIsOpenInstitutions] = useState(false);
  const [isOpenSettings, setIsOpenSettings] = useState(false);
  const [isOpenForms, setIsOpenForms] = useState(false);

  const toggleInstitutions = () => setIsOpenInstitutions(!isOpenInstitutions);
  const toggleSettings = () => setIsOpenSettings(!isOpenSettings);
  const toggleForms = () => setIsOpenForms(!isOpenForms);

  const navigate = useNavigate();
  const [activeTab, setActiveTab] = useState('1');

  const toggle = tab => {
    if (activeTab !== tab) setActiveTab(tab);
  }
  const handleClose = () => {
    setShowModal(false);
    navigate('/');
  };
  const {from} = pageLocation.state || {from: {pathname: '/', search: pageLocation.search}};
  const isAdmin = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities,
    [AUTHORITIES.ADMIN, AUTHORITIES.IREX_ADMIN]));
  const isTVETAdmin = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities,
    [AUTHORITIES.TVET_ADMIN]));
  const isUser = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities,
    [AUTHORITIES.USER]));

  const handleLogout = (event) => {
    event.preventDefault();
    navigate('/logout');
  }

  return (
    <div className="container-fluid user-home">
      <Container fluid={true}>
        <Row>
          {/* Sidebar */}
          <Col md="2" className="sidebar">
            <div className="menu-label"><Translate contentKey="global.menu.platformmenu"/></div>
            <NavItem className="active">
              <NavLink to="welcome">
                <span className="icon home-icon"/>
                <img src="/content/images/icons/home-icon.svg" alt="home icon"/>
                <Translate contentKey="global.menu.home"/>
              </NavLink>
            </NavItem>
            <NavItem>
              <NavLink to="data-collection">
                <span className="icon dc-icon"/>
                <img src="/content/images/icons/data-collection-icon.svg" alt="data collection icon"/>
                <Translate contentKey="global.menu.datacollection"/>
              </NavLink>
            </NavItem>
            <NavItem>
              <NavLink to="visualizations">
                <span className="icon dv-icon"/>
                <img src="/content/images/icons/data-viz-icon.svg" alt="data visualization icon"/>
                <Translate contentKey="global.menu.datavisualization"/>
              </NavLink>
            </NavItem>
            {(isAdmin || isTVETAdmin) &&
            <NavItem>
              <NavLink to="validation">
                <span className="icon dv-icon"/>
                <img src="/content/images/icons/data-validation-icon.svg" alt="data validation icon"/>
                <Translate contentKey="global.menu.datavalidation"/>
              </NavLink>
            </NavItem>
            }
            {(isAdmin || isTVETAdmin) &&
              <NavItem>
                <NavLink to="user-management">
                  <span className="icon dc-icon"/>
                  <img src="/content/images/icons/user-management-icon.svg" alt="user icon"/>
                  <Translate contentKey="global.menu.usermanagement"/>
                </NavLink>
              </NavItem>
            }
            {(isAdmin || isTVETAdmin) &&
              // <NavItem>
              //   <NavLink to="#" onClick={toggleInstitutions}>
              //     <img src="/content/images/icons/institution-icon.svg" alt="institution icon"/>
              //     <Translate contentKey="global.menu.institutionmanagement"/>
              //   </NavLink>
              //   <Collapse isOpen={isOpenInstitutions}>
              //     <Nav vertical>
              //       <NavItem>
              //         <NavLink to="institution">
              //           <Translate contentKey="global.menu.entities.institution"/>
              //         </NavLink>
              //       </NavItem>
              //     </Nav>
              //   </Collapse>
              // </NavItem>

              <NavItem>
                <NavLink to="institution">
                  <span className="icon dc-icon"/>
                  <img src="/content/images/icons/institution-icon.svg" alt="institution icon"/>
                  <Translate contentKey="global.menu.institutionmanagement"/>
                </NavLink>
              </NavItem>
            }
            {(isAdmin || isTVETAdmin) &&
              // <NavItem>
              //   <NavLink to="#" onClick={toggleForms}>
              //     <img src="/content/images/icons/form-management-icon.svg" alt="form management icon"/>
              //     <Translate contentKey="global.menu.formmanagement"/>
              //   </NavLink>
              //   <Collapse isOpen={isOpenForms}>
              //     <Nav vertical>
              //       <NavItem>
              //         <NavLink to="survey">
              //           <Translate contentKey="global.menu.entities.survey"/>
              //         </NavLink>
              //       </NavItem>
              //     </Nav>
              //   </Collapse>
              // </NavItem>

              <NavItem>
                <NavLink to="survey">
                  <span className="icon dc-icon"/>
                  <img src="/content/images/icons/form-management-icon.svg" alt="form management icon"/>
                  <Translate contentKey="global.menu.formmanagement"/>
                </NavLink>
              </NavItem>
            }
            <NavItem>
              <NavLink to="#" onClick={toggleSettings}>
                <img src="/content/images/icons/settings-icon.svg" alt="settings icon"/>
                <Translate contentKey="global.menu.account.settings"/>
              </NavLink>
              <Collapse isOpen={isOpenSettings}>
                <NavItem>
                  <NavLink to="account">
                    <Translate contentKey="global.menu.account.main"/>
                  </NavLink>
                </NavItem>
                <NavItem>
                  <NavLink to="password">
                    <Translate contentKey="global.menu.account.password">Password</Translate>
                  </NavLink>
                </NavItem>
              </Collapse>
            </NavItem>
            <NavItem>
              <NavLink to="#" onClick={event => handleLogout(event)}>
                <span className="icon dc-icon"/>
                <Translate contentKey="global.menu.account.logout">Password</Translate>
              </NavLink>
            </NavItem>
          </Col>

          <Col md="10" className="user-content">
            {isAuthenticated && account && (
              <Routes>
                <Route path="/" element={<Welcome/>}/>
                <Route path="/welcome" element={<Welcome/>}/>
                <Route path="/visualizations" element={<Visualizations/>}/>
                <Route path="/validation" element={<Validation/>}/>
                <Route path="/data-collection" element={<DataCollection/>}/>
                <Route path="/user-management/*" element={<UserManagement/>}/>
                <Route path="/institution/*" element={<InstitutionRoutes/>}/>
                <Route path="/survey/*" element={<SurveysRoutes/>}/>
                <Route path="/account" element={<Settings/>}/>
                <Route path="/password" element={<Password/>}/>
              </Routes>
            )}
          </Col>
        </Row>
      </Container>
    </div>
  )
}
export default UsersHome;
