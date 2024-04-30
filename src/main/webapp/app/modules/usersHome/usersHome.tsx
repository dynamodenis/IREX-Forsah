import React, {useState, useEffect} from 'react';
import {Navigate, useLocation, useNavigate} from 'react-router-dom';
import {useAppDispatch, useAppSelector} from "app/config/store"
import { hasAnyAuthority } from 'app/shared/auth/private-route';

import {Translate, translate} from 'react-jhipster';
import 'bootstrap/dist/css/bootstrap.min.css'; // Import Bootstrap CSS
import { Container, Row, Col, Alert, Nav, NavItem, NavLink, Collapse } from 'reactstrap';
import {AUTHORITIES} from "app/config/constants";
import Visualizations from "app/modules/usersHome/visualizations";
import Validation from "app/modules/usersHome/validation";
import DataCollection from "app/modules/usersHome/data-visualization";
import Welcome from "app/modules/usersHome/welcome";
import UserManagement from "app/modules/administration/user-management";
import Institutions from  "app/entities/institution/institution";
import Surveys from "app/entities/survey/survey";
import Password from "app/modules/account/password/password";
import Settings from "app/modules/account/settings/settings";
import Logout from "app/modules/login/logout";

export const UsersHome = () => {
  const [currentRoute, setCurrentRoute] = useState('/');
  const pageLocation = useLocation();
  const showModalLogin = useAppSelector(state => state.authentication.showModalLogin);
  const [showModal, setShowModal] = useState(showModalLogin);
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const account = useAppSelector(state => state.authentication.account);

  const [isOpenInstitutions, setIsOpenInstitutions] = useState(false);
  const [isOpenSettings, setIsOpenSettings] = useState(false);

  const toggleInstitutions = () => setIsOpenInstitutions(!isOpenInstitutions);
  const toggleSettings = () => setIsOpenSettings(!isOpenSettings);

  const navigate = (route: React.SetStateAction<string>) => {
    setCurrentRoute(route);
  };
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

  return (
    <div className="container-fluid user-home">
    <Container fluid={true}>
      <Row>
        {/* Sidebar */}
        <Col md="3" className="sidebar">
          <div className="menu-label"><Translate contentKey="global.menu.platformmenu"/></div>
          <Nav vertical>
            <NavItem className="active">
              <NavLink href="#" onClick={() => navigate('/welcome')}><span className="icon home-icon"/>
              <img src="/content/images/icons/home-icon.svg" alt="home icon" />
              <Translate contentKey="global.menu.home"/></NavLink>
            </NavItem>
            {isUser &&
            <NavItem>
              <NavLink href="#" onClick={() => navigate('/data-collection')}><span className="icon dc-icon"/>
                <img src="/content/images/icons/data-collection-icon.svg" alt="data collection icon" />
                <Translate contentKey="global.menu.datacollection"/></NavLink>
            </NavItem>
            }
            <NavItem>
              <NavLink href="#" onClick={() => navigate('/visualizations')}><span className="icon dv-icon"/>
              <img src="/content/images/icons/data-viz-icon.svg" alt="data visualization icon" />
              <Translate contentKey="global.menu.datavisualization"/></NavLink>
            </NavItem>
            {(isTVETAdmin || isAdmin) &&
            <NavItem>
              <NavLink href="#" onClick={() => navigate('/validation')}><span className="icon dv-icon"/>
                <img src="/content/images/icons/data-viz-icon.svg" alt="data visualization icon" />
                <Translate contentKey="global.menu.datavalidation"/></NavLink>
            </NavItem>
            }
            { (isAdmin || isTVETAdmin) &&
            <NavItem>
              <NavLink href="#" onClick={() => navigate('/user-management')}><span className="icon dc-icon"/>
              <img src="/content/images/icons/user-management-icon.svg" alt="user icon" />
              <Translate contentKey="global.menu.usermanagement"/></NavLink>
            </NavItem>
            }
            { (isTVETAdmin || isAdmin) &&
              <NavItem>
                <NavLink href="#" onClick={toggleInstitutions}>
                  <img src="/content/images/icons/institution-icon.svg" alt="institution icon" />
                  <Translate contentKey="global.menu.institutionmanagement"/>
                </NavLink>
                <Collapse isOpen={isOpenInstitutions}>
                  <Nav vertical>
                    <NavItem>
                      <NavLink href="#" onClick={() => navigate('/institutions')} >
                        <Translate contentKey="global.menu.entities.institution"/>
                      </NavLink>
                    </NavItem>
                    <NavItem>
                      <NavLink href="#" onClick={() => navigate('/surveys')} >
                        <Translate contentKey="global.menu.entities.survey"/>
                      </NavLink>
                    </NavItem>
                  </Nav>
                </Collapse>
              </NavItem>
            }
            {isAdmin &&
            <NavItem>
              <NavLink href="#"><span className="icon fm-icon"/>
              <img src="/content/images/icons/form-management-icon.svg" alt="form management icon" />
              <Translate contentKey="global.menu.formmanagement"/></NavLink>
            </NavItem>
            }
            <NavItem>
              <NavLink href="#" onClick={toggleSettings}>
              <img src="/content/images/icons/settings-icon.svg" alt="settings icon" />
              <Translate contentKey="global.menu.account.settings"/></NavLink>
              <Collapse isOpen={isOpenSettings}>
                <Nav vertical>
                  <NavItem>
                    <NavLink href="#" onClick={() => navigate('/account')} >
                      <Translate contentKey="global.menu.account.main"/>
                    </NavLink>
                  </NavItem>
                  <NavItem>
                    <NavLink href="#" onClick={() => navigate('/password')} >
                      <Translate contentKey="global.menu.account.password">Password</Translate>
                    </NavLink>
                  </NavItem>
                  <NavItem>
                    <NavLink href="logout" onClick={() => navigate('/logout')} >
                      <Translate contentKey="global.menu.account.logout">Password</Translate>
                    </NavLink>
                  </NavItem>
                </Nav>
              </Collapse>
            </NavItem>
          </Nav>
        </Col>

        <Col md="9" className="user-content">
          {isAuthenticated && account && (
            <div>
              {currentRoute === '/' && <Welcome />}
              {currentRoute === '/visualizations' && <Visualizations />}
              {currentRoute === '/validation' && <Validation />}
              {currentRoute === '/data-collection' && <DataCollection />}
              {currentRoute === '/user-management' && <UserManagement />}
              {currentRoute === '/institutions' && <Institutions />}
              {currentRoute === '/surveys' && <Surveys />}
              {currentRoute === '/account' && <Settings />}
              {currentRoute === '/password' && <Password />}
              {currentRoute === '/logout' && <Logout />}
             </div>
            )}
          </Col>
      </Row>
    </Container>
    </div>
  )
}
export default UsersHome;
