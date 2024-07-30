package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;

import java.io.IOException;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.repository.AccreditationBodyRepository;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.ProgramLevelRepository;
import org.irex.forsah.repository.RegionRepository;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.service.InstitutionService;
import org.irex.forsah.service.dto.InstitutionDeleteableResponseDTO;
import org.irex.forsah.service.dto.InstitutionHasAllSectionsApprovedDTO;
import org.irex.forsah.service.dto.InstitutionItemListDTO;
import org.irex.forsah.service.dto.InstitutionMiniDTO;
import org.irex.forsah.web.rest.errors.BadRequestAlertException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import tech.jhipster.web.util.HeaderUtil;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.Institution}.
 */
@RestController
@RequestMapping("/api/institutions")
@Transactional
public class InstitutionResource {

    private final Logger log = LoggerFactory.getLogger(InstitutionResource.class);

    private static final String ENTITY_NAME = "institution";
    private static final double MAX_FILE_SIZE = 1.5 * 1024 * 1024; // 1.5 MB
    private static final String[] ALLOWED_MIME_TYPES = {"image/jpeg", "image/png", "image/gif"};

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final InstitutionRepository institutionRepository;
    private final InstitutionService institutionService;
    public InstitutionResource(InstitutionRepository institutionRepository,
                               InstitutionService institutionService, AccreditationBodyRepository accreditationBodyRepository, ProgramLevelRepository programLevelRepository, RegionRepository regionRepository) {
        this.institutionRepository = institutionRepository;
        this.institutionService = institutionService;
    }

