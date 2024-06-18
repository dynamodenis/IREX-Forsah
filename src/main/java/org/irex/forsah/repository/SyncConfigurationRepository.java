package org.irex.forsah.repository;

import org.irex.forsah.domain.SyncConfiguration;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Spring Data JPA repository for the ProgramLevel entity.
 */
@SuppressWarnings("unused")
@Repository
public interface SyncConfigurationRepository extends JpaRepository<SyncConfiguration, Long> {
    
    @Query("SELECT sc FROM SyncConfiguration sc")
    Page<SyncConfiguration> findFirst(Pageable pageable);
}
