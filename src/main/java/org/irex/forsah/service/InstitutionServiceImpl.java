package org.irex.forsah.service;

import org.irex.forsah.domain.Institution;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.service.interfaces.InstitutionService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class InstitutionServiceImpl implements InstitutionService {

    private final InstitutionRepository institutionRepository;

    public InstitutionServiceImpl(InstitutionRepository institutionRepository) {
        this.institutionRepository = institutionRepository;
    }

    @Override
    public Institution save(Institution institution) {
        return institutionRepository.save(institution);
    }

    @Override
    public Optional<Institution> partialUpdate(Institution institution) {
        return institutionRepository
            .findById(institution.getId())
            .map(existingInstitution -> {
                if (institution.getName() != null) {
                    existingInstitution.setName(institution.getName());
                }
                if (institution.getComment() != null) {
                    existingInstitution.setComment(institution.getComment());
                }

                return existingInstitution;
            })
            .map(institutionRepository::save);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Institution> findAll() {
        return institutionRepository.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Institution> findOne(Long id) {
        return institutionRepository.findOneWithEagerRelationships(id);
    }

    @Override
    public void delete(Long id) {
        institutionRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Institution> findAllWithEagerRelationships() {
        return institutionRepository.findAllWithEagerRelationships();
    }

    @Override
    @Transactional(readOnly = true)
    public List<Institution> findAllWithEagerRelationshipsByUser(String username) {
       // return institutionRepository.findAllWithEagerRelationshipsByUser(username);
        return null;
    }
}
