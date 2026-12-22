import { readFileSync } from 'node:fs';
import { after, before, beforeEach, test } from 'node:test';
import { assertFails, assertSucceeds, initializeTestEnvironment } from '@firebase/rules-unit-testing';
import { collection, deleteDoc, doc, getDoc, getDocs, setDoc, updateDoc } from 'firebase/firestore';

let environment;
const cataloguePaths = [
  'stores/shop',
  'stores/shop/menuItems/meal',
  'stores/shop/menu_items/legacy-meal',
  'products/product',
  'resources/article',
  'allergies/dairy',
];

before(async () => {
  environment = await initializeTestEnvironment({
    projectId: 'demo-safeallergy',
    firestore: { rules: readFileSync(new URL('../../firestore.rules', import.meta.url), 'utf8') },
  });
});

after(async () => environment?.cleanup());

beforeEach(async () => {
  await environment.clearFirestore();
  await environment.withSecurityRulesDisabled(async (context) => {
    const db = context.firestore();
    await Promise.all([
      ...cataloguePaths,
      'users/alice',
      'users/bob',
      'internal/private',
      'users/alice/private/note',
      'stores/shop/private/note',
      'products/product/private/note',
    ].map((path) => setDoc(doc(db, path), { title: 'Fixture' })));
  });
});

for (const identity of ['guest', 'alice']) {
  test(`${identity} can read and list catalogues but cannot mutate them`, async () => {
    const db = identity === 'guest'
      ? environment.unauthenticatedContext().firestore()
      : environment.authenticatedContext(identity).firestore();
    for (const path of cataloguePaths) {
      await assertSucceeds(getDoc(doc(db, path)));
      const parent = path.split('/').slice(0, -1).join('/');
      await assertSucceeds(getDocs(collection(db, parent)));
      await assertFails(setDoc(doc(db, `${parent}/new`), { title: 'Injected' }));
      await assertFails(updateDoc(doc(db, path), { title: 'Changed' }));
      await assertFails(deleteDoc(doc(db, path)));
    }
  });
}

test('owners can create, read, merge-update, and delete their own profile', async () => {
  const db = environment.authenticatedContext('alice').firestore();
  const profile = doc(db, 'users/alice');
  await assertSucceeds(getDoc(profile));
  // Existing profile image writes use merge semantics and store a data URL.
  await assertSucceeds(setDoc(profile, { photoUrl: 'data:image/png;base64,example' }, { merge: true }));
  await assertSucceeds(deleteDoc(profile));
  await assertSucceeds(setDoc(profile, { fullName: 'Alice' }));
});

test('anonymous Firebase identities retain owner-only profile access', async () => {
  const db = environment.authenticatedContext('anonymous-user', {
    firebase: { sign_in_provider: 'anonymous' },
  }).firestore();
  await assertSucceeds(setDoc(doc(db, 'users/anonymous-user'), { fullName: 'Guest' }));
  await assertFails(getDoc(doc(db, 'users/alice')));
});

for (const identity of ['guest', 'bob']) {
  test(`${identity} cannot read or change another user's profile or list users`, async () => {
    const db = identity === 'guest'
      ? environment.unauthenticatedContext().firestore()
      : environment.authenticatedContext(identity).firestore();
    const profile = doc(db, 'users/alice');
    await assertFails(getDoc(profile));
    await assertFails(getDocs(collection(db, 'users')));
    await assertFails(setDoc(doc(db, 'users/new-user'), { fullName: 'Impersonation' }));
    await assertFails(setDoc(profile, { fullName: 'Impersonation' }));
    await assertFails(deleteDoc(profile));
  });
}

test('unspecified collections and subcollections remain inaccessible', async () => {
  for (const context of [environment.unauthenticatedContext(), environment.authenticatedContext('alice')]) {
    const db = context.firestore();
    for (const path of [
      'internal/private',
      'users/alice/private/note',
      'stores/shop/private/note',
      'products/product/private/note',
    ]) {
      await assertFails(getDoc(doc(db, path)));
      await assertFails(setDoc(doc(db, path), { title: 'Injected' }));
      await assertFails(deleteDoc(doc(db, path)));
    }
  }
});
