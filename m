Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54400606A336
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4zN7J2pv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SpfppQOy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XjMGsegyZSwwpMlxNthelU8oG3ANtZ283NLfX1Zcys4=; b=4zN7J2pvqQD/rSGbWPNjOb22JO
	HRLW5YVuaPKMkLVwPe/l4sxxA6wcRLQXdvTD1LQMTZdtK/Wn+zqObhyH8rYyMNegXTKXSUVm9PsL5
	NT1XK+A2BvqCXnBak89sxgO15br4A0O2mXFW3r0GcK1gGPfJyZPfIncuvnCM5Cy5iTE46zeq+lMnI
	Vc9w0vlGc0JNNSZeLdyltCpCzhwr8cojQ3nB7UM6Nr5Vq0/uq31yC/kxYc0GGG0PtPCyYrTgk1AwW
	cA/DRe7T99kZVZEX953GulhrNghzZMU3gGuH1f6EOxsbuv7rEEZpuZc5VXYiTo66xwUQ8yU3XW2bD
	yUnch+Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg690-0000000BRCb-3h5O;
	Tue, 22 Dec 2026 20:07:34 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68F-0000000BQb1-16b5
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:49 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so825452f8f.1
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 12:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970006; x=1798574806; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
        b=SpfppQOyPuuwezaefhdm6R8Q7uHOWBEhW0CbUuZZyP78N7jHM7bdtRMTk9gFo6T9sU
         /w4ONFjxENAkw+zz75oZu01N4QX+ZYOJIiujmQEi0hfULQ7TISeBy1VastEPtxCk0HOB
         a3t4mXGzsIGO9jG4c9djMJGaK3KGFx4lsaXr7v4Im/Mkc0YcZKCHbkFdBtvx7P60E1O1
         cEnDjMUH6ZjF7TzUeLvRCXBfRHuP+ZOGLSr3dbRsRKWn/2LJw99vwbML5YWMiLGEyp+E
         eC7GJilpK15wr2nkamoHLAKPp57ZQtu+G69Tym4DWiedAdofjcyjhxz3vmqjJKlxHSB3
         DyuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970006; x=1798574806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
        b=NcoFPSIJgoRbEyQhCklHAG4CrtqwZAqrueQtYYfsUXMQ/uPyqB4x4a4ycAUEy9C2nL
         xGo0YMF/EYkle2+VYFuFZk5V9PZpBGJHPXKIJa9GGvSJ9KA78s4//Us6uz/7NgmJCinl
         qQ+0aVnco6HaKXeNCI/vw2WbAeQSysY9ctJSJgthIzoNIxWkwxj7iHvL/KHHEcntflfV
         8j2on5LN4o2mR4PYh5zGFXkg2uImw4DMK9a3BaxTMh+gXOqw6H7AWltQvggXYU4jjxp9
         Gf+D/Yw7tfa4VA1e0fo4jOWyiuC7YZFAE8gF5RIBzMxfjAmPc12M74KLiOeKnzX5muzz
         NObA==
X-Forwarded-Encrypted: i=1; AL+hErE5XeTf5sERolykPbVMXFcGaGxKb+Q+SFQS1I1CawA2V7kQnQWC5QA1JZzrqWmgJv5AGmzLh36K1o/UTt/n@lists.infradead.org
X-Gm-Message-State: AB4q+uFqBWANHPGQRQL2fYlfI3bPxX4LaBfNAVqKLxp8bFN4UuFnAG8D
	nDoDNun6ltiNHaBWxI3i7V+aneWtN/jBAhV1JX8GPBZh/K0HyVnE6qCMoxssSAitdQE=
