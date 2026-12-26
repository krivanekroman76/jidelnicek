'use strict';

// Firestore security rules tests for "jidelnicek".
// Written from the INTENDED specification (families, members, invites, users, family recipes),
// not from the current firestore.rules. A failing test means the rules deviate from the spec
// (or the spec needs an update): decide which one, never just delete the test.
//
// Run through the emulator:  npm test   (needs Node 20+, Firebase CLI and Java 11+)

const fs = require('node:fs');
const path = require('node:path');
const { describe, it, before, after, beforeEach } = require('node:test');
const {
  initializeTestEnvironment,
  assertFails,
  assertSucceeds,
} = require('@firebase/rules-unit-testing');

// The library returns either a compat Firestore (db.collection exists) or a modular one,
// depending on its version. This tiny adapter lets the tests run with both.
let modular = null;
try {
  modular = require('firebase/firestore');
} catch (_) {
  // compat only
}
const isCompat = (db) => typeof db.collection === 'function';

const fx = {
  get: (db, p) => (isCompat(db) ? db.doc(p).get() : modular.getDoc(modular.doc(db, p))),
  list: (db, c) => (isCompat(db) ? db.collection(c).get() : modular.getDocs(modular.collection(db, c))),
  set: (db, p, data) => (isCompat(db) ? db.doc(p).set(data) : modular.setDoc(modular.doc(db, p), data)),
  update: (db, p, data) => (isCompat(db) ? db.doc(p).update(data) : modular.updateDoc(modular.doc(db, p), data)),
  del: (db, p) => (isCompat(db) ? db.doc(p).delete() : modular.deleteDoc(modular.doc(db, p))),
  batch: (db) => {
    if (isCompat(db)) {
      const b = db.batch();
      return {
        set: (p, d) => b.set(db.doc(p), d),
        update: (p, d) => b.update(db.doc(p), d),
        del: (p) => b.delete(db.doc(p)),
        commit: () => b.commit(),
      };
    }
    const b = modular.writeBatch(db);
    return {
      set: (p, d) => b.set(modular.doc(db, p), d),
      update: (p, d) => b.update(modular.doc(db, p), d),
      del: (p) => b.delete(modular.doc(db, p)),
      commit: () => b.commit(),
    };
  },
};

const PROJECT_ID = 'demo-jidelnicek';
const RULES_PATH = path.resolve(__dirname, '../../firestore.rules');

// Timestamps are plain Dates. If the rules insist on server timestamps (request.time),
// change this single helper to return a server timestamp sentinel.
const ts = () => new Date();
const inDays = (d) => new Date(Date.now() + d * 24 * 3600 * 1000);

const CODE_OK = 'ABCDE23456'; // valid invite for family f1
const CODE_EXPIRED = 'EXPIRED234'; // expired invite for family f1
const CODE_F2 = 'OTHERFAM23'; // valid invite for family f2

const member = (role, extra = {}) => ({
  role,
  displayName: 'Name',
  photoUrl: null,
  joinedAt: ts(),
  ...extra,
});

// Mirror this with what the app really writes for a shared recipe.
const sampleRecipe = (extra = {}) => ({
  id: 'r1',
  schemaVersion: 1,
  title: 'Svíčková',
  description: 'Test recipe',
  servings: 4,
  courses: ['lunch'],
  tags: [],
  ingredients: [{ name: 'Hovězí zadní', amount: 800, unit: 'g' }],
  steps: [{ text: 'Uvař.' }],
  createdAt: ts(),
  ...extra,
});

let testEnv;

const as = (uid) =>
  uid ? testEnv.authenticatedContext(uid).firestore() : testEnv.unauthenticatedContext().firestore();

