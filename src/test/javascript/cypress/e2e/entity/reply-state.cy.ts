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

describe('ReplyState e2e test', () => {
  const replyStatePageUrl = '/reply-state';
  const replyStatePageUrlPattern = new RegExp('/reply-state(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const replyStateSample = { name: 'indolent typeface', active: true };

  let replyState;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/reply-states+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/reply-states').as('postEntityRequest');
    cy.intercept('DELETE', '/api/reply-states/*').as('deleteEntityRequest');
  });

  afterEach(() => {
    if (replyState) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/reply-states/${replyState.id}`,
      }).then(() => {
        replyState = undefined;
      });
    }
  });

  it('ReplyStates menu should load ReplyStates page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('reply-state');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('ReplyState').should('exist');
    cy.url().should('match', replyStatePageUrlPattern);
  });

  describe('ReplyState page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(replyStatePageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create ReplyState page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/reply-state/new$'));
        cy.getEntityCreateUpdateHeading('ReplyState');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyStatePageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/reply-states',
          body: replyStateSample,
        }).then(({ body }) => {
          replyState = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/reply-states+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [replyState],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(replyStatePageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details ReplyState page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('replyState');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyStatePageUrlPattern);
      });

      it('edit button click should load edit ReplyState page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('ReplyState');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyStatePageUrlPattern);
      });

      it('edit button click should load edit ReplyState page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('ReplyState');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyStatePageUrlPattern);
      });

      it('last delete button click should delete instance of ReplyState', () => {
        cy.intercept('GET', '/api/reply-states/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('replyState').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyStatePageUrlPattern);

        replyState = undefined;
      });
    });
  });

  describe('new ReplyState page', () => {
    beforeEach(() => {
      cy.visit(`${replyStatePageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('ReplyState');
    });

    it('should create an instance of ReplyState', () => {
      cy.get(`[data-cy="name"]`).type('shakily cruelly');
      cy.get(`[data-cy="name"]`).should('have.value', 'shakily cruelly');

      cy.get(`[data-cy="active"]`).should('not.be.checked');
      cy.get(`[data-cy="active"]`).click();
      cy.get(`[data-cy="active"]`).should('be.checked');

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        replyState = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', replyStatePageUrlPattern);
    });
  });
});
