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

describe('Institution e2e test', () => {
  const institutionPageUrl = '/institution';
  const institutionPageUrlPattern = new RegExp('/institution(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const institutionSample = { name: 'zowie' };

  let institution;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/institutions+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/institutions').as('postEntityRequest');
    cy.intercept('DELETE', '/api/institutions/*').as('deleteEntityRequest');
  });

  afterEach(() => {
    if (institution) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/institutions/${institution.id}`,
      }).then(() => {
        institution = undefined;
      });
    }
  });

  it('Institutions menu should load Institutions page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('institution');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('Institution').should('exist');
    cy.url().should('match', institutionPageUrlPattern);
  });

  describe('Institution page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(institutionPageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create Institution page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/institution/new$'));
        cy.getEntityCreateUpdateHeading('Institution');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', institutionPageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/institutions',
          body: institutionSample,
        }).then(({ body }) => {
          institution = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/institutions+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [institution],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(institutionPageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details Institution page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('institution');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', institutionPageUrlPattern);
      });

      it('edit button click should load edit Institution page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('Institution');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', institutionPageUrlPattern);
      });

      it('edit button click should load edit Institution page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('Institution');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', institutionPageUrlPattern);
      });

      it('last delete button click should delete instance of Institution', () => {
        cy.intercept('GET', '/api/institutions/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('institution').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', institutionPageUrlPattern);

        institution = undefined;
      });
    });
  });

  describe('new Institution page', () => {
    beforeEach(() => {
      cy.visit(`${institutionPageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('Institution');
    });

    it('should create an instance of Institution', () => {
      cy.get(`[data-cy="name"]`).type('dwell lightly rightfully');
      cy.get(`[data-cy="name"]`).should('have.value', 'dwell lightly rightfully');

      cy.get(`[data-cy="comment"]`).type('enormous likewise before');
      cy.get(`[data-cy="comment"]`).should('have.value', 'enormous likewise before');

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        institution = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', institutionPageUrlPattern);
    });
  });
});
