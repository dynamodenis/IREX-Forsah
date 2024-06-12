import React from "react";
import Barchart from "app/modules/charts/barchart";
import Radar from "app/modules/charts/radarchart";
import { Tab, Tabs, TabList, TabPanel } from 'react-tabs';
import { Translate } from "react-jhipster";
import 'react-tabs/style/react-tabs.css';

const Charts = () => {
  return (
    <div>
      <Tabs>
        <TabList>
          <Tab><Translate contentKey="visualisation.charts.sectionComparison"/></Tab>
          <Tab><Translate contentKey="visualisation.charts.subSectionComparison"/></Tab>
        </TabList>
        <TabPanel>
          <Radar/>
        </TabPanel>
        <TabPanel>
          <Barchart/>
        </TabPanel>
      </Tabs>
    </div>
  );
};

export default Charts;
