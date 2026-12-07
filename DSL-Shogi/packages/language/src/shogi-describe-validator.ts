import type {  ValidationChecks } from 'langium';
import type { ShogiDescribeAstType } from './generated/ast.js';
import type { ShogiDescribeServices } from './shogi-describe-module.js';

/**
 * Register custom validation checks.
 */
export function registerValidationChecks(services: ShogiDescribeServices) {
    const registry = services.validation.ValidationRegistry;
    const validator = services.validation.ShogiDescribeValidator;
    const checks: ValidationChecks<ShogiDescribeAstType> = {
       
    };
    registry.register(checks, validator);
}

/**
 * Implementation of custom validations.
 */
export class ShogiDescribeValidator {
/*
    checkPersonStartsWithCapital(person: Person, accept: ValidationAcceptor): void {
        if (person.name) {
            const firstChar = person.name.substring(0, 1);
            if (firstChar.toUpperCase() !== firstChar) {
                accept('warning', 'Person name should start with a capital.', { node: person, property: 'name' });
            }
        }
    }
*/
}