async function seed() {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    for (const uid of ['alice', 'bob', 'carol', 'dave', 'erin']) {
      const familyId = ['alice', 'bob', 'erin'].includes(uid) ? 'f1' : uid === 'dave' ? 'f2' : null;
      await fx.set(db, `users/${uid}`, {
        displayName: uid,
        photoUrl: null,
        createdAt: ts(),
        lastLoginAt: ts(),
        familyId,
      });
    }
    // Family f1: owner alice, members bob and erin.
    await fx.set(db, 'families/f1', { name: 'Novakovi', ownerUid: 'alice', createdAt: ts() });
    await fx.set(db, 'families/f1/members/alice', member('owner'));
    await fx.set(db, 'families/f1/members/bob', member('member', { inviteCode: CODE_OK }));
    await fx.set(db, 'families/f1/members/erin', member('member', { inviteCode: CODE_OK }));
    // Family f2: owner dave.
    await fx.set(db, 'families/f2', { name: 'Svobodovi', ownerUid: 'dave', createdAt: ts() });
    await fx.set(db, 'families/f2/members/dave', member('owner'));
    // Invites.
    await fx.set(db, `invites/${CODE_OK}`, { familyId: 'f1', createdBy: 'alice', expiresAt: inDays(7) });
    await fx.set(db, `invites/${CODE_EXPIRED}`, { familyId: 'f1', createdBy: 'alice', expiresAt: inDays(-1) });
    await fx.set(db, `invites/${CODE_F2}`, { familyId: 'f2', createdBy: 'dave', expiresAt: inDays(7) });
    // One shared recipe in f1.
    await fx.set(db, 'families/f1/recipes/r1', sampleRecipe());
  });
}

function parseEmulatorHost() {
  const raw = process.env.FIRESTORE_EMULATOR_HOST || '127.0.0.1:8080';
  const i = raw.lastIndexOf(':');
  const host = raw.slice(0, i).replace(/^\[|\]$/g, '');
  return { host, port: Number(raw.slice(i + 1)) };
}

before(async () => {
  const { host, port } = parseEmulatorHost();
  testEnv = await initializeTestEnvironment({
    projectId: PROJECT_ID,
    firestore: { rules: fs.readFileSync(RULES_PATH, 'utf8'), host, port },
  });
});

after(async () => {
  if (testEnv) await testEnv.cleanup();
});

beforeEach(async () => {
  await testEnv.clearFirestore();
  await seed();
});

describe('users/{uid}', () => {
  it('denies unauthenticated reads', async () => {
    await assertFails(fx.get(as(null), 'users/alice'));
  });
  it('lets a user read their own profile', async () => {
    await assertSucceeds(fx.get(as('alice'), 'users/alice'));
  });
  it("denies reading someone else's profile", async () => {
    await assertFails(fx.get(as('bob'), 'users/alice'));
  });
  it('lets a user write their own profile with allowed keys', async () => {
    await assertSucceeds(
      fx.set(as('carol'), 'users/carol', { displayName: 'Carol', photoUrl: null, createdAt: ts(), lastLoginAt: ts() }),
    );
  });
  it("denies writing someone else's profile", async () => {
    await assertFails(fx.set(as('alice'), 'users/bob', { displayName: 'Hacked', photoUrl: null }));
  });
  it('denies storing an e-mail address in the profile', async () => {
    await assertFails(
      fx.set(as('carol'), 'users/carol', { displayName: 'Carol', photoUrl: null, email: 'carol@example.com' }),
    );
  });
  it('denies setting familyId to a family the user does not belong to', async () => {
    await assertFails(fx.update(as('carol'), 'users/carol', { familyId: 'f1' }));
  });
  it("denies changing another user's familyId", async () => {
    await assertFails(fx.update(as('alice'), 'users/carol', { familyId: 'f1' }));
  });
  it('lets a user clear their own familyId', async () => {
    await assertSucceeds(fx.update(as('bob'), 'users/bob', { familyId: null }));
  });
});

