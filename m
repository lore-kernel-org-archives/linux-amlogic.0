Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5074606A324
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pu0WEO3e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=DABebOs7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cOQQ+AG6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Nv/rQCHXK3xcFz6A8ePuTbFFsmXvFRWYi30hCqoc3SE=; b=Pu0WEO3ehOziDVesSBYX1VN48j
	SYDaTtDDBpAqAKpWKP1j7oidQsuJ9oW1lF64K3xv9xOqWOmKJGxZr7o4sqwFkze0/daJljfPWsuDg
	o0pDQJin+oq+ZR6SPxjcALwEodB7+zdfaE8Buk7yjxjvu4K+P31VQKL9wd3a343Ub6gW9wIBLwQc1
	2Z6hvDtYr3hv9iQII02pxEGDwQvRT1Qp3Lea6P4O89N6CRC8ugpqBk3AmPL6Q/tEZWk05lxr4hXRS
	OVjLr/cCvwTzAwVc6uxEDTMzXw+smy5cGm4+bCVEPu2E/xz/rXghazcNxLLNM9E027uai7APpJnF2
	iZY0q6CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabKB-00000006PP4-0Ac3;
	Mon, 07 Dec 2026 16:12:23 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJs-00000006OhY-0HUP
	for linux-amlogic@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:12:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=RkPVQv9ZhNl7pqj/LClQ19gPWnNDpgQIRVXTYXVCjhw=; b=DABebOs7ohDUJm55R+vVoZr+Lt
	pjJZvZTuH6yECbh7HcS54qvliwD42jefkTsLWgJStGpgKoY1kcdW9YVXiZCEud+/WM+44+K2PkpL2
	F1x7agQ8JSjDRSqg8g31XCFmHw+J17bVBHzuEOhw9YVt5S6C4K1sIBHLeI67YbViZXTQ9itOfK5x2
	tM+qOJIRTDVoMWryL5j2u55y2MbHdIb+J6Sr3kYY4t8Arh2gC4E4rL/pvOau2KLAAypYnlf3eEYp8
	ojy75qSO32Rsz2DNmbtZ/y7grgjmm3IeZ9gFrUGnL7PmVig1lauLpemP0flIcoiz7BP02cB5u3jkm
	4ei1W72g==;
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJd-000000016OX-2hZE
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:57 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so35490565e9.3
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659906; x=1797264706; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkPVQv9ZhNl7pqj/LClQ19gPWnNDpgQIRVXTYXVCjhw=;
        b=cOQQ+AG6vNwnlELKKZsyk4jdmifeRY2psCFbjzcuWOsEqoT4aASvEr0RQuSuqvXcgR
         bTpzyKj4+mVIwMgckcLkL7J9be7ReOdO+eal+5pXSrXqyHF2/Ns4b92ZaUG2SnRidanc
         hADJuczDLW1tOjdkMoJibgr1PBeyCEeCMyIRdxHxXKEOgzHEZ5zugyaOHyRG3ZlzZ+f8
         u+ZIuwoZBg/VIUdgj7xk7DxPXtVRENsOvKyyZ4n7gGcL41hDdTEqtMVtZDd5GQ5p0kIA
         1eeZGF09EvUG6LElTROf9ZL3U+XroQdu6X0GSKeJv9tKYnapVdUjk0yjEpPmxNMYgetR
         V5Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659906; x=1797264706;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkPVQv9ZhNl7pqj/LClQ19gPWnNDpgQIRVXTYXVCjhw=;
        b=pXVK+BtON88sywYqt6VXKcdFRIzz1AyCaVTOfHWXF1ygu5B7CxsGhhy0VaJ0oQdPBG
         aNAe/Xsj2nqIVWWQWbkXFhJwaTT7qy+0Vt7EizEiYiY0HiAKIKQAV4LPiFuH4tGkekTt
         bDJ8w/tejQ4Yxq1VKgBSiKeQcTbPvD1/I49IaJTZHCDiex9CSqW3/BtDBkKRuQ85K+St
         xVea5dYSpHTNIlrmKo4B5/2oiLpIkbmC3WCtB2SwhCbzKzMSrKVLq2fh/yciJn0EFRin
         x4UGWfHV6NJi48Y0EXyFc6cXBPNInq1IdxY3SYW+9nxteJxUZ5BkFI9APrKb6keWvmhh
         Nbwg==
