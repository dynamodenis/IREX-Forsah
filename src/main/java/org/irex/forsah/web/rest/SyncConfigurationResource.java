package org.irex.forsah.web.rest;

import org.irex.forsah.domain.SyncConfiguration;
import org.irex.forsah.service.SyncConfigurationService;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

/**
 * REST controller for connect and send evets to the client.
 */
@RestController
@RequestMapping("/api/sync-configuration")
@Transactional
public class SyncConfigurationResource {
    
    private final SyncConfigurationService syncConfigurationService;
    private final String SURVEYS_SYNC_PROCESS = "surveys-sync-process";
    private final String REPLIES_SYNC_PROCESS = "replies-sync-process";

    public SyncConfigurationResource(SyncConfigurationService syncConfigurationService) {
        this.syncConfigurationService = syncConfigurationService;
    }

    @GetMapping("/status")
    public SyncConfiguration getStatus() {
        return syncConfigurationService.getOne();
    }

    @GetMapping("/is-running/{serviceName}")
    public Boolean isRunning(@PathVariable String serviceName) {
        switch (serviceName) {
            case SURVEYS_SYNC_PROCESS:
                return syncConfigurationService.isRunning_SurveysSyncStatus();
            case REPLIES_SYNC_PROCESS:
                return syncConfigurationService.isRunning_RepliesSyncStatus();
            default:
                throw new IllegalArgumentException("Service name not valid: " + serviceName);
        }
    }

    @PatchMapping("/set-status/{serviceName}")
    public void setStatus(@PathVariable String serviceName, @RequestBody Boolean status) {
        switch (serviceName) {
            case SURVEYS_SYNC_PROCESS:
                syncConfigurationService.setSurveysSyncStatus(status);
                break;
            case REPLIES_SYNC_PROCESS:
                syncConfigurationService.setRepliesSyncStatus(status);
                break;
            default:
                throw new IllegalArgumentException("Service name not valid: " + serviceName);
        }
    }


}
