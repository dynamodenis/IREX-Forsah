import React from "react";
import ScoringMatrix from "./tables/scoring-matix";
import { Translate } from "react-jhipster";
import { Tab, Tabs, TabList, TabPanel } from 'react-tabs';
import ReviewTemplate from "./tables/review-template";
import BandingCriteria from "./tables/banding-criteria";
import InstitutionReport from "./reports/institution-report";

export const Tables = () => {
  
  return (
    <div className="validation-wrapper">

      <Tabs>
        <TabList>
          <Tab><Translate contentKey="irexForsahApp.tables.scoringMatrix.title"/></Tab>
          <Tab><Translate contentKey="irexForsahApp.tables.bandingCriteria.title"/></Tab>
          <Tab><Translate contentKey="irexForsahApp.tables.reviewTemplate.title"/></Tab>
          <Tab><Translate contentKey="irexForsahApp.tables.institutionReport.title"/></Tab>
        </TabList>

        <TabPanel>
          <ScoringMatrix />
        </TabPanel>

        <TabPanel>
          <BandingCriteria />
        </TabPanel>

        <TabPanel>
          <ReviewTemplate />
        </TabPanel>

        <TabPanel>
          <InstitutionReport />
        </TabPanel>
      </Tabs>

    </div>

  );
};

export default Tables;
