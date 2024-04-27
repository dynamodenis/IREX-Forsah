import React, {useState, useEffect} from 'react';
import {Navigate, useLocation, useNavigate} from 'react-router-dom';
import {useAppDispatch, useAppSelector} from "app/config/store"
import { hasAnyAuthority } from 'app/shared/auth/private-route';

import {Translate, translate} from 'react-jhipster';
import 'bootstrap/dist/css/bootstrap.min.css'; // Import Bootstrap CSS
import { Container, Row, Col, Alert, Nav, NavItem, NavLink, Collapse } from 'reactstrap';
import {AUTHORITIES} from "app/config/constants";
import Visualizations from "app/modules/usersHome/visualizations";
import DataCollection from "app/modules/usersHome/data-visualization";
import Welcome from "app/modules/usersHome/welcome";
import UserManagement from "app/modules/administration/user-management";
import Institutions from  "app/entities/institution/institution";
import Surveys from "app/entities/survey/survey";

export const UsersHome = () => {
  const [currentRoute, setCurrentRoute] = useState('/');
  const pageLocation = useLocation();
  const showModalLogin = useAppSelector(state => state.authentication.showModalLogin);
  const [showModal, setShowModal] = useState(showModalLogin);
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const account = useAppSelector(state => state.authentication.account);

  const [isOpen, setIsOpen] = useState(false);

  const toggleInstitutions = () => setIsOpen(!isOpen);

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
            <NavItem>
              <NavLink href="#" onClick={() => navigate('/visualizations')}><span className="icon dv-icon"/>
              <img src="/content/images/icons/data-viz-icon.svg" alt="data visualization icon" />
              <Translate contentKey="global.menu.datavisualization"/></NavLink>
            </NavItem>
            <NavItem>
              <NavLink href="#" onClick={() => navigate('/data-collection')}><span className="icon dc-icon"/>
              <img src="/content/images/icons/data-collection-icon.svg" alt="data collection icon" />
              <Translate contentKey="global.menu.datacollection"/></NavLink>
            </NavItem>
            {isAdmin &&
            <NavItem>
              <NavLink href="#" onClick={() => navigate('/user-management')}><span className="icon dc-icon"/>
              <img src="/content/images/icons/user-management-icon.svg" alt="user icon" />
              <Translate contentKey="global.menu.usermanagement"/></NavLink>
            </NavItem>
            }
            {isTVETAdmin || isAdmin &&

              <NavItem>
                <NavLink href="#" onClick={toggleInstitutions}>
                  <img src="/content/images/icons/institution-icon.svg" alt="institution icon" />
                  <Translate contentKey="global.menu.institutionmanagement"/>
                </NavLink>
                <Collapse isOpen={isOpen}>
                  <Nav vertical>
                    <NavItem>
                      <NavLink href="#" onClick={() => navigate('/institutions')} >
                        Institutions
                      </NavLink>
                    </NavItem>
                    <NavItem>
                      <NavLink href="#" onClick={() => navigate('/surveys')} >
                        Surveys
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
              <NavLink href="#">
              <img src="/content/images/icons/settings-icon.svg" alt="settings icon" />
              <Translate contentKey="global.menu.account.settings"/></NavLink>
            </NavItem>
          </Nav>
        </Col>

        <Col md="9" className="user-content">
          {isAuthenticated && account && (
            <div>
              {currentRoute === '/' && <Welcome />}
              {currentRoute === '/visualizations' && <Visualizations />}
              {currentRoute === '/data-collection' && <DataCollection />}
              {currentRoute === '/user-management' && <UserManagement />}
              {currentRoute === '/institutions' && <Institutions />}
              {currentRoute === '/surveys' && <Surveys />}
             </div>
            )}
          </Col>
      </Row>
    </Container>
    </div>
  )
}
export default UsersHome;