X-Forwarded-Encrypted: i=1; AL+hErGSzWCceiT/CKsn7902tCZ99/FOy8nQv1UsW0vh/74d2U7ntCV6lj25gGEcWs0X8AAp1wKitGtRief8p0zX@lists.infradead.org
X-Gm-Message-State: APuU4Z85jkMEjFAT2I9lHEd6A4zkjJUsi6+CCA4+zRBQtZKwU6CIIQGl
	ndKh1JAwnoVtf4C8+Sca63VGS+IIe4WeWwB7bz0tmYr62joDzaOho0nrDXXackRRiRk=
X-Gm-Gg: AZFdTZeQVKjWlk57IHjCqwNaUo56/dy97fW/AECdlmGWUV6Dmd12rvH8hmu2B2kL++d
	ycGflZEopRSj5ZQTLgM3oXnEFQOlHN4VBB5c+/jXGMwHmV2x2zth5yG0KsjPLpnOpsfkL2FCT4u
	q3hK3YhfRay0B5PTVhPdWDqN1NbA7ehvzm4vCWpHuTe5TIo27XCvsPVshnuTiVXhKeLRl6SsE8G
	PmewG0zgN3+lgGSzZCbumCGp8GaDsH54fvDf8VejkiNhE366vWpnOmKqENSMRhVwqHVlZskYzPD
	M59DAGXFBKy45bA1qAw19P6TdqUkitYtn7rwieN5izRguxNuYyH5Fy3BJ6Tek1u7+SeXJnnWF3f
	l2KjoXP/qqGqw92CryEG8JczImu4r5+ByXEaQBvkgIWjcKI06TOmIUKKYh5nm9nX7wh75YbMwGw
	v91Wj8deZlftGZg/jD3g8UvanPEEYKAWI7i1lMZxC/fi5xVWL2km/yo1zzMoilZFNZ4Hmgvh7Y6
	cAKY2UNx/9LWJcwSrtXC6ZdxfkUqT14927/umC0Wwu8bWlLLMJNm6xxlKde77kxBLWzeA3nlh+A
	G9CqWwKzhbMnS4nljYsYCu9EjoOepZYPpVrvXCvcdv43HNPnezJZeHIKSZYVeClomPDmsQuu
X-Received: by 2002:a05:600d:12:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bbeb8dd849mr174104815e9.24.1796659905689;
        Mon, 07 Dec 2026 08:11:45 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:45 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:45 +0100