X-Gm-Gg: AZFdTZcoMUdGOVgZJGZCPtu2U/hpWIF3Fnn9yXjpJouA4vxOb9rzrPt2cr0D5JvLLSc
	T29QhJafR4RD89PYQIM2rhqMgmFHa8l9cqom7vCq5u0/4a463/UppaTBgbEShDDrECfsTqv1cWo
	PULUgPdjdEGjBpDBkVm1cPk5lhePLnLdUbFEVIJ/kweFZHAeVYGXSGQthTl+lyT5VHUUcJe+uKE
	AEHNfiRJZqP3Ig9Uoj5IcVijQplnBRSUmEzYzc/Z/l0u7el/EygXYzz514dp81QaeYoQO1BdzWP
	ke5nHQA8q3iL5ByhxAdCP+1mW7Bk374tYlVhi4kG7uhe3Vb9uT5P5MdOubD4ozgM9x1J4maC4WP
	nlEVsRn3/3oJFRO3d9OI2F+6upZzgZZ7gA3jnUKWc7ehZIFtgoDSpfxbNLqXXv8BnuR3vpHB1jz
	ragUqqYZ54vOh80GTBroYAV/261FUSRPxNOaARBea5JPLAbiQxQ37BxW2VRzlWYEMDjlmLSTylj
	xSBfsNfuvS57Qxl2RyjEsiJOYtXlJ5dnHcuaTdT3UhY+0GGKRBNyAYogbrKMnLl8V39NgtCYixB
	+DwVcj2KQuHsYyI5BM3Hnu6dexpmfRKcvmVpXmNTypiiEJj/eitkvwgFgeFO8X4Obf0+KpUO
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id ffacd0b85a97d-4f1384de2a7mr4189331f8f.18.1797970005623;
        Tue, 22 Dec 2026 12:06:45 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:45 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:52 +0100
