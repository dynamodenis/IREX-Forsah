package org.irex.forsah.service;

import org.irex.forsah.domain.SyncConfiguration;
import org.irex.forsah.repository.SyncConfigurationRepository;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.data.domain.Pageable;



/**
 * Service for SyncConfiguration.
 */
@Service
public class SyncConfigurationService {

    private final SyncConfigurationRepository syncConfigurationRepository;

    public SyncConfigurationService(SyncConfigurationRepository syncConfigurationRepository) {
        this.syncConfigurationRepository = syncConfigurationRepository;
    }

    public SyncConfiguration getOne() {
        Pageable pageable = PageRequest.of(0, 1); // get only first row
        return syncConfigurationRepository.findFirst(pageable)
                .stream()
                .findFirst()
                .orElse(null);
    }

    public boolean isRunning_SurveysSyncStatus() {
        SyncConfiguration syncConfiguration = getOne();
        return syncConfiguration != null && syncConfiguration.getSurveysSyncStatus();
    }

    public boolean isRunning_RepliesSyncStatus() {
        SyncConfiguration syncConfiguration = getOne();
        return syncConfiguration != null && syncConfiguration.getRepliesSyncStatus();
    }

    public void setSurveysSyncStatus(boolean status) {
        SyncConfiguration syncConfiguration = getOne();
        if (syncConfiguration != null) {
            syncConfiguration.setSurveysSyncStatus(status);
            syncConfigurationRepository.save(syncConfiguration);
        }
    }

    public void setRepliesSyncStatus(boolean status) {
        SyncConfiguration syncConfiguration = getOne();
        if (syncConfiguration != null) {
            syncConfiguration.setRepliesSyncStatus(status);
            syncConfigurationRepository.save(syncConfiguration);
        }
    }
}
