package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;

import java.io.IOException;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

import org.irex.forsah.constants.ReplyTypeTempLinkConstants;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.repository.ReplyRepository;
import org.irex.forsah.service.ReplyService;
import org.irex.forsah.web.rest.errors.BadRequestAlertException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import tech.jhipster.web.util.HeaderUtil;
import tech.jhipster.web.util.ResponseUtil;

import org.irex.forsah.service.dto.KoboReplyTempLinkDTO;
import org.irex.forsah.service.dto.ResponseDTO;

/**
 * REST controller for managing {@link org.irex.forsah.domain.Reply}.
 */
@RestController
@RequestMapping("/api/replies")
@Transactional
public class ReplyResource {

    private final Logger log = LoggerFactory.getLogger(ReplyResource.class);

    private static final String ENTITY_NAME = "reply";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final ReplyRepository replyRepository;
    private final ReplyService replyService;

    public ReplyResource(ReplyRepository replyRepository, ReplyService replyService) {
        this.replyRepository = replyRepository;
        this.replyService = replyService;
    }

    //#region SSE (Server-Sent Events)

    private List<SseEmitter> emitters = new CopyOnWriteArrayList<>();

    @GetMapping("/stream")
    public SseEmitter streamSurveys() {
        SseEmitter emitter = new SseEmitter(Long.MAX_VALUE);
        emitters.add(emitter);
        emitter.onCompletion(() -> {
            System.out.println(" +++++ Emitter completed +++++");
            emitters.remove(emitter);
        });
        emitter.onTimeout(() -> {
            System.out.println(" +++++ Emitter Time Out +++++");
            emitters.remove(emitter);
            emitter.complete();
        });

        emitter.onError((e) -> {
            System.out.println(" +++++ Emitter Error +++++");
            System.out.println(" +++++ Emitter error: " + e.getMessage());
            emitters.remove(emitter);
        });

        // Enviar evento de prueba
        // try {
        //     emitter.send(SseEmitter.event().name("init").data("Connection established!"));
        // } catch (IOException e) {
        //     emitters.remove(emitter);
        // }

        // Mantener la conexión activa enviando pings periódicos
        // Executors.newSingleThreadScheduledExecutor().scheduleAtFixedRate(() -> {
        //     try {
        //         emitter.send(SseEmitter.event().name("ping").data("keep-alive - " + System.currentTimeMillis() + " ms"));
        //     } catch (IOException e) {
        //         emitters.remove(emitter);
        //     }
        // }, 0, 30, TimeUnit.SECONDS); // Enviar un ping cada 30 segundos
    
        return emitter;
    }

    public void sendSurveyUpdate(String pKoboResponse) {
        List<SseEmitter> deadEmitters = new ArrayList<>();
        emitters.forEach(emitter -> {
            try {
                emitter.send(SseEmitter.event().name("koboResponseReceived").data(pKoboResponse + " - " + System.currentTimeMillis()));
            } catch (Exception e) {
                System.out.println(" +++++ Error sending survey update: " + e.getMessage());
                deadEmitters.add(emitter);
            }
        });
        emitters.removeAll(deadEmitters);
    }


    
    //#endregion


    /**
     * {@code POST  /replies} : Create a new reply.
     *
     * @param reply the reply to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new reply, or with status {@code 400 (Bad Request)} if the reply has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<Reply> createReply(@Valid @RequestBody Reply reply) throws URISyntaxException {
        log.debug("REST request to save Reply : {}", reply);
        if (reply.getId() != null) {
            throw new BadRequestAlertException("A new reply cannot already have an ID", ENTITY_NAME, "idexists");
        }
        Reply result = replyRepository.save(reply);
        return ResponseEntity
            .created(new URI("/api/replies/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    @PostMapping(value = "/new-reply-from-kobo", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<ResponseDTO> saveReplyFromKobo(@Valid @RequestBody Map<String, Object> jsonRequest) throws URISyntaxException {
        sendSurveyUpdate("New reply received from Kobo!");
        ResponseDTO response = replyService.saveNewReplyFromKobo(jsonRequest);
        
        if (response.getIsError()) {
            return ResponseEntity
                .badRequest()
                .headers(HeaderUtil.createFailureAlert(applicationName, false, ENTITY_NAME, applicationName, response.getMessage()))
                .body(response);
        } else {
            sendSurveyUpdate(response.getMessage());
            return ResponseEntity.ok(response);
        }
    }

    /**
     * {@code PUT  /replies/:id} : Updates an existing reply.
     *
     * @param id the id of the reply to save.
     * @param reply the reply to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated reply,
     * or with status {@code 400 (Bad Request)} if the reply is not valid,
     * or with status {@code 500 (Internal Server Error)} if the reply couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<Reply> updateReply(@PathVariable(value = "id", required = false) final Long id, @Valid @RequestBody Reply reply)
        throws URISyntaxException {
        log.debug("REST request to update Reply : {}, {}", id, reply);
        if (reply.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, reply.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!replyRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Reply result = replyRepository.save(reply);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, reply.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /replies/:id} : Partial updates given fields of an existing reply, field will ignore if it is null
     *
     * @param id the id of the reply to save.
     * @param reply the reply to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated reply,
     * or with status {@code 400 (Bad Request)} if the reply is not valid,
     * or with status {@code 404 (Not Found)} if the reply is not found,
     * or with status {@code 500 (Internal Server Error)} if the reply couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<Reply> partialUpdateReply(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody Reply reply
    ) throws URISyntaxException {
        log.debug("REST request to partial update Reply partially : {}, {}", id, reply);
        if (reply.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, reply.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!replyRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<Reply> result = replyRepository
            .findById(reply.getId())
            .map(existingReply -> {
                if (reply.getDate() != null) {
                    existingReply.setDate(reply.getDate());
                }
                if (reply.getReviewDate() != null) {
                    existingReply.setReviewDate(reply.getReviewDate());
                }
                if (reply.getReviewComment() != null) {
                    existingReply.setReviewComment(reply.getReviewComment());
                }
                if (reply.getLocatorId() != null) {
                    existingReply.setLocatorId(reply.getLocatorId());
                }
                if (reply.getKoboIdResponse() != null) {
                    existingReply.setKoboIdResponse(reply.getKoboIdResponse());
                }
                if (reply.getKoboIdStrResponse() != null) {
                    existingReply.setKoboIdStrResponse(reply.getKoboIdStrResponse());
                }

                return existingReply;
            })
            .map(replyRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, reply.getId().toString())
        );
    }

    /**
     * {@code GET  /replies} : get all the replies.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of replies in body.
     */
    @GetMapping("")
    public List<Reply> getAllReplies() {
        log.debug("REST request to get all Replies");
        return replyRepository.findAll();
    }