Subject: [PATCH 8/8] drm/meson: keep the old buffers on a flip timeout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-meson-flip-fixes-v1-8-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=5302;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=IvEM+fHTLfvWzvjK+u3QIVOA5BpnOxfYwXS70OxpZ88=;
 b=F5+XlExFNM8AkQlnYYWcoLAaswlQQgNlrWlQzRyWlfPhym6bwjZ1E/CKdFC3mCzCzALrtE95C
 b2d4doH28UfAAQkl62lWPulAFFR7F5MC54rq5k2pmYYD44JvfP+E7XH
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120647_399611_95E0ABAD 
X-CRM114-Status: GOOD (  16.94  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I masked VENC_INTCTRL on VIM3 to simulate a lost vsync. The flip
timed out and subsequent flips returned -EBUSY. The VPU may still
be reading the old buffers when the commit tail drops them.

Reprogram the VENC interrupt on timeout. This recovered the flip on
VIM3 but won't help if the encoder has stopped. Keep the old state
until the flip completes or the CRTC is disabled. Drop the reference
from a worker as freeing a framebuffer can sleep.

Fixes: 031cb26cef49 ("drm/meson: publish pending plane updates with the flip event")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 63 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 6f2d93332273..39e9cfdd5622 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/interrupt.h>
+#include <linux/workqueue.h>
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/drm_atomic.h>
@@ -37,7 +38,9 @@
 struct meson_crtc {
 	struct drm_crtc base;
 	struct drm_pending_vblank_event *event;
-	/* Serialize commit programming with IRQ removal. */
+	struct drm_atomic_commit *stalled;
+	struct work_struct release_work;
+	/* Serialize commit programming and timeout recovery with IRQ removal. */
 	struct mutex hw_lock;
 	struct meson_drm *priv;
 	void (*enable_osd1)(struct meson_drm *priv);
@@ -229,6 +232,53 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 			    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
 }
 
+static void meson_crtc_release_work(struct work_struct *work)
+{
+	struct meson_crtc *meson_crtc = container_of(work, struct meson_crtc, release_work);
+	struct drm_crtc *crtc = &meson_crtc->base;
+	struct drm_atomic_commit *state;
+
+	spin_lock_irq(&crtc->dev->event_lock);
+	state = meson_crtc->stalled;
+	if (state && completion_done(&state->crtcs[drm_crtc_index(crtc)].commit->flip_done))
+		meson_crtc->stalled = NULL;
+	else
+		state = NULL;
+	spin_unlock_irq(&crtc->dev->event_lock);
+
+	if (state)
+		drm_atomic_commit_put(state);
+}
+
+static void meson_crtc_wait_for_flip(struct drm_crtc *crtc, struct drm_atomic_commit *state,
+				     struct drm_crtc_commit *commit)
+{
+	struct drm_device *dev = state->dev;
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct drm_atomic_commit *prev = NULL;
+
+	if (!commit || wait_for_completion_timeout(&commit->flip_done, 10 * HZ))
+		return;
+
+	drm_err(dev, "[CRTC:%d:%s] flip_done timed out\n", crtc->base.id, crtc->name);
+
+	mutex_lock(&meson_crtc->hw_lock);
+	spin_lock_irq(&dev->event_lock);
+	if (!meson_crtc->irq_removed && meson_crtc->event &&
+	    meson_crtc->event->base.completion == &commit->flip_done) {
+		/* The previous release work may not have run yet. */
+		prev = meson_crtc->stalled;
+		meson_crtc->stalled = drm_atomic_commit_get(state);
+		if (!READ_ONCE(meson_crtc->vsync_disabled))
+			meson_venc_enable_vsync(meson_crtc->priv);
+	}
+	spin_unlock_irq(&dev->event_lock);
+	mutex_unlock(&meson_crtc->hw_lock);
+
+	if (prev)
+		drm_atomic_commit_put(prev);
+}
+
 static void meson_crtc_send_state_event(struct drm_crtc_state *state)
 {
 	struct drm_crtc *crtc = state->crtc;
@@ -244,7 +294,7 @@ static void meson_crtc_send_state_event(struct drm_crtc_state *state)
 void meson_crtc_commit_tail(struct drm_atomic_commit *state)
 {
 	struct drm_device *dev = state->dev;
-	struct drm_crtc_state *new;
+	struct drm_crtc_state *old, *new;
 	struct drm_crtc *crtc;
 	int i;
 
@@ -268,7 +318,8 @@ void meson_crtc_commit_tail(struct drm_atomic_commit *state)
 
 	drm_atomic_helper_fake_vblank(state);
 	drm_atomic_helper_commit_hw_done(state);
-	drm_atomic_helper_wait_for_flip_done(dev, state);
+	for_each_old_crtc_in_state(state, crtc, old, i)
+		meson_crtc_wait_for_flip(crtc, state, old->commit);
 	drm_atomic_helper_cleanup_planes(dev, state);
 }
 
@@ -284,6 +335,8 @@ static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
 	if (!meson_crtc->event)
 		return;
 
+	if (meson_crtc->stalled)
+		schedule_work(&meson_crtc->release_work);
 	drm_crtc_send_vblank_event(crtc, meson_crtc->event);
 	drm_crtc_vblank_put(crtc);
 	meson_crtc->event = NULL;
@@ -394,6 +447,7 @@ void meson_crtc_free_irq(void *data)
 	meson_crtc_send_pending_event(priv->crtc);
 	spin_unlock_irq(&priv->drm->event_lock);
 	mutex_unlock(&meson_crtc->hw_lock);
+	flush_work(&meson_crtc->release_work);
 }
 
 static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -890,6 +944,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	if (event) {
+		if (meson_crtc->stalled)
+			schedule_work(&meson_crtc->release_work);
 		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
 	}
@@ -904,6 +960,7 @@ int meson_crtc_alloc(struct meson_drm *priv)
 	if (!meson_crtc)
 		return -ENOMEM;
 
+	INIT_WORK(&meson_crtc->release_work, meson_crtc_release_work);
 	meson_crtc->priv = priv;
 	priv->crtc = &meson_crtc->base;
 

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
