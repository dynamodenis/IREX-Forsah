package org.irex.forsah.web.rest;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import java.util.*;
import org.apache.commons.lang3.StringUtils;
import org.irex.forsah.domain.Authority;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.UserRepository;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.security.SecurityUtils;
import org.irex.forsah.service.MailService;
import org.irex.forsah.service.UserService;
import org.irex.forsah.service.dto.AdminUserDTO;
import org.irex.forsah.service.dto.PasswordChangeDTO;
import org.irex.forsah.web.rest.errors.*;
import org.irex.forsah.web.rest.vm.KeyAndPasswordVM;
import org.irex.forsah.web.rest.vm.ManagedUserVM;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;

/**
 * REST controller for managing the current user's account.
 */
@RestController
@RequestMapping("/api")
public class AccountResource {

    public static final String CODE_USER_DOES_NOT_EXIST = "C07-003";
    public static final String CODE_USER_DISABLED_NEED_VALIDATE_MAIL  = "C07-007";
    public static final String CODE_USER_DISABLED  = "C07-009";
    public static final String CODE_USER_ACTIVE  = "C07-012";

    private static class AccountResourceException extends RuntimeException {

        private AccountResourceException(String message) {
            super(message);
        }
    }

    @Value("${spring.underTest}")
    private Boolean underTest;

    private final Logger log = LoggerFactory.getLogger(AccountResource.class);

    private final UserRepository userRepository;
    private final UserService userService;
    private final MailService mailService;

    public AccountResource(UserRepository userRepository,
                            UserService userService,
                            MailService mailService) {
        this.userRepository = userRepository;
        this.userService = userService;
        this.mailService = mailService;
    }
    

    /**
     * {@code GET  /account/activate} : activate the registered user.
     *
     * @param key the activation key.
     * @throws RuntimeException {@code 500 (Internal Server Error)} if the user couldn't be activated.
     */
    @GetMapping("/account/activate")
    public void activateAccount(@RequestParam(value = "key") String key) {
        Optional<User> user = userService.activateRegistration(key);
        if (!user.isPresent()) {
            throw new AccountResourceException("No user was found for this activation key");
        }
    }


    /**
     * {@code GET  /account} : get the current user.
     *
     * @return the current user.
     * @throws RuntimeException {@code 500 (Internal Server Error)} if the user couldn't be returned.
     */
    @GetMapping("/account")
    public AdminUserDTO getAccount() {
        return userService
            .getUserWithAuthorities()
            .map(AdminUserDTO::new)
            .orElseThrow(() -> new AccountResourceException("User could not be found"));
    }

    /**
     * {@code POST  /account} : update the current user information.
     *
     * @param userDTO the current user information.
     * @throws EmailAlreadyUsedException {@code 400 (Bad Request)} if the email is already used.
     * @throws RuntimeException {@code 500 (Internal Server Error)} if the user login wasn't found.
     */
    @PostMapping("/account")
    public void saveAccount(@Valid @RequestBody AdminUserDTO userDTO) {
        String userLogin = SecurityUtils
            .getCurrentUserLogin()
            .orElseThrow(() -> new AccountResourceException("Current user login not found"));
        Optional<User> existingUser = userRepository.findOneByEmailIgnoreCase(userDTO.getEmail());
        if (existingUser.isPresent() && (!existingUser.orElseThrow().getLogin().equalsIgnoreCase(userLogin))) {
            throw new EmailAlreadyUsedException();
        }
        Optional<User> user = userRepository.findOneByLogin(userLogin);
        if (!user.isPresent()) {
            throw new AccountResourceException("User could not be found");
        }
        userService.updateUser(
            userDTO.getFirstName(),
            userDTO.getLastName(),
            userDTO.getEmail(),
            userDTO.getLangKey(),
            userDTO.getImageUrl()
        );
    }

    /**
     * {@code POST  /account/change-password} : changes the current user's password.
     *
     * @param passwordChangeDto current and new password.
     * @throws InvalidPasswordException {@code 400 (Bad Request)} if the new password is incorrect.
     */
    @PostMapping(path = "/account/change-password")
    public void changePassword(@RequestBody PasswordChangeDTO passwordChangeDto) {
        if (isPasswordLengthInvalid(passwordChangeDto.getNewPassword())) {
            throw new InvalidPasswordException();
        }
        userService.changePassword(passwordChangeDto.getCurrentPassword(), passwordChangeDto.getNewPassword());
    }

    /**
     * {@code POST   /account/reset-password/init} : Send an email to reset the password of the user.
     *
     * @param mail the mail of the user.
     */
    @PostMapping(path = "/account/reset-password/init")
    public void requestPasswordReset(@RequestBody String mail, HttpServletRequest request) {
        boolean doReset = true;
        Optional<User> user = userService.requestPasswordReset(mail);
        if (user.isPresent()) {
            String usernameRequester = request.getRemoteUser();
            User userEntity = user.orElseThrow();
            if (userEntity.getLogin() != usernameRequester) {
                List<String> requestUserRoles = AuthenticateController.getCurrentUserRoles();
                if (requestUserRoles.contains(AuthoritiesConstants.TVET_ADMIN)) {
                    Authority rolTVETDataCollector = new Authority(AuthoritiesConstants.TVET_USER);
                    boolean isTVETDataCollector = userEntity.getAuthorities().contains(rolTVETDataCollector);
                    doReset = isTVETDataCollector;
                } else if (requestUserRoles.contains(AuthoritiesConstants.IREX_ADMIN)) {
                    boolean isIREXDataCollector = userEntity.getAuthorities().contains(new Authority(AuthoritiesConstants.IREX_USER));
                    boolean isTVETAdmin = userEntity.getAuthorities().contains(new Authority(AuthoritiesConstants.TVET_ADMIN));
                    doReset = isIREXDataCollector || isTVETAdmin;
                }
            }

            if (!isUnderTesting() && doReset) {
                mailService.sendPasswordResetMail(userEntity);
            }
        } else {
            // Pretend the request has been successful to prevent checking which emails really exist
            // but log that an invalid attempt has been made
            log.warn("Password reset requested for non existing mail");
        }
    }

    /**
     * {@code POST   /account/reset-password/finish} : Finish to reset the password of the user.
     *
     * @param keyAndPassword the generated key and the new password.
     * @throws InvalidPasswordException {@code 400 (Bad Request)} if the password is incorrect.
     * @throws RuntimeException {@code 500 (Internal Server Error)} if the password could not be reset.
     */
    @PostMapping(path = "/account/reset-password/finish")
    public void finishPasswordReset(@RequestBody KeyAndPasswordVM keyAndPassword) {
        if (isPasswordLengthInvalid(keyAndPassword.getNewPassword())) {
            throw new InvalidPasswordException();
        }
        Optional<User> user = userService.completePasswordReset(keyAndPassword.getNewPassword(), keyAndPassword.getKey());

        if (!user.isPresent()) {
            throw new AccountResourceException("No user was found for this reset key");
        }
    }

    private static boolean isPasswordLengthInvalid(String password) {
        return (
            StringUtils.isEmpty(password) ||
            password.length() < ManagedUserVM.PASSWORD_MIN_LENGTH ||
            password.length() > ManagedUserVM.PASSWORD_MAX_LENGTH
        );
    }

    public boolean isUnderTesting() {
        return underTest;
    }
}