    /**
     * {@code GET  /replies/:id} : get the "id" reply.
     *
     * @param id the id of the reply to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the reply, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<Reply> getReply(@PathVariable("id") Long id) {
        log.debug("REST request to get Reply : {}", id);
        Optional<Reply> reply = replyRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(reply);
    }

    /**
     * {@code DELETE  /replies/:id} : delete the "id" reply.
     *
     * @param id the id of the reply to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteReply(@PathVariable("id") Long id) {
        log.debug("REST request to delete Reply : {}", id);
        replyRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }

    /**
     * Get the temporary view link for a reply
     * @param idResponseKobo (Long)
     * @param idCodeSurveyKobo (String)
     * @return
     */
    @GetMapping("/temp-view-link/{idResponseKobo}/{idCodeSurveyKobo}")
    public ResponseEntity<String> getTempViewLink(@PathVariable("idResponseKobo") Long idResponseKobo,
                                                                @PathVariable("idCodeSurveyKobo") String idCodeSurveyKobo) {        
        KoboReplyTempLinkDTO result = getTempLink(idCodeSurveyKobo, idResponseKobo, ReplyTypeTempLinkConstants.READ_ONLY);
        if (result.getUrl() != null) {
            return ResponseEntity.ok(result.getUrl());
        } else if (result.getErrorMessage() != null) {
            return ResponseEntity
                .badRequest()
                .headers(HeaderUtil.createFailureAlert(applicationName, false, ENTITY_NAME, applicationName, result.getErrorMessage()))
                .body(null);
        } else {
            return ResponseEntity
                .badRequest()
                .headers(HeaderUtil.createFailureAlert(applicationName, false, ENTITY_NAME, applicationName, "Error getting the temporary view link"))
                .body(null);
        }
        //return ResponseUtil.wrapOrNotFound(Optional.ofNullable(result.getUrl()));
    }

    /**
     * Get the temporary edit link for a reply
     * @param idResponseKobo (Long)
     * @param idCodeSurveyKobo (String)
     * @return
     */
    @GetMapping("/temp-edit-link/{idResponseKobo}/{idCodeSurveyKobo}")
    public ResponseEntity<String> getTempEditLink(@PathVariable("idResponseKobo") Long idResponseKobo,
                                                                @PathVariable("idCodeSurveyKobo") String idCodeSurveyKobo) {        
        KoboReplyTempLinkDTO result = getTempLink(idCodeSurveyKobo, idResponseKobo, ReplyTypeTempLinkConstants.EDIT);
        if (result.getUrl() != null) {
            return ResponseEntity.ok(result.getUrl());
        } else if (result.getErrorMessage() != null) {
            return ResponseEntity
                .badRequest()
                .headers(HeaderUtil.createFailureAlert(applicationName, false, ENTITY_NAME, applicationName, result.getErrorMessage()))
                .body(null);
        } else {
            return ResponseEntity
                .badRequest()
                .headers(HeaderUtil.createFailureAlert(applicationName, false, ENTITY_NAME, applicationName, "Error getting the temporary edit link"))
                .body(null);
        }
    }

    private KoboReplyTempLinkDTO getTempLink(String pIdCodeSurveyKobo, Long pIdResponseKobo, String pType) {
        return replyService.getTempLink(pIdCodeSurveyKobo, pIdResponseKobo, pType);
    }

    
}
