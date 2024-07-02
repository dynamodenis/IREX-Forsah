import React from 'react';
import {Translate, translate} from 'react-jhipster';
import {Row, Col} from 'reactstrap';
import {useAppSelector} from "app/config/store";
import Home from '../home/home';

const Welcome = () => {
  const account = useAppSelector(state => state.authentication.account);
  return (
    // <Row className="banner">
    //     <h1><Translate contentKey="home.title"/></h1>
    //   <p><span >
    //     <Translate contentKey="main.welcome"  interpolate={{login: account.login}}>Welcome !
    //               Below are the survey forms assigned to you.
    //               Forms marked as 'pending' are awaiting your input. Remember, when you complete a form, its status will change to
    //               'answered'.
    //               When you fill out the "Step 1" form of a section, the information submitted will be automatically retrieved
    //               and populated into the corresponding "Step 2" form of the same section.
    //               This means that you don't need to re-enter the same information when progressing to the next step</Translate>
    //   </span>
    //   </p>
    // </Row>

    <Row>
      <Row className="banner">
        <Col md="5" className="col">
          <h1 className="px-3"><Translate contentKey="home.pagetitle">Forsah Technical and Vocational Education Training
            (Forsah TVET) in the West Bank and Gaza</Translate>TEst</h1>
        </Col>
        <Col md="7" className="col banner-img">
        </Col>
      </Row>
      <Row className="home-content px-5 py-5">
        <Col md="6" className="col-left">
          <h2><Translate contentKey="home.introtitle">Overview</Translate></h2>
          <p><Translate contentKey="home.intro">The Technical and Vocational Education and Training (TVET) Program, a
            five-year project, is intended to enable TVET institutions to meet labor market demands and provide
            Palestinians with meaningful, well-paying employment and income generating opportunities. The program will
            support the development of new technical training and improve the quality and relevancy ofexisting
            technical programs, with a particular focus on improving youth access. These programs will help
            Palestinians become more employable and find employment opportunities, or start their
            own business, in increasingly in-demand technical sectors.</Translate></p>
          <div className="partners">
            <img src="content/images/irex-logo.svg" alt="Irex Logo"/>
            <img src="content/images/usaid-logo.svg" alt="USAID Logo"/>
            <img src="content/images/dai-logo.svg" alt="DAI Logo"/>
            <img src="content/images/va-tech-logo.svg" alt="VA tech Logo"/>
            <img src="content/images/dg-logo.svg" alt="DG Logo"/>
          </div>
          <div className="partners">
            <img src="content/images/bwfp-logo.png" alt="Business Women Forum Palestine Logo"/>
            <img src="content/images/bethlehem-chamber-of-commerce.png"
                 alt="Bethlehem Chamger of Commerce and Industry Logo"/>
            <img src="content/images/partner-logo.png" alt="Partner Logo"/>
          </div>
        </Col>
        <Col md="6" className="col-right">
          {account?.login ? (
            <div>
              <Row className="banner">
                <h1><Translate contentKey="home.title"/></h1>
                <p><span>
                  <Translate contentKey="main.welcome" interpolate={{login: account.login}}>Welcome !
                    Below are the survey forms assigned to you.
                    Forms marked as &apos;pending&apos; are awaiting your input. Remember, when you complete a form, its status will change to
                    &apos;answered&apos;. When you fill out the &quot;Step 1&quot; form of a section, the information submitted will be automatically retrieved
                    and populated into the corresponding &quot;Step 2&quot; form of the same section.
                    This means that you don&apos;t need to re-enter the same information when progressing to the next step
                  </Translate>
                </span>
                </p>
              </Row>
            </div>
          ) : (
            <div>
            </div>
          )}

        </Col>
      </Row>

    </Row>

  );
}
export default Welcome;