Subject: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=14319;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=B9GWPsoTixzu+vS2MNSs2NJ9WjisHVdIXQjTJTCvaxk=;
 b=X1xg2AnF1cvQrFNdEIXUQzsmUPa7yCP/WAml+nyAJPAgUQ/t2p2ZNzF+xP3+WdzjMbR998iMw
 kt2iyfQg5k0DR9s4IqH/9jpjCuZANbSF4JHENc4N+DQURCTioBY0VgU
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161149_713338_BB3FF2C7 
X-CRM114-Status: GOOD (  23.81  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Reject unaligned scanout addresses, since the canvas rounds them up and
the AFBC decoder requires aligned headers. Check that the AFBC header
and body still fit in the GEM object at the new offset. Validate them
before registering the framebuffer. On G12A, program the decoder with
the same superblock-aligned height used for the size check.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 +++++++++++++++------------
 drivers/gpu/drm/meson/meson_drv.c            |  53 +++++++++++-
 drivers/gpu/drm/meson/meson_drv.h            |   1 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c      |   2 +-
 drivers/gpu/drm/meson/meson_plane.c          |  33 ++++++--
 include/drm/drm_gem_framebuffer_helper.h     |   3 +
 6 files changed, 147 insertions(+), 61 deletions(-)

diff --git a/drivers/gpu/drm/drm_gem_framebuffer_helper.c b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
index 88808e972cc1..4468de3a9460 100644
--- a/drivers/gpu/drm/drm_gem_framebuffer_helper.c
+++ b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
@@ -66,29 +66,6 @@ struct drm_gem_object *drm_gem_fb_get_obj(struct drm_framebuffer *fb,
 }
 EXPORT_SYMBOL_GPL(drm_gem_fb_get_obj);
 
-static int
-drm_gem_fb_init(struct drm_device *dev,
-		 struct drm_framebuffer *fb,
-		 const struct drm_format_info *info,
-		 const struct drm_mode_fb_cmd2 *mode_cmd,
-		 struct drm_gem_object **obj, unsigned int num_planes,
-		 const struct drm_framebuffer_funcs *funcs)
-{
-	unsigned int i;
-	int ret;
-
-	drm_helper_mode_fill_fb_struct(dev, fb, info, mode_cmd);
-
-	for (i = 0; i < num_planes; i++)
-		fb->obj[i] = obj[i];
-
-	ret = drm_framebuffer_init(dev, fb, funcs);
-	if (ret)
-		drm_err(dev, "Failed to init framebuffer: %d\n", ret);
-
-	return ret;
-}
-
 /**
  * drm_gem_fb_destroy - Free GEM backed framebuffer
  * @fb: Framebuffer
@@ -130,34 +107,22 @@ int drm_gem_fb_create_handle(struct drm_framebuffer *fb, struct drm_file *file,
 EXPORT_SYMBOL(drm_gem_fb_create_handle);
 
 /**
- * drm_gem_fb_init_with_funcs() - Helper function for implementing
- *				  &drm_mode_config_funcs.fb_create
- *				  callback in cases when the driver
- *				  allocates a subclass of
- *				  struct drm_framebuffer
+ * drm_gem_fb_prepare() - Prepare a GEM framebuffer before registration
  * @dev: DRM device
- * @fb: framebuffer object
- * @file: DRM file that holds the GEM handle(s) backing the framebuffer
+ * @fb: framebuffer to initialize
+ * @file: DRM file holding the GEM handles
  * @info: pixel format information
- * @mode_cmd: Metadata from the userspace framebuffer creation request
- * @funcs: vtable to be used for the new framebuffer object
+ * @mode_cmd: framebuffer creation request
  *
- * This function can be used to set &drm_framebuffer_funcs for drivers that need
- * custom framebuffer callbacks. Use drm_gem_fb_create() if you don't need to
- * change &drm_framebuffer_funcs. The function does buffer size validation.
- * The buffer size validation is for a general case, though, so users should
- * pay attention to the checks being appropriate for them or, at least,
- * non-conflicting.
+ * Check the format, modifier and backing object sizes and fill @fb.
+ * On success the caller owns a GEM reference for each plane. It must
+ * release those references if further validation or registration fails.
  *
- * Returns:
- * Zero or a negative error code.
+ * Return: Zero on success or a negative error code.
  */
-int drm_gem_fb_init_with_funcs(struct drm_device *dev,
-			       struct drm_framebuffer *fb,
-			       struct drm_file *file,
-			       const struct drm_format_info *info,
-			       const struct drm_mode_fb_cmd2 *mode_cmd,
-			       const struct drm_framebuffer_funcs *funcs)
+int drm_gem_fb_prepare(struct drm_device *dev, struct drm_framebuffer *fb,
+		       struct drm_file *file, const struct drm_format_info *info,
+		       const struct drm_mode_fb_cmd2 *mode_cmd)
 {
 	struct drm_gem_object *objs[DRM_FORMAT_MAX_PLANES];
 	unsigned int i;
@@ -197,9 +162,9 @@ int drm_gem_fb_init_with_funcs(struct drm_device *dev,
 		}
 	}
 
-	ret = drm_gem_fb_init(dev, fb, info, mode_cmd, objs, i, funcs);
-	if (ret)
-		goto err_gem_object_put;
+	drm_helper_mode_fill_fb_struct(dev, fb, info, mode_cmd);
+	for (i = 0; i < info->num_planes; i++)
+		fb->obj[i] = objs[i];
 
 	return 0;
 
@@ -210,6 +175,54 @@ int drm_gem_fb_init_with_funcs(struct drm_device *dev,
 	}
 	return ret;
 }
