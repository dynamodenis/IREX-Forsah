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

describe('Indicator e2e test', () => {
  const indicatorPageUrl = '/indicator';
  const indicatorPageUrlPattern = new RegExp('/indicator(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const indicatorSample = { name: 'qua elated profess' };

  let indicator;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/indicators+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/indicators').as('postEntityRequest');
    cy.intercept('DELETE', '/api/indicators/*').as('deleteEntityRequest');
  });

  afterEach(() => {
    if (indicator) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/indicators/${indicator.id}`,
      }).then(() => {
        indicator = undefined;
      });
    }
  });

  it('Indicators menu should load Indicators page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('indicator');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('Indicator').should('exist');
    cy.url().should('match', indicatorPageUrlPattern);
  });

  describe('Indicator page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(indicatorPageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create Indicator page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/indicator/new$'));
        cy.getEntityCreateUpdateHeading('Indicator');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', indicatorPageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/indicators',
          body: indicatorSample,
        }).then(({ body }) => {
          indicator = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/indicators+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [indicator],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(indicatorPageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details Indicator page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('indicator');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', indicatorPageUrlPattern);
      });

      it('edit button click should load edit Indicator page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('Indicator');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', indicatorPageUrlPattern);
      });

      it('edit button click should load edit Indicator page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('Indicator');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', indicatorPageUrlPattern);
      });

      it('last delete button click should delete instance of Indicator', () => {
        cy.intercept('GET', '/api/indicators/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('indicator').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', indicatorPageUrlPattern);

        indicator = undefined;
      });
    });
  });

  describe('new Indicator page', () => {
    beforeEach(() => {
      cy.visit(`${indicatorPageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('Indicator');
    });

    it('should create an instance of Indicator', () => {
      cy.get(`[data-cy="name"]`).type('unnecessarily known quaintly');
      cy.get(`[data-cy="name"]`).should('have.value', 'unnecessarily known quaintly');

      cy.get(`[data-cy="code"]`).type('er oversell');
      cy.get(`[data-cy="code"]`).should('have.value', 'er oversell');

      cy.get(`[data-cy="description"]`).type('for skeletal below');
      cy.get(`[data-cy="description"]`).should('have.value', 'for skeletal below');

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        indicator = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', indicatorPageUrlPattern);
    });
  });
});
