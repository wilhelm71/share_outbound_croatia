/*
 * Copyright (C) 2023-2025 Philip Helger (www.helger.com)
 * philip[at]helger[dot]com
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *         http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package com.helger.phase4.hredeliverystandalone.controller;

import org.slf4j.Logger;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RestController;

import com.helger.phase4.logging.Phase4LoggerFactory;

/**
 * This is the primary REST controller for Health.
 *
 */
@RestController
public class HealthController
{
  private static final Logger LOGGER = Phase4LoggerFactory.getLogger(HealthController.class);

  @GetMapping (path = "/api/health/check", produces = MediaType.APPLICATION_JSON_VALUE)
  public String checkHealth()
  {
    LOGGER.info ("Health check called");
    return "{\"status\":\"OK\"}";
  }

}