+EXPORT_SYMBOL_GPL(drm_gem_fb_prepare);
+
+/**
+ * drm_gem_fb_init_with_funcs() - Helper function for implementing
+ *				  &drm_mode_config_funcs.fb_create
+ *				  callback in cases when the driver
+ *				  allocates a subclass of
+ *				  struct drm_framebuffer
+ * @dev: DRM device
+ * @fb: framebuffer object
+ * @file: DRM file that holds the GEM handle(s) backing the framebuffer
+ * @info: pixel format information
+ * @mode_cmd: Metadata from the userspace framebuffer creation request
+ * @funcs: vtable to be used for the new framebuffer object
+ *
+ * This function can be used to set &drm_framebuffer_funcs for drivers that need
+ * custom framebuffer callbacks. Use drm_gem_fb_create() if you don't need to
+ * change &drm_framebuffer_funcs. The function does buffer size validation.
+ * The buffer size validation is for a general case, though, so users should
+ * pay attention to the checks being appropriate for them or, at least,
+ * non-conflicting.
+ *
+ * Returns:
+ * Zero or a negative error code.
+ */
+int drm_gem_fb_init_with_funcs(struct drm_device *dev,
+			       struct drm_framebuffer *fb,
+			       struct drm_file *file,
+			       const struct drm_format_info *info,
+			       const struct drm_mode_fb_cmd2 *mode_cmd,
+			       const struct drm_framebuffer_funcs *funcs)
+{
+	unsigned int i;
+	int ret;
+
+	ret = drm_gem_fb_prepare(dev, fb, file, info, mode_cmd);
+	if (ret)
+		return ret;
+
+	ret = drm_framebuffer_init(dev, fb, funcs);
+	if (ret) {
+		drm_err(dev, "Failed to init framebuffer: %d\n", ret);
+		for (i = 0; i < info->num_planes; i++)
+			drm_gem_object_put(fb->obj[i]);
+	}
+
+	return ret;
+}
 EXPORT_SYMBOL_GPL(drm_gem_fb_init_with_funcs);
 
 /**
@@ -583,14 +596,13 @@ static int drm_gem_afbc_min_size(struct drm_device *dev,
  *			    struct drm_afbc_framebuffer members
  *
  * @dev: DRM device
- * @afbc_fb: afbc-specific framebuffer
  * @info: pixel format information
  * @mode_cmd: Metadata from the userspace framebuffer creation request
  * @afbc_fb: afbc framebuffer
  *
  * This function can be used by drivers which support afbc to complete
- * the preparation of struct drm_afbc_framebuffer. It must be called after
- * allocating the said struct and calling drm_gem_fb_init_with_funcs().
+ * the preparation of struct drm_afbc_framebuffer. The caller must set
+ * afbc_fb->base.obj[0] to the backing GEM object before calling it.
  * It is caller's responsibility to put afbc_fb->base.obj objects in case
  * the call is unsuccessful.
  *
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 920e43b93d09..5a7fe37df7e1 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -20,6 +20,8 @@
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
+#include <drm/drm_fourcc.h>
+#include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_modeset_helper_vtables.h>
@@ -58,10 +60,59 @@
  * - Powering Up HDMI controller and PHY
  */
 
+static const struct drm_framebuffer_funcs meson_afbc_fb_funcs = {
+	.destroy = drm_gem_fb_destroy,
+	.create_handle = drm_gem_fb_create_handle,
+};
+
+static struct drm_framebuffer *
+meson_fb_create(struct drm_device *dev, struct drm_file *file,
+		const struct drm_format_info *info,
+		const struct drm_mode_fb_cmd2 *mode_cmd)
+{
+	struct drm_afbc_framebuffer *afbc;
+	int ret;
+
+	if (!drm_is_afbc(mode_cmd->modifier[0]))
+		return drm_gem_fb_create(dev, file, info, mode_cmd);
+
+	if (info->num_planes != 1)
+		return ERR_PTR(-EINVAL);
+
+	afbc = kzalloc_obj(*afbc);
+	if (!afbc)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drm_gem_fb_prepare(dev, &afbc->base, file, info, mode_cmd);
+	if (ret)
+		goto err_free_fb;
+
+	ret = drm_gem_fb_afbc_init(dev, info, mode_cmd, afbc);
+	if (ret)
+		goto err_put_obj;
+
+	if ((u64)afbc->offset + afbc->afbc_size > afbc->base.obj[0]->size) {
+		ret = -EINVAL;
+		goto err_put_obj;
+	}
+
+	ret = drm_framebuffer_init(dev, &afbc->base, &meson_afbc_fb_funcs);
+	if (ret)
+		goto err_put_obj;
+
+	return &afbc->base;
+
+err_put_obj:
+	drm_gem_object_put(afbc->base.obj[0]);
+err_free_fb:
+	kfree(afbc);
+	return ERR_PTR(ret);
+}
+
 static const struct drm_mode_config_funcs meson_mode_config_funcs = {
 	.atomic_check        = drm_atomic_helper_check,
 	.atomic_commit       = drm_atomic_helper_commit,
-	.fb_create           = drm_gem_fb_create,
+	.fb_create           = meson_fb_create,
 };
 
 static const struct drm_mode_config_helper_funcs meson_mode_config_helpers = {
diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
index be4b0e4df6e1..67a442e47f8e 100644
--- a/drivers/gpu/drm/meson/meson_drv.h
+++ b/drivers/gpu/drm/meson/meson_drv.h
@@ -173,6 +173,7 @@ struct meson_drm {
 		struct meson_afbcd_ops *ops;
 		u64 modifier;
 		u32 format;
+		u32 aligned_height;
 	} afbcd;
 };
 
