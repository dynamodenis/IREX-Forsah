package org.irex.forsah.web.rest;

import org.irex.forsah.service.ServerSentEventService;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

/**
 * REST controller for connect and send evets to the client.
 */
@RestController
@RequestMapping("/api/sse")
@Transactional
public class ServerSentEventResource {
    
    private final ServerSentEventService serverSentEventService;

    public ServerSentEventResource(ServerSentEventService serverSentEventService) {
        this.serverSentEventService = serverSentEventService;
    }

    @GetMapping("/stream")
    public SseEmitter streamSurveys() {
        return serverSentEventService.streamSurveys();
    }

}
