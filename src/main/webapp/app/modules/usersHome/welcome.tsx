import React from 'react';
import {Translate, translate} from 'react-jhipster';
import { Row, Col } from 'reactstrap';
import {useAppSelector} from "app/config/store";

const Welcome = () => {
  const account = useAppSelector(state => state.authentication.account);
  return (
    <Row className="banner">
        <h1><Translate contentKey="home.title"/></h1>
      <p><span >
        <Translate contentKey="main.welcome"  interpolate={{login: account.login}}>Welcome !
                  Below are the survey forms assigned to you.
                  Forms marked as 'pending' are awaiting your input. Remember, when you complete a form, its status will change to
                  'answered'.
                  When you fill out the "Step 1" form of a section, the information submitted will be automatically retrieved
                  and populated into the corresponding "Step 2" form of the same section.
                  This means that you don't need to re-enter the same information when progressing to the next step</Translate>
      </span>
      </p>
    </Row>
  );
}
export default Welcome;