describe('family creation', () => {
  it('lets a user create a family they own (family + owner membership + familyId in one batch)', async () => {
    const b = fx.batch(as('carol'));
    b.set('families/f9', { name: 'Nova rodina', ownerUid: 'carol', createdAt: ts() });
    b.set('families/f9/members/carol', member('owner'));
    b.update('users/carol', { familyId: 'f9' });
    await assertSucceeds(b.commit());
  });
  it('denies creating a family owned by someone else', async () => {
    await assertFails(
      fx.set(as('carol'), 'families/f9', { name: 'Nova rodina', ownerUid: 'alice', createdAt: ts() }),
    );
  });
  it('denies an oversized family name', async () => {
    await assertFails(
      fx.set(as('carol'), 'families/f9', { name: 'x'.repeat(5000), ownerUid: 'carol', createdAt: ts() }),
    );
  });
  it('denies extra fields on the family document', async () => {
    await assertFails(
      fx.set(as('carol'), 'families/f9', { name: 'Nova', ownerUid: 'carol', createdAt: ts(), isPublic: true }),
    );
  });
  it("denies claiming ownership of someone else's family through a member document", async () => {
    await assertFails(fx.set(as('carol'), 'families/f1/members/carol', member('owner')));
  });
  it('denies unauthenticated family creation', async () => {
    await assertFails(fx.set(as(null), 'families/f9', { name: 'Nova', ownerUid: 'carol', createdAt: ts() }));
  });
});

describe('reading family data', () => {
  it('lets members read the family and its members', async () => {
    await assertSucceeds(fx.get(as('bob'), 'families/f1'));
    await assertSucceeds(fx.get(as('bob'), 'families/f1/members/alice'));
    await assertSucceeds(fx.list(as('bob'), 'families/f1/members'));
  });
  it('denies outsiders reading the family and its members', async () => {
    await assertFails(fx.get(as('carol'), 'families/f1'));
    await assertFails(fx.get(as('carol'), 'families/f1/members/alice'));
    await assertFails(fx.list(as('carol'), 'families/f1/members'));
  });
  it('denies unauthenticated reads', async () => {
    await assertFails(fx.get(as(null), 'families/f1'));
  });
});

describe('invites', () => {
  it('lets the owner create an invite for the own family', async () => {
    await assertSucceeds(
      fx.set(as('alice'), 'invites/NEWCODE234', { familyId: 'f1', createdBy: 'alice', expiresAt: inDays(7) }),
    );
  });
  it('denies a plain member creating an invite', async () => {
    await assertFails(
      fx.set(as('bob'), 'invites/NEWCODE234', { familyId: 'f1', createdBy: 'bob', expiresAt: inDays(7) }),
    );
  });
  it("denies an outsider creating an invite for someone else's family", async () => {
    await assertFails(
      fx.set(as('carol'), 'invites/NEWCODE234', { familyId: 'f1', createdBy: 'carol', expiresAt: inDays(7) }),
    );
  });
  it('lets a signed-in user get a valid invite by its exact code', async () => {
    await assertSucceeds(fx.get(as('carol'), `invites/${CODE_OK}`));
  });
  it('denies getting an expired invite', async () => {
    await assertFails(fx.get(as('carol'), `invites/${CODE_EXPIRED}`));
  });
  it('denies unauthenticated invite reads', async () => {
    await assertFails(fx.get(as(null), `invites/${CODE_OK}`));
  });
  it('denies listing invites for everyone, including the owner', async () => {
    await assertFails(fx.list(as('carol'), 'invites'));
    await assertFails(fx.list(as('alice'), 'invites'));
  });
  it('lets the owner delete an invite and denies a member', async () => {
    await assertFails(fx.del(as('bob'), `invites/${CODE_OK}`));
    await assertSucceeds(fx.del(as('alice'), `invites/${CODE_OK}`));
  });
});

