import React from "react";
import Barchart from "app/modules/charts/barchart";
import Radar from "app/modules/charts/radarchart";
import {Tab, Tabs, TabList, TabPanel} from 'react-tabs';
import {Translate} from "react-jhipster";
import 'react-tabs/style/react-tabs.css';
import ErrorBoundary from "app/shared/error/error-boundary";
import InstitutionReport from "./reports/institution-report";

const Charts = () => {
  return (
    <ErrorBoundary>
      <div>
        <Tabs>
          <TabList>
            <Tab><Translate contentKey="visualisation.charts.subSectionComparison"/></Tab>
            <Tab><Translate contentKey="visualisation.charts.sectionComparison"/></Tab>
            <Tab><Translate contentKey="irexForsahApp.tables.institutionReport.title"/></Tab>
          </TabList>

          <TabPanel>
            <Radar/>
          </TabPanel>

          <TabPanel>
            <Barchart/>
          </TabPanel>

          <TabPanel>
            <InstitutionReport />
          </TabPanel>

        </Tabs>
      </div>
    </ErrorBoundary>
  );
};

export default Charts;
