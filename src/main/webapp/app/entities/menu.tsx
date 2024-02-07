import React from 'react';
import { Translate } from 'react-jhipster';

import MenuItem from 'app/shared/layout/menus/menu-item';

const EntitiesMenu = () => {
  return (
    <>
      {/* prettier-ignore */}
      <MenuItem icon="asterisk" to="/reply-state">
        <Translate contentKey="global.menu.entities.replyState" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/question-reply-type">
        <Translate contentKey="global.menu.entities.questionReplyType" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/survey">
        <Translate contentKey="global.menu.entities.survey" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/question">
        <Translate contentKey="global.menu.entities.question" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/question-possible-value">
        <Translate contentKey="global.menu.entities.questionPossibleValue" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/reply">
        <Translate contentKey="global.menu.entities.reply" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/reply-details">
        <Translate contentKey="global.menu.entities.replyDetails" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/application-user">
        <Translate contentKey="global.menu.entities.applicationUser" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/institution">
        <Translate contentKey="global.menu.entities.institution" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/survey-version">
        <Translate contentKey="global.menu.entities.surveyVersion" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/indicator">
        <Translate contentKey="global.menu.entities.indicator" />
      </MenuItem>
      {/* jhipster-needle-add-entity-to-menu - JHipster will add entities to the menu here */}
    </>
  );
};

export default EntitiesMenu;
