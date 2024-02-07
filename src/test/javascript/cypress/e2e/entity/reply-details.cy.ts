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

describe('ReplyDetails e2e test', () => {
  const replyDetailsPageUrl = '/reply-details';
  const replyDetailsPageUrlPattern = new RegExp('/reply-details(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  // const replyDetailsSample = {};

  let replyDetails;
  // let question;

  beforeEach(() => {
    cy.login(username, password);
  });

  /* Disabled due to incompatibility
  beforeEach(() => {
    // create an instance at the required relationship entity:
    cy.authenticatedRequest({
      method: 'POST',
      url: '/api/questions',
      body: {"question":"minus quaintly instead","description":"broadly ugh","order":15449,"koboXPath":"shyly vegetate starve","koboName":"ugh wildcat slurp"},
    }).then(({ body }) => {
      question = body;
    });
  });
   */

  beforeEach(() => {
    cy.intercept('GET', '/api/reply-details+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/reply-details').as('postEntityRequest');
    cy.intercept('DELETE', '/api/reply-details/*').as('deleteEntityRequest');
  });

  /* Disabled due to incompatibility
  beforeEach(() => {
    // Simulate relationships api for better performance and reproducibility.
    cy.intercept('GET', '/api/replies', {
      statusCode: 200,
      body: [],
    });

    cy.intercept('GET', '/api/questions', {
      statusCode: 200,
      body: [question],
    });

  });
   */

  afterEach(() => {
    if (replyDetails) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/reply-details/${replyDetails.id}`,
      }).then(() => {
        replyDetails = undefined;
      });
    }
  });

  /* Disabled due to incompatibility
  afterEach(() => {
    if (question) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/questions/${question.id}`,
      }).then(() => {
        question = undefined;
      });
    }
  });
   */

  it('ReplyDetails menu should load ReplyDetails page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('reply-details');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('ReplyDetails').should('exist');
    cy.url().should('match', replyDetailsPageUrlPattern);
  });

  describe('ReplyDetails page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(replyDetailsPageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create ReplyDetails page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/reply-details/new$'));
        cy.getEntityCreateUpdateHeading('ReplyDetails');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyDetailsPageUrlPattern);
      });
    });

    describe('with existing value', () => {
      /* Disabled due to incompatibility
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/reply-details',
          body: {
            ...replyDetailsSample,
            question: question,
          },
        }).then(({ body }) => {
          replyDetails = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/reply-details+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [replyDetails],
            }
          ).as('entitiesRequestInternal');
        });

        cy.visit(replyDetailsPageUrl);

        cy.wait('@entitiesRequestInternal');
      });
       */

      beforeEach(function () {
        cy.visit(replyDetailsPageUrl);

        cy.wait('@entitiesRequest').then(({ response }) => {
          if (response.body.length === 0) {
            this.skip();
          }
        });
      });

      it('detail button click should load details ReplyDetails page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('replyDetails');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyDetailsPageUrlPattern);
      });

      it('edit button click should load edit ReplyDetails page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('ReplyDetails');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyDetailsPageUrlPattern);
      });

      it('edit button click should load edit ReplyDetails page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('ReplyDetails');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyDetailsPageUrlPattern);
      });

      it.skip('last delete button click should delete instance of ReplyDetails', () => {
        cy.intercept('GET', '/api/reply-details/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('replyDetails').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyDetailsPageUrlPattern);

        replyDetails = undefined;
      });
    });
  });

  describe('new ReplyDetails page', () => {
    beforeEach(() => {
      cy.visit(`${replyDetailsPageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('ReplyDetails');
    });

    it.skip('should create an instance of ReplyDetails', () => {
      cy.get(`[data-cy="replyTxt"]`).type('before hourly into');
      cy.get(`[data-cy="replyTxt"]`).should('have.value', 'before hourly into');

      cy.get(`[data-cy="question"]`).select(1);

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        replyDetails = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', replyDetailsPageUrlPattern);
    });
  });
});