diff --git a/drivers/gpu/drm/meson/meson_osd_afbcd.c b/drivers/gpu/drm/meson/meson_osd_afbcd.c
index 0cdbe899402f..f6341ab5c596 100644
--- a/drivers/gpu/drm/meson/meson_osd_afbcd.c
+++ b/drivers/gpu/drm/meson/meson_osd_afbcd.c
@@ -366,7 +366,7 @@ static int meson_g12a_afbcd_setup(struct meson_drm *priv)
 
 	meson_rdma_writel_sync(priv, priv->viu.osd1_width,
 			       VPU_MAFBC_BUFFER_WIDTH_S0);
-	meson_rdma_writel_sync(priv, ALIGN(priv->viu.osd1_height, 32),
+	meson_rdma_writel_sync(priv, priv->afbcd.aligned_height,
 			       VPU_MAFBC_BUFFER_HEIGHT_S0);
 
 	meson_rdma_writel_sync(priv, 0,
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..7f57e9377b26 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -20,6 +20,7 @@
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_atomic_helper.h>
 #include <drm/drm_gem_dma_helper.h>
+#include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_print.h>
 
 #include "meson_plane.h"
@@ -77,7 +78,12 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 {
 	struct drm_plane_state *new_plane_state = drm_atomic_get_new_plane_state(state,
 										 plane);
+	struct meson_plane *meson_plane = to_meson_plane(plane);
+	struct drm_framebuffer *fb = new_plane_state->fb;
+	struct drm_gem_dma_object *gem;
 	struct drm_crtc_state *crtc_state;
+	u32 alignment = 8;
+	int ret;
 
 	if (!new_plane_state->crtc)
 		return 0;
@@ -92,11 +98,23 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	 * - Upscaling up to 5x, vertical and horizontal
 	 * - Final coordinates must match crtc size
 	 */
-	return drm_atomic_helper_check_plane_state(new_plane_state,
-						   crtc_state,
-						   FRAC_16_16(1, 5),
-						   DRM_PLANE_NO_SCALING,
-						   false, true);
+	ret = drm_atomic_helper_check_plane_state(new_plane_state,
+						  crtc_state,
+						  FRAC_16_16(1, 5),
+						  DRM_PLANE_NO_SCALING,
+						  false, true);
+	if (ret)
+		return ret;
+
+	if (fb->modifier != DRM_FORMAT_MOD_LINEAR)
+		alignment = meson_vpu_is_compatible(meson_plane->priv,
+						    VPU_COMPATIBLE_G12A) ? 64 : 16;
+
+	gem = drm_fb_dma_get_gem_obj(fb, 0);
+	if (!IS_ALIGNED(gem->dma_addr + fb->offsets[0], alignment))
+		return -EINVAL;
+
+	return 0;
 }
 
 #define MESON_MOD_AFBC_VALID_BITS (AFBC_FORMAT_MOD_BLOCK_SIZE_16x16 |	\
@@ -163,7 +181,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Check if AFBC decoder is required for this buffer */
 	if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
 	     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
-	    fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
+	    drm_is_afbc(fb->modifier))
 		priv->viu.osd1_afbcd = true;
 	else
 		priv->viu.osd1_afbcd = false;
@@ -363,7 +381,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;
@@ -371,6 +389,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	if (priv->viu.osd1_afbcd) {
 		priv->afbcd.modifier = fb->modifier;
 		priv->afbcd.format = fb->format->format;
+		priv->afbcd.aligned_height = fb_to_afbc_fb(fb)->aligned_height;
 
 		/* Calculate decoder write stride */
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
diff --git a/include/drm/drm_gem_framebuffer_helper.h b/include/drm/drm_gem_framebuffer_helper.h
index 24f1fd40d553..4b67129cd0ee 100644
--- a/include/drm/drm_gem_framebuffer_helper.h
+++ b/include/drm/drm_gem_framebuffer_helper.h
@@ -22,6 +22,9 @@ void drm_gem_fb_destroy(struct drm_framebuffer *fb);
 int drm_gem_fb_create_handle(struct drm_framebuffer *fb, struct drm_file *file,
 			     unsigned int *handle);
 
+int drm_gem_fb_prepare(struct drm_device *dev, struct drm_framebuffer *fb,
+		       struct drm_file *file, const struct drm_format_info *info,
+		       const struct drm_mode_fb_cmd2 *mode_cmd);
 int drm_gem_fb_init_with_funcs(struct drm_device *dev,
 			       struct drm_framebuffer *fb,
 			       struct drm_file *file,

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
