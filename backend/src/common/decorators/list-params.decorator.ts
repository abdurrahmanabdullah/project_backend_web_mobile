import {
  createParamDecorator,
  ExecutionContext,
  ValidationPipe,
} from '@nestjs/common';

const fromQueryOrBody = createParamDecorator(
  (_data: unknown, ctx: ExecutionContext) => {
    const request = ctx.switchToHttp().getRequest();
    return { ...request.body, ...request.query };
  },
);

/**
 * Reads list options such as page and limit from the query string.
 * The request body still works, because the website sends them there.
 */
export const ListParams = () =>
  fromQueryOrBody(
    new ValidationPipe({
      whitelist: true,
      transform: true,
      validateCustomDecorators: true,
      validationError: { target: false },
    }),
  );
