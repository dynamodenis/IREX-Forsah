import './home.scss';
import '../../../content/css/content.scss';

import React from 'react';
import { Link } from 'react-router-dom';
import { Translate } from 'react-jhipster';
import { Row, Col, Alert } from 'reactstrap';

import { useAppSelector } from 'app/config/store';

export const Home = () => {
  const account = useAppSelector(state => state.authentication.account);


  return (
    <Row>
      <Row className="banner">
        <Col md="5" className="col">
          <h1><Translate contentKey="home.pagetitle">Forsah Technical and Vocational Education Training (Forsah TVET) in the West Bank and Gaza</Translate></h1>
          </Col>
          <Col md="7" className="col banner-img">
          </Col>
      </Row>
    <Row className="home-content">
      <Col md="6" className="col-left">
        <h2><Translate contentKey="home.introtitle">Overview</Translate></h2>
        <p><Translate contentKey="home.intro">The Technical and Vocational Education and Training (TVET) Program, a five-year project, is intended to enable TVET institutions to meet labor market demands and provide Palestinians with meaningful, well-paying employment and income generating opportunities. The program will
support the development of new technical training and improve the quality and relevancy ofexisting technical programs, with a particular focus on improving youth access. These programs will help Palestinians become more employable and find employment opportunities, or start their
own business, in increasingly in-demand technical sectors.</Translate></p>
      <div className="partners">
        <img src="content/images/irex-logo.svg" alt="Irex Logo" />
        <img src="content/images/usaid-logo.svg" alt="USAID Logo" />
        <img src="content/images/dai-logo.svg" alt="DAI Logo" />
        <img src="content/images/va-tech-logo.svg" alt="VA tech Logo" />
        <img src="content/images/dg-logo.svg" alt="DG Logo" />
      </div>
      </Col>
      <Col md="6" className="col-right">
        <h2>
          Log in
        </h2>
        {account?.login ? (
          <div>
            <Alert color="success">
              <Translate contentKey="home.logged.message" interpolate={{ username: account.login }}>
                You are logged in as user {account.login}.
              </Translate>
            </Alert>
          </div>
        ) : (
          <div>
            <Alert color="warning">
              <Translate contentKey="global.messages.info.authenticated.prefix">If you want to </Translate>

              <Link to="/login" className="alert-link">
                <Translate contentKey="global.messages.info.authenticated.link"> sign in</Translate>
              </Link>
              <Translate contentKey="global.messages.info.authenticated.suffix">
                , you can try the default accounts:
                <br />- Administrator (login=&quot;admin&quot; and password=&quot;admin&quot;)
                <br />- User (login=&quot;user&quot; and password=&quot;user&quot;).
              </Translate>
            </Alert>

            <Alert color="warning">
              <Translate contentKey="global.messages.info.register.noaccount">You do not have an account yet?</Translate>&nbsp;
              <Link to="/account/register" className="alert-link">
                <Translate contentKey="global.messages.info.register.link">Register a new account</Translate>
              </Link>
            </Alert>
          </div>
        )}
        <p>
          <Translate contentKey="home.question">If you have any question on JHipster:</Translate>
        </p>

        <ul>
          <li>
            <a href="https://www.jhipster.tech/" target="_blank" rel="noopener noreferrer">
              <Translate contentKey="home.link.homepage">JHipster homepage</Translate>
            </a>
          </li>
          <li>
            <a href="https://stackoverflow.com/tags/jhipster/info" target="_blank" rel="noopener noreferrer">
              <Translate contentKey="home.link.stackoverflow">JHipster on Stack Overflow</Translate>
            </a>
          </li>
          <li>
            <a href="https://github.com/jhipster/generator-jhipster/issues?state=open" target="_blank" rel="noopener noreferrer">
              <Translate contentKey="home.link.bugtracker">JHipster bug tracker</Translate>
            </a>
          </li>
          <li>
            <a href="https://gitter.im/jhipster/generator-jhipster" target="_blank" rel="noopener noreferrer">
              <Translate contentKey="home.link.chat">JHipster public chat room</Translate>
            </a>
          </li>
          <li>
            <a href="https://twitter.com/jhipster" target="_blank" rel="noopener noreferrer">
              <Translate contentKey="home.link.follow">follow @jhipster on Twitter</Translate>
            </a>
          </li>
        </ul>

        <p>
          <Translate contentKey="home.like">If you like JHipster, do not forget to give us a star on</Translate>{' '}
          <a href="https://github.com/jhipster/generator-jhipster" target="_blank" rel="noopener noreferrer">
            GitHub
          </a>
          !
        </p>
      </Col>
    </Row>

    </Row>
  );
};

export default Home;
