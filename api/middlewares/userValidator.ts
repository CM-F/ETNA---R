import { Request, Response, NextFunction } from "express";
import { body } from "express-validator";

export const validatePhoneNumber = body("phoneNumber")
  .optional()
  .matches(/^\+?[1-9]\d{1,14}$/) //format International E.164   
  .withMessage("Invalid phone number format");