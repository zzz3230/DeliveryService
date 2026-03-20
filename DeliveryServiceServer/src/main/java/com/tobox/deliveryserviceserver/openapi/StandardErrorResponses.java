package com.tobox.deliveryserviceserver.openapi;

import com.tobox.deliveryserviceserver.exceptions.ClientException;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;

import java.lang.annotation.*;

@Target({ ElementType.METHOD })
@Retention(RetentionPolicy.RUNTIME)
@Documented
@ApiResponses({}) // пустая мета-аннотация — будем ссылаться через OpenAPI Components
public @interface StandardErrorResponses {
    /**
     * Класс ошибки для всех не-200 кодов.
     */
    Class<?> errorClass() default ClientException.class;

    /**
     * Коды ошибок, по умолчанию 401, 403, 500
     */
    int[] codes() default {401, 403, 500};
}