describe('joining a family', () => {
  const join = (uid, familyId, code, role = 'member', extra = {}) => {
    const b = fx.batch(as(uid));
    b.set(`families/${familyId}/members/${uid}`, member(role, { inviteCode: code, ...extra }));
    b.update(`users/${uid}`, { familyId });
    return b.commit();
  };

  it('works with a valid invite code', async () => {
    await assertSucceeds(join('carol', 'f1', CODE_OK));
  });
  it('is denied with an expired code', async () => {
    await assertFails(join('carol', 'f1', CODE_EXPIRED));
  });
  it('is denied with an unknown code', async () => {
    await assertFails(join('carol', 'f1', 'UNKNOWN234'));
  });
  it("is denied with another family's code", async () => {
    await assertFails(join('carol', 'f1', CODE_F2));
  });
  it('is denied without a code', async () => {
    const b = fx.batch(as('carol'));
    b.set('families/f1/members/carol', member('member'));
    b.update('users/carol', { familyId: 'f1' });
    await assertFails(b.commit());
  });
  it('is denied when joining as owner', async () => {
    await assertFails(join('carol', 'f1', CODE_OK, 'owner'));
  });
  it('is denied for a member document with extra fields', async () => {
    await assertFails(join('carol', 'f1', CODE_OK, 'member', { isAdmin: true }));
  });
  it('is denied when writing a membership for another user', async () => {
    await assertFails(fx.set(as('alice'), 'families/f1/members/carol', member('member', { inviteCode: CODE_OK })));
  });
});

describe('changing membership', () => {
  it('lets a member leave (membership + familyId in one batch)', async () => {
    const b = fx.batch(as('bob'));
    b.del('families/f1/members/bob');
    b.update('users/bob', { familyId: null });
    await assertSucceeds(b.commit());
  });
  it('denies a member removing another member', async () => {
    await assertFails(fx.del(as('bob'), 'families/f1/members/erin'));
  });
  it('denies a member removing the owner', async () => {
    await assertFails(fx.del(as('bob'), 'families/f1/members/alice'));
  });
  it('lets the owner remove a member', async () => {
    await assertSucceeds(fx.del(as('alice'), 'families/f1/members/bob'));
  });
  it('denies a member promoting themselves to owner', async () => {
    await assertFails(fx.update(as('bob'), 'families/f1/members/bob', { role: 'owner' }));
  });
  it('lets the owner rename the family and denies members', async () => {
    await assertFails(fx.update(as('bob'), 'families/f1', { name: 'Hacked' }));
    await assertSucceeds(fx.update(as('alice'), 'families/f1', { name: 'Novakovi 2' }));
  });
  it('lets the owner delete the family and denies members', async () => {
    await assertFails(fx.del(as('bob'), 'families/f1'));
    await assertSucceeds(fx.del(as('alice'), 'families/f1'));
  });
});

describe('families/{fid}/recipes/{rid}', () => {
  it('lets members read, create, update and delete shared recipes', async () => {
    await assertSucceeds(fx.get(as('bob'), 'families/f1/recipes/r1'));
    await assertSucceeds(fx.set(as('bob'), 'families/f1/recipes/r2', sampleRecipe({ id: 'r2', title: 'Řízek' })));
    await assertSucceeds(fx.update(as('bob'), 'families/f1/recipes/r2', { title: 'Vepřový řízek' }));
    await assertSucceeds(fx.del(as('bob'), 'families/f1/recipes/r2'));
  });
  it('denies outsiders any access to shared recipes', async () => {
    await assertFails(fx.get(as('carol'), 'families/f1/recipes/r1'));
    await assertFails(fx.list(as('carol'), 'families/f1/recipes'));
    await assertFails(fx.set(as('carol'), 'families/f1/recipes/r3', sampleRecipe({ id: 'r3' })));
    await assertFails(fx.del(as('carol'), 'families/f1/recipes/r1'));
  });
  it('denies members of another family', async () => {
    await assertFails(fx.get(as('dave'), 'families/f1/recipes/r1'));
    await assertFails(fx.set(as('dave'), 'families/f1/recipes/r3', sampleRecipe({ id: 'r3' })));
  });
  it('denies unauthenticated access', async () => {
    await assertFails(fx.get(as(null), 'families/f1/recipes/r1'));
  });
  it('denies a recipe document that is far too large', async () => {
    await assertFails(fx.set(as('bob'), 'families/f1/recipes/r4', sampleRecipe({ id: 'r4', title: 'x'.repeat(100000) })));
  });
});

describe('default deny', () => {
  it('denies access to undeclared collections', async () => {
    await assertFails(fx.get(as('alice'), 'secrets/s1'));
    await assertFails(fx.set(as('alice'), 'secrets/s1', { a: 1 }));
  });
});
