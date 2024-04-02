import {
  entityTableSelector,
  entityDetailsButtonSelector,
  entityDetailsBackButtonSelector,
  entityCreateButtonSelector,
  entityCreateSaveButtonSelector,
  entityCreateCancelButtonSelector,
  entityEditButtonSelector,
  entityDeleteButtonSelector,
  entityConfirmDeleteButtonSelector,
} from '../../support/entity';

describe('SurveyVersion e2e test', () => {
  const surveyVersionPageUrl = '/survey-version';
  const surveyVersionPageUrlPattern = new RegExp('/survey-version(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const surveyVersionSample = { version: 'a drat heavy' };

  let surveyVersion;
  let survey;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    // create an instance at the required relationship entity:
    cy.authenticatedRequest({
      method: 'POST',
      url: '/api/surveys',
      body: { idCode: 'unfolded eek', publicLink: 'yum' },
    }).then(({ body }) => {
      survey = body;
    });
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/survey-versions+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/survey-versions').as('postEntityRequest');
    cy.intercept('DELETE', '/api/survey-versions/*').as('deleteEntityRequest');
  });

  beforeEach(() => {
    // Simulate relationships api for better performance and reproducibility.
    cy.intercept('GET', '/api/surveys', {
      statusCode: 200,
      body: [survey],
    });
  });

  afterEach(() => {
    if (surveyVersion) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/survey-versions/${surveyVersion.id}`,
      }).then(() => {
        surveyVersion = undefined;
      });
    }
  });

  afterEach(() => {
    if (survey) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/surveys/${survey.id}`,
      }).then(() => {
        survey = undefined;
      });
    }
  });

  it('SurveyVersions menu should load SurveyVersions page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('survey-version');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('SurveyVersion').should('exist');
    cy.url().should('match', surveyVersionPageUrlPattern);
  });

  describe('SurveyVersion page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(surveyVersionPageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create SurveyVersion page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/survey-version/new$'));
        cy.getEntityCreateUpdateHeading('SurveyVersion');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', surveyVersionPageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/survey-versions',
          body: {
            ...surveyVersionSample,
            survey: survey,
          },
        }).then(({ body }) => {
          surveyVersion = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/survey-versions+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [surveyVersion],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(surveyVersionPageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details SurveyVersion page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('surveyVersion');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', surveyVersionPageUrlPattern);
      });

      it('edit button click should load edit SurveyVersion page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('SurveyVersion');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', surveyVersionPageUrlPattern);
      });

      it('edit button click should load edit SurveyVersion page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('SurveyVersion');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', surveyVersionPageUrlPattern);
      });

      it('last delete button click should delete instance of SurveyVersion', () => {
        cy.intercept('GET', '/api/survey-versions/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('surveyVersion').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', surveyVersionPageUrlPattern);

        surveyVersion = undefined;
      });
    });
  });

  describe('new SurveyVersion page', () => {
    beforeEach(() => {
      cy.visit(`${surveyVersionPageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('SurveyVersion');
    });

    it('should create an instance of SurveyVersion', () => {
      cy.get(`[data-cy="version"]`).type('between yummy');
      cy.get(`[data-cy="version"]`).should('have.value', 'between yummy');

      cy.get(`[data-cy="versionDate"]`).type('2024-01-09');
      cy.get(`[data-cy="versionDate"]`).blur();
      cy.get(`[data-cy="versionDate"]`).should('have.value', '2024-01-09');

      cy.get(`[data-cy="survey"]`).select(1);

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        surveyVersion = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', surveyVersionPageUrlPattern);
    });
  });
});
