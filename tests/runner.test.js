// Checks the runner itself, so `make test-js` has something to run before the first spice.
describe('runner', () => {
    it('compares values', () => {
        assert.equal(1 + 1, 2);
        assert.deepEqual({ a: [1, 2] }, { a: [1, 2] });
        assert.ok('non-empty');
    });

    it('detects throwing functions', () => {
        assert.throws(() => {
            throw new Error('boom');
        });
    });

    it('puts tmp/ on the search path for spice imports', () => {
        assert.ok(imports.searchPath.some(path => path.endsWith('/tmp')));
    });
});
