package org.irex.forsah.service;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;



/**
 * Service for Sent event from server to client.
 */
@Service
public class ServerSentEventService {

    public ServerSentEventService() {}

    private static List<SseEmitter> emitters = new CopyOnWriteArrayList<>();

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

        // Send test event
        // try {
        //     emitter.send(SseEmitter.event().name("init").data("Connection established!"));
        // } catch (IOException e) {
        //     emitters.remove(emitter);
        // }

        // Keep the connection active by sending periodic pings.
        // Executors.newSingleThreadScheduledExecutor().scheduleAtFixedRate(() -> {
        //     try {
        //         emitter.send(SseEmitter.event().name("ping").data("keep-alive - " + System.currentTimeMillis() + " ms"));
        //     } catch (IOException e) {
        //         emitters.remove(emitter);
        //     }
        // }, 0, 30, TimeUnit.SECONDS); // Send a ping each 30 seconds
    
        return emitter;
    }

    public static void sendKoboResponseReceived(String pKoboResponse) {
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

    
}
