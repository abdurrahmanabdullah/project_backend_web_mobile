// src/utils/string-utils.service.ts

import { Injectable } from '@nestjs/common';
import { camelCase, kebabCase, snakeCase, startCase } from 'lodash';
import * as pluralize from 'pluralize';

@Injectable()
export class StringUtilsService {
  /**
   * Convert a string to its singular form
   * Example: "apples" -> "apple"
   * @param str The input string
   * @returns The singularized string
   */
  singular(str: string): string {
    return pluralize.singular(str);
  }

  /**
   * Convert a string to its plural form
   * Example: "apple" -> "apples"
   * @param str The input string
   * @returns The pluralized string
   */
  plural(str: string): string {
    return pluralize.plural(str);
  }

  /**
   * Convert a string to camelCase
   * Example: "hello world" -> "helloWorld"
   * @param str The input string
   * @returns The camelCase string
   */
  toCamelCase(str: string): string {
    return camelCase(str);
  }

  /**
   * Convert a string to PascalCase
   * Example: "hello world" -> "HelloWorld"
   * @param str The input string
   * @returns The PascalCase string
   */
  toPascalCase(str: string): string {
    return startCase(camelCase(str)).replace(/ /g, '');
  }

  /**
   * Convert a string to kebab-case (param-case)
   * Example: "HelloWorld" -> "hello-world"
   * @param str The input string
   * @returns The kebab-case string
   */
  toKebabCase(str: string): string {
    return kebabCase(str);
  }

  /**
   * Convert a string to snake_case
   * Example: "HelloWorld" -> "hello_world"
   * @param str The input string
   * @returns The snake_case string
   */
  toSnakeCase(str: string): string {
    return snakeCase(str);
  }

  randomString(length: number): string {
    const characters =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < length; i++) {
      result += characters.charAt(
        Math.floor(Math.random() * characters.length),
      );
    }
    return result;
  }
}