    /**
     * {@code POST  /institutions} : Create a new institution.
     *
     * @param institution the institution to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new institution, or with status {@code 400 (Bad Request)} if the institution has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<Institution> createInstitution(
        @Valid @RequestPart("institution") Institution institution, 
        @RequestPart(value = "logo", required = false) MultipartFile logoFile
    ) throws URISyntaxException, IOException {
        log.debug("REST request to save Institution : {}", institution);
        if (institution.getId() != null) {
            throw new BadRequestAlertException("A new institution cannot already have an ID", ENTITY_NAME, "idexists");
        }
        if (institution.getGovernorate().getId() == null) {
            institution.setGovernorate(null);
        }
        
        validateFile(logoFile);
        Institution result = institutionService.saveInstitution(institution, logoFile);
        return ResponseEntity
            .created(new URI("/api/institutions/" + result.getId()))
            .headers(HeaderUtil.createAlert(applicationName, "irexForsahApp.institution.created", institution.getName()))
            .body(result);
    }

    /**
     * {@code PUT  /institutions/:id} : Updates an existing institution.
     *
     * @param id the id of the institution to save.
     * @param institution the institution to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated institution,
     * or with status {@code 400 (Bad Request)} if the institution is not valid,
     * or with status {@code 500 (Internal Server Error)} if the institution couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     * @throws IOException 
     */
    @PutMapping("/{id}")
    public ResponseEntity<Institution> updateInstitution(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestPart("institution") Institution institution,
        @RequestPart(value = "logo", required = false) MultipartFile logoFile
    ) throws URISyntaxException, IOException {
        log.debug("REST request to update Institution : {}, {}", id, institution);
        if (institution.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, institution.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!institutionRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }
        if (institution.getGovernorate().getId() == null) {
            institution.setGovernorate(null);
        }
        
        validateFile(logoFile);
        Institution result = institutionService.saveInstitution(institution, logoFile);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createAlert(applicationName, "irexForsahApp.institution.updated", institution.getName()))
            .body(result);
    }

    private void validateFile(MultipartFile pFile) {
        if (pFile != null) {
            if (pFile.getSize() > MAX_FILE_SIZE) {
                throw new BadRequestAlertException("File size exceeds the maximum limit of 3MB", "institution", "institutions.file.exceedsSize");
            }
    
            boolean isValidMimeType = false;
            for (String mimeType : ALLOWED_MIME_TYPES) {
                if (mimeType.equals(pFile.getContentType())) {
                    isValidMimeType = true;
                    break;
                }
            }
    
            if (!isValidMimeType) {
                throw new BadRequestAlertException("Invalid file type.", "institution", "institutions.file.invalidType");
            }
        }        
    }

    /**
     * {@code PATCH  /institutions/:id} : Partial updates given fields of an existing institution, field will ignore if it is null
     *
     * @param id the id of the institution to save.
     * @param institution the institution to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated institution,
     * or with status {@code 400 (Bad Request)} if the institution is not valid,
     * or with status {@code 404 (Not Found)} if the institution is not found,
     * or with status {@code 500 (Internal Server Error)} if the institution couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<Institution> partialUpdateInstitution(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody Institution institution
    ) throws URISyntaxException {
        log.debug("REST request to partial update Institution partially : {}, {}", id, institution);
        if (institution.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, institution.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!institutionRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<Institution> result = institutionRepository
            .findById(institution.getId())
            .map(existingInstitution -> {
                if (institution.getName() != null) {
                    existingInstitution.setName(institution.getName());
                }
                if (institution.getComment() != null) {
                    existingInstitution.setComment(institution.getComment());
                }
                if (institution.getLogo() != null) {
                    existingInstitution.setLogo(institution.getLogo());
                }
                if (institution.getAddress() != null) {
                    existingInstitution.setAddress(institution.getAddress());
                }
                if (institution.getOtherLocations() != null) {
                    existingInstitution.setOtherLocations(institution.getOtherLocations());
                }
                if (institution.getFocalPointName() != null) {
                    existingInstitution.setFocalPointName(institution.getFocalPointName());
                }
                if (institution.getEmail() != null) {
                    existingInstitution.setEmail(institution.getEmail());
                }
                if (institution.getMobilePhone() != null) {
                    existingInstitution.setMobilePhone(institution.getMobilePhone());
                }
                if (institution.getTelephone() != null) {
                    existingInstitution.setTelephone(institution.getTelephone());
                }
                if (institution.getYearEstablishment() != null) {
                    existingInstitution.setYearEstablishment(institution.getYearEstablishment());
                }
                if (institution.getTotalSurfaceArea() != null) {
                    existingInstitution.setTotalSurfaceArea(institution.getTotalSurfaceArea());
                }
                if (institution.getNumberPrograms() != null) {
                    existingInstitution.setNumberPrograms(institution.getNumberPrograms());
                }
                if (institution.getNumberFullTimeStudents() != null) {
                    existingInstitution.setNumberFullTimeStudents(institution.getNumberFullTimeStudents());
                }
                if (institution.getNumberPartTimeStudents() != null) {
                    existingInstitution.setNumberPartTimeStudents(institution.getNumberPartTimeStudents());
                }
                if (institution.getAgeGroups() != null) {
                    existingInstitution.setAgeGroups(institution.getAgeGroups());
                }

                return existingInstitution;
              })
            .map(institutionRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, institution.getId().toString())
        );
    }

    /**
     * {@code GET  /institutions} : get all the institutions.
     *
     * @param eagerload flag to eager load entities from relationships (This is applicable for many-to-many).
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of institutions in body.
     */
    @GetMapping("")
    public List<Institution> getAllInstitutions(
        @RequestParam(name = "eagerload", required = false, defaultValue = "true") boolean eagerload
    ) {
        log.debug("REST request to get all Institutions");
        if (eagerload) {
            return institutionRepository.findAllWithEagerRelationships();
        } else {
            return institutionRepository.findAll();
        }
    }

    @GetMapping("/all-by-user-rol-to-list/{username}")
    public List<InstitutionItemListDTO> getAllInstitutions(@PathVariable("username") String username) {
        return institutionService.getAllInstitutionsToList(username);
    }

    @GetMapping("/all-by-user-rol/{username}")
    public List<InstitutionMiniDTO> getAllInstitutionsByUserRol(@PathVariable("username") String username) {
        return institutionService.getInstitutionsByUserRol(username);
    }

    @GetMapping("/all-by-user/{username}")
    public List<Institution> getAllInstitutionsByUserId(
        @RequestParam(name = "eagerload", required = false, defaultValue = "true") boolean eagerload,
        @PathVariable("username") String username
    ) {
        return institutionService.getInstitutionsByUser(username);
    }

    /**
     * {@code GET  /institutions/:id} : get the "id" institution.
     *
     * @param id the id of the institution to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the institution, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<Institution> getInstitution(@PathVariable("id") Long id) {
        log.debug("REST request to get Institution : {}", id);
        Optional<Institution> institution = institutionRepository.findOneWithEagerRelationships(id);
        return ResponseUtil.wrapOrNotFound(institution);
    }

    
    @GetMapping("/is-deleteable/{id}")
    public ResponseEntity<InstitutionDeleteableResponseDTO> checkInstitutionDeleteable(@PathVariable("id") Long id) {
        Optional<Institution> institution = institutionRepository.findById(id);
        if (institution.isPresent()) {
            return ResponseEntity.ok().body(institutionService.isDeleteable(id));
        } else {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * {@code DELETE  /institutions/:id} : delete the "id" institution.
     *
     * @param id the id of the institution to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasAnyAuthority('" + AuthoritiesConstants.ADMIN + "', '" + AuthoritiesConstants.IREX_ADMIN +"', '" + AuthoritiesConstants.TVET_ADMIN + "')")
    public ResponseEntity<Void> deleteInstitution(@PathVariable("id") Long id) {
        log.debug("REST request to delete Institution : {}", id);

        try {
            institutionService.deleteInstitution(id);
            return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
        } catch (Exception e) {
            throw new BadRequestAlertException("This institution cannot be deleted", ENTITY_NAME, "institution.not.deleteable");
        }  
    }

    @PostMapping("/check-all-forms-approved-by-year")
    public ResponseEntity<List<InstitutionHasAllSectionsApprovedDTO>> checkAllFormsAreApprovedByYear(
            @RequestBody FormApprovalRequest request) {
        List<InstitutionHasAllSectionsApprovedDTO> response = institutionService.checkAllFormsByYearAreApproved(request.getInstitutionsIds(), request.getYear());
        return ResponseEntity.ok(response);
    }

    private static class FormApprovalRequest {
        private int year;
        private List<Long> institutionsIds;

        //#region Getters
        public int getYear() {
            return year;
        }

        public List<Long> getInstitutionsIds() {
            return institutionsIds;
        }
        //#endregion
    }


}


