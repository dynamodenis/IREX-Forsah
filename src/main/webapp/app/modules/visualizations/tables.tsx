import React from "react";
import ScoringMatrix from "./tables/scoring-matix";
import { Translate } from "react-jhipster";
// import { Col, Row } from "reactstrap";
import { Tab, Tabs, TabList, TabPanel } from 'react-tabs';
import ReviewTemplate from "./tables/review-template";


// const TABLES_TYPES = {
//   SCORING_MATRIX: 'SCORING_MATRIX',
//   BANDING_CRITERIA: 'BANDING_CRITERIA',
//   REVIEW_TEMPLATE: 'REVIEW_TEMPLATE',
// };


export const Tables = () => {
  // const [tableSelected, setTableSelected] = React.useState(TABLES_TYPES.SCORING_MATRIX);
  
  return (
    <div className="validation-wrapper">

      <Tabs>
        <TabList>
          <Tab><Translate contentKey="irexForsahApp.tables.scoringMatrix.title"/></Tab>
          <Tab><Translate contentKey="irexForsahApp.tables.bandingCriteria.title"/></Tab>
          <Tab><Translate contentKey="irexForsahApp.tables.reviewTemplate.title"/></Tab>
        </TabList>

        <TabPanel>
          <ScoringMatrix />
        </TabPanel>

        <TabPanel>
          <div>Banding Criteria Table under construction...</div>
        </TabPanel>

        <TabPanel>
          <ReviewTemplate />
        </TabPanel>
      </Tabs>

    </div>

  );
};

export default Tables;
