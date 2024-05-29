import React from "react";
import Barchart from "app/modules/charts/barchart";
import Radar from "app/modules/charts/radarchart";

const Visualization = () => {

  return (
    <div>
      <div>
         <Radar/>
      </div>
      <div>
        <Barchart/>
      </div>
    </div>
  );
};

export default Visualization;
