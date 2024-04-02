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

describe('ReplyAttachment e2e test', () => {
  const replyAttachmentPageUrl = '/reply-attachment';
  const replyAttachmentPageUrlPattern = new RegExp('/reply-attachment(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const replyAttachmentSample = {};

  let replyAttachment;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/reply-attachments+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/reply-attachments').as('postEntityRequest');
    cy.intercept('DELETE', '/api/reply-attachments/*').as('deleteEntityRequest');
  });

  afterEach(() => {
    if (replyAttachment) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/reply-attachments/${replyAttachment.id}`,
      }).then(() => {
        replyAttachment = undefined;
      });
    }
  });

  it('ReplyAttachments menu should load ReplyAttachments page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('reply-attachment');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('ReplyAttachment').should('exist');
    cy.url().should('match', replyAttachmentPageUrlPattern);
  });

  describe('ReplyAttachment page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(replyAttachmentPageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create ReplyAttachment page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/reply-attachment/new$'));
        cy.getEntityCreateUpdateHeading('ReplyAttachment');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyAttachmentPageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/reply-attachments',
          body: replyAttachmentSample,
        }).then(({ body }) => {
          replyAttachment = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/reply-attachments+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [replyAttachment],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(replyAttachmentPageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details ReplyAttachment page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('replyAttachment');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyAttachmentPageUrlPattern);
      });

      it('edit button click should load edit ReplyAttachment page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('ReplyAttachment');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyAttachmentPageUrlPattern);
      });

      it('edit button click should load edit ReplyAttachment page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('ReplyAttachment');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyAttachmentPageUrlPattern);
      });

      it('last delete button click should delete instance of ReplyAttachment', () => {
        cy.intercept('GET', '/api/reply-attachments/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('replyAttachment').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', replyAttachmentPageUrlPattern);

        replyAttachment = undefined;
      });
    });
  });

  describe('new ReplyAttachment page', () => {
    beforeEach(() => {
      cy.visit(`${replyAttachmentPageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('ReplyAttachment');
    });

    it('should create an instance of ReplyAttachment', () => {
      cy.get(`[data-cy="fileName"]`).type('influx good um');
      cy.get(`[data-cy="fileName"]`).should('have.value', 'influx good um');

      cy.get(`[data-cy="url"]`).type('https://classic-abdomen.com');
      cy.get(`[data-cy="url"]`).should('have.value', 'https://classic-abdomen.com');

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        replyAttachment = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', replyAttachmentPageUrlPattern);
    });
  });
});
