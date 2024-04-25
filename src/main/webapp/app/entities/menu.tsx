import React, { useEffect } from 'react';
import { Translate } from 'react-jhipster';
import { getSession } from 'app/shared/reducers/authentication';
import { AUTHORITIES } from 'app/config/constants';

import MenuItem from 'app/shared/layout/menus/menu-item';
import { useAppDispatch, useAppSelector } from 'app/config/store';
import { hasAnyAuthority } from 'app/shared/auth/private-route';

const EntitiesMenu = () => {
  const dispatch = useAppDispatch();

  useEffect(() => {
    dispatch(getSession());
  }, []);

 
  const isSomeTypeAdmin = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities, 
      [AUTHORITIES.ADMIN, AUTHORITIES.IREX_ADMIN, AUTHORITIES.TVET_ADMIN]));

  return (
    <>
      {/* prettier-ignore */}
      {
        isSomeTypeAdmin && 
        <MenuItem icon="asterisk" to="/institution">
          <Translate contentKey="global.menu.entities.institution" />
        </MenuItem>
      }

      {
        isSomeTypeAdmin && 
        <MenuItem icon="asterisk" to="/survey">
          <Translate contentKey="global.menu.entities.survey" />
        </MenuItem>
      }

      
      
      {/* <MenuItem icon="asterisk" to="/question">
        <Translate contentKey="global.menu.entities.question" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/reply">
        <Translate contentKey="global.menu.entities.reply" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/reply-details">
        <Translate contentKey="global.menu.entities.replyDetails" />
      </MenuItem>
      
      <MenuItem icon="asterisk" to="/survey-version">
        <Translate contentKey="global.menu.entities.surveyVersion" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/indicator">
        <Translate contentKey="global.menu.entities.indicator" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/reply-attachment">
        <Translate contentKey="global.menu.entities.replyAttachment" />
      </MenuItem>
      <MenuItem icon="asterisk" to="/question-option">
        <Translate contentKey="global.menu.entities.questionOption" />
      </MenuItem> */}
      {/* jhipster-needle-add-entity-to-menu - JHipster will add entities to the menu here */}
    </>
  );
};

export default EntitiesMenu;
