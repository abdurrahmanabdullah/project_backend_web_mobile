import { applyDecorators } from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiOperation,
  ApiParam,
  ApiQuery,
  ApiResponse,
  ApiTags,
} from '@nestjs/swagger';

/** Example value for a response, one object or a list. */
type Example = Record<string, unknown> | Record<string, unknown>[];

const errorResponse = (status: number, message: string, error: string) =>
  ApiResponse({
    status,
    description: message,
    schema: { example: { message, error, statusCode: status } },
  });

const okResponse = (status: number, description: string, example: Example) =>
  ApiResponse({ status, description, schema: { example } });

const badRequest = () =>
  ApiResponse({
    status: 400,
    description: 'A field has the wrong type or is not allowed',
    schema: {
      example: {
        message: ['name must be a string'],
        error: 'Bad Request',
        statusCode: 400,
      },
    },
  });

const idParam = (name: string) =>
  ApiParam({ name: 'id', description: `ID of the ${name}`, format: 'uuid' });

/** For the whole controller: menu group, login token and the 401 response. */
export const ApiProtected = (tag: string) =>
  applyDecorators(
    ApiTags(tag),
    ApiBearerAuth(),
    errorResponse(401, 'Authentication required', 'Unauthorized'),
  );

/** GET that returns one page of records. */
export const ApiList = (names: string, example: Example) =>
  applyDecorators(
    ApiOperation({ summary: `List ${names}` }),
    ApiQuery({
      name: 'page',
      required: false,
      type: Number,
      description: 'Page number, 1 if left out',
    }),
    ApiQuery({
      name: 'limit',
      required: false,
      type: Number,
      description: 'Records per page, 10 if left out',
    }),
    okResponse(200, `One page of ${names}`, [example] as Example),
    badRequest(),
  );

/** GET that returns data without needing input. */
export const ApiRead = (
  summary: string,
  example: Example,
  description?: string,
) =>
  applyDecorators(
    ApiOperation({ summary, description }),
    okResponse(200, 'Success', example),
  );

/** GET that returns the record shown in an edit form. */
export const ApiEditForm = (name: string, example: Example) =>
  applyDecorators(
    ApiOperation({
      summary: `Get data for the edit ${name} form`,
      description:
        'Known issue: the ID is ignored and the first record is returned.',
    }),
    idParam(name),
    okResponse(200, 'Data for the form', example),
    errorResponse(404, `No ${name} exists`, 'Not Found'),
  );

/** POST that saves a new record. */
export const ApiCreate = (name: string, example: Example) =>
  applyDecorators(
    ApiOperation({ summary: `Create a ${name}` }),
    okResponse(201, `The new ${name}`, example),
    badRequest(),
  );

/** POST that saves the site settings. */
export const ApiSaveSettings = (example: Example) =>
  applyDecorators(
    ApiOperation({
      summary: 'Save the site settings',
      description:
        'Known issue: this adds a new record instead of updating the current one.',
    }),
    okResponse(201, 'The saved settings', example),
    badRequest(),
    errorResponse(404, 'Setting not found', 'Not Found'),
  );

/** PUT that changes a record. */
export const ApiUpdate = (name: string) =>
  applyDecorators(
    ApiOperation({ summary: `Update a ${name}` }),
    idParam(name),
    okResponse(200, 'Updated. The record itself is not returned.', {
      generatedMaps: [],
      raw: [],
      affected: 1,
    }),
    badRequest(),
    errorResponse(404, `The ${name} was not found`, 'Not Found'),
  );

/** DELETE that removes a record. */
export const ApiRemove = (name: string, example: Example) =>
  applyDecorators(
    ApiOperation({
      summary: `Delete a ${name}`,
      description: 'The record is deleted permanently.',
    }),
    idParam(name),
    okResponse(200, `The deleted ${name}, without its ID`, example),
    errorResponse(404, `The ${name} was not found`, 'Not Found'),
  );
