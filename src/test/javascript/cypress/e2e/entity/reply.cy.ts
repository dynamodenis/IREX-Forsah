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

describe('Reply e2e test', () => {
  const replyPageUrl = '/reply';
  const replyPageUrlPattern = new RegExp('/reply(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const replySample = { date: '2024-01-09' };

  let reply;
  let survey;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    // create an instance at the required relationship entity:
    cy.authenticatedRequest({
      method: 'POST',
      url: '/api/surveys',
      body: { idCode: 'rarely ack', publicLink: 'offensively' },
    }).then(({ body }) => {
      survey = body;
    });
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/replies+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/replies').as('postEntityRequest');
    cy.intercept('DELETE', '/api/replies/*').as('deleteEntityRequest');
  });

  beforeEach(() => {
    // Simulate relationships api for better performance and reproducibility.
    cy.intercept('GET', '/api/surveys', {
      statusCode: 200,
      body: [survey],
    });

    cy.intercept('GET', '/api/users', {
      statusCode: 200,
      body: [],
    });

    cy.intercept('GET', '/api/institutions', {
      statusCode: 200,
      body: [],
    });

    cy.intercept('GET', '/api/reply-details', {
      statusCode: 200,
      body: [],
    });

    cy.intercept('GET', '/api/reply-attachments', {
      statusCode: 200,
      body: [],
    });
  });

  afterEach(() => {
    if (reply) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/replies/${reply.id}`,
      }).then(() => {
        reply = undefined;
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

  it('Replies menu should load Replies page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('reply');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('Reply').should('exist');
    cy.url().should('match', replyPageUrlPattern);
  });

  describe('Reply page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(replyPageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create Reply page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/reply/new$'));
        cy.getEntityCreateUpdateHeading('Reply');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyPageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/replies',
          body: {
            ...replySample,
            survey: survey,
          },
        }).then(({ body }) => {
          reply = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/replies+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [reply],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(replyPageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details Reply page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('reply');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyPageUrlPattern);
      });

      it('edit button click should load edit Reply page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('Reply');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyPageUrlPattern);
      });

      it('edit button click should load edit Reply page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('Reply');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyPageUrlPattern);
      });

      it('last delete button click should delete instance of Reply', () => {
        cy.intercept('GET', '/api/replies/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('reply').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyPageUrlPattern);

        reply = undefined;
      });
    });
  });

  describe('new Reply page', () => {
    beforeEach(() => {
      cy.visit(`${replyPageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('Reply');
    });

    it('should create an instance of Reply', () => {
      cy.get(`[data-cy="date"]`).type('2024-01-08');
      cy.get(`[data-cy="date"]`).blur();
      cy.get(`[data-cy="date"]`).should('have.value', '2024-01-08');

      cy.get(`[data-cy="reviewDate"]`).type('2024-01-09');
      cy.get(`[data-cy="reviewDate"]`).blur();
      cy.get(`[data-cy="reviewDate"]`).should('have.value', '2024-01-09');

      cy.get(`[data-cy="reviewComment"]`).type('through inasmuch');
      cy.get(`[data-cy="reviewComment"]`).should('have.value', 'through inasmuch');

      cy.get(`[data-cy="locatorId"]`).type('5192');
      cy.get(`[data-cy="locatorId"]`).should('have.value', '5192');

      cy.get(`[data-cy="survey"]`).select(1);

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        reply = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', replyPageUrlPattern);
    });
  });
});
