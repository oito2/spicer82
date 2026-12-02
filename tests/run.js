// Minimal test runner for gjs (CJS), with no dependencies. Run from the repository
// root: `gjs tests/run.js [filter]`.
//
// Each spice under spices/<kind>/<uuid>/files/<uuid> is linked into tmp/<kind>/<uuid>
// and tmp/ is put on the search path, so tests import spice code exactly the way
// Cinnamon does: imports.applets['<uuid>'].<module>.
//
// Test files (*.test.js under tests/) use the globals describe, it and assert.

const { Gio, GLib } = imports.gi;
const System = imports.system;

const ROOT = GLib.get_current_dir();
const filter = ARGV[0] || '';

function children(path) {
    const dir = Gio.File.new_for_path(path);
    if (!dir.query_exists(null))
        return [];
    const names = [];
    const it = dir.enumerate_children('standard::name,standard::type', Gio.FileQueryInfoFlags.NONE, null);
    let info;
    while ((info = it.next_file(null)) !== null)
        names.push([info.get_name(), info.get_file_type() === Gio.FileType.DIRECTORY]);
    return names.sort();
}

function linkSpices() {
    const tmp = GLib.build_filenamev([ROOT, 'tmp']);
    for (const kind of ['applets', 'extensions']) {
        const target = GLib.build_filenamev([tmp, kind]);
        GLib.mkdir_with_parents(target, 0o755);
        for (const [uuid, isDir] of children(GLib.build_filenamev([ROOT, 'spices', kind]))) {
            const files = GLib.build_filenamev([ROOT, 'spices', kind, uuid, 'files', uuid]);
            if (!isDir || !GLib.file_test(files, GLib.FileTest.IS_DIR))
                continue;
            const link = Gio.File.new_for_path(GLib.build_filenamev([target, uuid]));
            if (!link.query_exists(null))
                link.make_symbolic_link(files, null);
        }
    }
    imports.searchPath.unshift(tmp);
}

function findTests(path, found = []) {
    for (const [name, isDir] of children(path)) {
        const full = GLib.build_filenamev([path, name]);
        if (isDir)
            findTests(full, found);
        else if (name.endsWith('.test.js') && full.includes(filter))
            found.push(full);
    }
    return found;
}

function format(value) {
    try {
        return JSON.stringify(value);
    } catch {
        return String(value);
    }
}

class AssertionError extends Error {}

const assert = {
    ok(value, message) {
        if (!value)
            throw new AssertionError(message || `expected a truthy value, got ${format(value)}`);
    },
    equal(actual, expected, message) {
        if (actual !== expected)
            throw new AssertionError(message || `expected ${format(expected)}, got ${format(actual)}`);
    },
    deepEqual(actual, expected, message) {
        if (format(actual) !== format(expected))
            throw new AssertionError(message || `expected ${format(expected)}, got ${format(actual)}`);
    },
    throws(fn, message) {
        try {
            fn();
        } catch {
            return;
        }
        throw new AssertionError(message || 'expected the function to throw');
    },
};

const results = { passed: 0, failed: 0 };
const prefix = [];

function describe(name, body) {
    prefix.push(name);
    try {
        body();
    } finally {
        prefix.pop();
    }
}

function it(name, body) {
    const title = [...prefix, name].join(' › ');
    try {
        body();
        results.passed++;
        print(`ok - ${title}`);
    } catch (e) {
        results.failed++;
        print(`not ok - ${title}\n  ${e.message}`);
        if (!(e instanceof AssertionError) && e.stack)
            print(e.stack.replace(/^/gm, '    '));
    }
}

linkSpices();
for (const file of findTests(GLib.build_filenamev([ROOT, 'tests']))) {
    const [, bytes] = GLib.file_get_contents(file);
    const source = new TextDecoder().decode(bytes);
    print(`# ${file.slice(ROOT.length + 1)}`);
    // eslint-disable-next-line no-new-func
    new Function('describe', 'it', 'assert', source)(describe, it, assert);
}

print(`# passed ${results.passed}, failed ${results.failed}`);
System.exit(results.failed > 0 ? 1 : 0);
