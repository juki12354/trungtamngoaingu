// Local MVC regression tests. Run with Node.js and Playwright Chromium installed.
// Isolated browser, no external traffic, no registration or payment writes.
const { chromium } = require('playwright');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const origin = 'http://localhost:' + (process.env.VINH_TEST_PORT === '5287' ? '5287' : '5286');

async function test(browser) {
    const context = await browser.newContext({ baseURL: origin, locale: 'vi-VN' });
    await context.route('**/*', route => {
        const url = new URL(route.request().url());
        return url.origin === origin ? route.continue() : route.abort();
    });
    const page = await context.newPage();
    page.setDefaultTimeout(6000);
    const issues = new Set();
    const capture = process.argv.includes('--preview') ?
        fs.mkdtempSync(path.join(os.tmpdir(), 'vinh-preview-')) : null;
    if (capture) console.log(capture);
    page.on('pageerror', e => issues.add(new URL(page.url()).pathname + ' ' + e.name));
    page.on('response', res => {
        const url = new URL(res.url());
        if (res.status() >= 400) issues.add(url.pathname + ' HTTP ' + res.status());
    });
    async function visit(url, title) {
        await page.goto(url);
        await page.evaluate(() => document.fonts.ready);
        for (const width of [1440, 1200, 1024, 768, 390, 320]) {
            await page.setViewportSize({ width, height: 900 });
            const layout = await page.evaluate(async () => {
                await new Promise(resolve => requestAnimationFrame(() => requestAnimationFrame(resolve)));
                return document.documentElement.scrollWidth;
            });
            if (layout > width + 1) issues.add(url + ' ' + width + 'px -> ' + layout + 'px');
            if (url === '/') {
                const singleLine = await page.locator('.vl-numbers strong').evaluateAll(numbers =>
                    numbers.every(el => el.clientHeight <= parseFloat(getComputedStyle(el).lineHeight) + 1));
                if (!singleLine) issues.add('Home counts wrap at ' + width + 'px');
            }
            if (url === '/' && width < 1200) {
                const header = await page.evaluate(() => ({
                    strip: document.querySelector('.top-strip').offsetHeight,
                    nav: document.querySelector('.site-nav').offsetHeight,
                    menuWidth: document.querySelector('.navbar-toggler svg use').getBBox().width
                }));
                if (header.strip > 40 || header.nav > 85 || header.menuWidth === 0)
                    issues.add('Menu ' + width + 'px ' + JSON.stringify(header));
            }
            if (capture && title && ([390,1440].includes(width) || title === 'home' && [320,768,1200].includes(width))) {
                await page.screenshot({ path: path.join(capture, title + width + '.png'), animations: 'disabled' });
            }
        }
    }
    await visit('/', 'home');
    await page.locator('.navbar-toggler').click();
    await page.locator('#main-nav.show').waitFor();
    await page.locator('#main-nav a[href="/dang-nhap"]').click();
    await page.locator('.access-modes a').last().click();
    assert.match(page.url(), /returnUrl=%2FAdmin/i);
    await page.locator('.access-modes a').first().click();
    await page.waitForURL(origin + '/dang-nhap');
    await visit('/dang-ky-tai-khoan');
    await page.locator('#FullName').fill('Học viên thử');
    await page.locator('#Phone').fill('0912345678');
    await page.locator('#Email').fill('ui-test@example.com');
    await page.locator('#Password').fill('abc');
    await page.locator('#ConfirmPassword').fill('def');
    await page.locator('.access-submit').click();
    await page.locator('.field-validation-error').first().waitFor();
    assert.ok(await page.locator('.access-submit').isEnabled());
    await visit('/dang-ky?classId=1', 'enroll');
    await page.locator('#class-summary').waitFor();
    await page.selectOption('#language-choice', { index: 2 });
    await page.selectOption('#course-choice', { index: 1 });
    await page.selectOption('#ClassId', { index: 1 });
    const selected = await page.locator('#ClassId option:checked').getAttribute('data-class');
    assert.equal(await page.locator('#class-summary-code').innerText(), selected);
    await visit('/kiem-tra?language=ja');
    await page.locator('#question-next').click();
    await page.locator('#quiz-help').waitFor();
    await page.locator('fieldset:visible label').first().click();
    await page.locator('#question-next').click();
    await page.locator('#question-prev').click();
    assert.equal(await page.locator('fieldset:visible input:checked').count(), 1);
    for (const url of ['/gioi-thieu','/khoa-hoc','/khoa-hoc/100','/giao-vien','/lich-khai-giang',
        '/kiem-tra','/tin-tuc','/lien-he','/ung-tuyen']) {
        await visit(url, url === '/khoa-hoc' ? 'courses' : null);
    }
    console.log('Checked public pages, mobile menu, form validation, classes and quiz navigation.');
    await visit('/dang-nhap?ReturnUrl=%2FAdmin', 'login');
    const eye = page.locator('.access-reveal');
    await eye.click();
    assert.equal(await page.locator('#Password').getAttribute('type'), 'text');
    await eye.click();
    assert.equal(await page.locator('#Password').getAttribute('type'), 'password');
    const [, email, password] = fs.readFileSync(path.join(process.env.LOCALAPPDATA,
        'VinhLanguagesPractice', 'Admin.txt'), 'utf8').split(/\r?\n/);
    assert.equal(new URL(page.url()).origin, origin);
    try {
        await page.locator('#Email').fill(email);
        await page.locator('#Password').fill(password);
        await page.locator('.access-submit').click();
        await page.waitForURL(origin + '/Admin');
    } catch { throw new Error('Check the local Admin login.'); }
    await page.locator('#admin-toggle').click();
    await page.locator('body.a-drawer').waitFor();
    await page.keyboard.press('Escape');
    await page.locator('body.a-drawer').waitFor({ state: 'detached' });
    await visit('/Admin', 'admin');
    assert.ok(await page.locator('.a-plot-wrap').evaluateAll(plots =>
        plots.every(p => p.scrollWidth <= p.clientWidth + 1)), 'Dashboard chart clipped');
    await page.setViewportSize({ width: 1440, height: 900 });
    await page.locator('#admin-toggle').click();
    await page.locator('.a-compact').waitFor();
    await page.locator('#admin-toggle').click();
    await page.locator('#admin-search').fill('hoc phi');
    await page.locator('#admin-search').press('ArrowDown');
    await page.keyboard.press('Enter');
    await page.waitForURL(origin + '/Admin/Payments');
    const paths = await page.locator('#admin-nav nav a').evaluateAll(items => items.map(a => a.pathname));
    for (const url of paths.slice(1)) {
        await visit(url, url === '/Admin/file-manager' ? 'library' : null);
        assert.equal(new URL(page.url()).pathname, url);
    }
    await page.locator('.a-logout').click();
    await page.waitForURL(origin + '/dang-nhap');
    console.log('Checked Admin login, sidebar, keyboard search, ' + paths.length + ' Admin pages and logout.');
    assert.deepEqual([...issues], []);
}
(async () => {
    const browser = await chromium.launch();
    try { await test(browser); } finally { await browser.close(); }
})().catch(error => { console.error(error); process.exitCode = 1; });
