Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9425606A697
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RBMUzjKz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nlibgSnC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eZqUyBdVBbrQgIhnL4ZHnogtwNdVm00u7bmgtb92vBE=; b=RBMUzjKz3o9a0XPoOoenHt1g4d
	ZDzt/DRM3cGtAyiEgO85kA/iz/eQvw4eL7q1sA7N7p72xJh22mbyNseY9i1ksUorY9muwRAe6yunW
	hVnEaeB3htGfw77foAYq+HXuZJaOZ0oz25YljtRbzfUikPOktrxBDxYgBHXELkCsB/oN7dVog9+va
	HDju3d2KS10I8P6XrH4VP67s7WynjyGnHZ5jHhqL4V1xaTDAEeKuEMNARVcMpLie14iZU3JodisPZ
	5q4eWwpv90sU/KGg58qJtE3srhFtiSaBKc95LHTGyU4zS7xTbHNpYL963vDKJiayn3vTg11oYOSPn
	uo8LsQYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCx0-0000000FsXk-2Qgz;
	Thu, 03 Dec 2026 19:58:42 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwt-0000000FsQB-0UO8
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:38 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so1280665e9.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327913; x=1796932713; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
        b=nlibgSnCsYa/HzkVqvcTBlAS2MQrrOPn25WWxD54Ahk69+QxCmM042rY7brEiXizKd
         lyGGr/6SIikkGh/EZayIKpNtoBwyJYG/Da4Oe5Pz/ivcm8owGKGIkfqgMRjtaHKz+XV/
         TgtLdTZivJ8I/FwS72K2r/L0Jwt+MrVXTGRfPqflzVD6DrmFqJZr4UZm8kSrVKYPmKI4
         UqQ6p4M6tvbEqSzb8DxIFO6BIeSHpDYrk4ICdP3jQbwqMrb68+VzWHIzakNb1POulbLo
         d+vSNpiimf3gaYbFuLRsOvdPZzzhT2xVz01jvpJ0myXm3k5y3BChALkfjPd3jPEGeljA
         G0dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327913; x=1796932713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
        b=ScYfI8kAcGdrAlVL0vFow6oopntFeo770m4Vio3xN7OLCXXrjVYFCKaMtJFGacSt+h
         vQfGJD/iMEerOoEGWX9SpSmZFMtXLpdJNI+bn0befzkWiyfp1v/EaiqzrzYOl4krdQT4
         OUrf301Hk9sJ9/DuH6Ugk2W9nBrPYPa9oaYgW/b3M1Hu1ek7mUOes07eOLWULZKn6qMK
         aiSz8ofRzbHUwIoKUEO8Y3BdZVDPZOW2lZUHIKwLwDAHUYNp2NZ5jNibkXNcKJfUb84Y
         GGpCvNwTKyjhPLtfR5/wZrjtD+qoGGs+SI7Sitq5lJP+yH1s2qY7x/pvCPl8SRaB9ZHf
         FWUg==
X-Forwarded-Encrypted: i=1; AL+hErF+TVVfykF8r6wFQiAdU8IZal/BYH10vxpAO7jethWwLtGr+DtcUnvrQ6ttySubKlGWPn0fijd2qn4f0bpI@lists.infradead.org
X-Gm-Message-State: APuU4Z+RzKUFSyHQ2djvsGtuNO/T/N3Wo2JUmIwN39uH4s6F+eU0qeYt
	SZZGLSrRifeiST9AGvqDJSYM8P0QfUO4SXgVt8zrRqJOqPcxsBw81raKD+k0iYK7JyQ=
X-Gm-Gg: AZFdTZdmqqavX3kKLsD0McVEgdIaZdPU/RqlmkmzPg+pdCWEFsqufTb11oencPvB7HZ
	Q5dLr2qb0jKcbC6qgOEoc4ef5wEcb+2nTZQPZeNaC9HqaZX7f6miZio9XJ731WJ9iiJSgKgl6Uq
	6sc5VTCNY0NoCfwdPMAD4NPYVu0872lZrUId+Y7Y8fXLqI0DpEVFNCyCbdn+VsqTCqtnmiWCPaO
	c4WtoJUW2LIHroVJJbgb6fHp2mq3SP4l0FDN45Cf6ASyNM0fuPABB599xq61dOvsq5YCrVFVKM1
	TlYbBDvyGJTKj6wr5bVN88YOVh9F9ADXAuKR0pqUJXnliCgoCipebkg0tVRGrtPEnY7yZLuHL65
	h4Hkfxz1C5Iieg+Upy+f0kwUVetH4RJUYDGnMaPDTupOlfOwqJkRP4dOCbDsiCs468dgf1z+1t0
	SXrdb8lKtlqdp6iwkyt+dlCO1fftQd2AkM6/dXnKbrlKOmu6LLa/sAMqDXXfF38vKrToVRNtJPs
	LAW3bn6i5ZFYe2Che/8BZpKt7esC8hkBv6ljSHiMZdcJo7MCvoi9TnbnPlqw2C+7eH1lpsc6ZJX
	6V2SbMoK6YiTq6s/Rk2nhxVnmxzZZQCHxCQfuRt2c8DL/fDvkpw=
X-Received: by 2002:a05:600c:c173:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbe19647admr58572285e9.2.1796327913279;
        Thu, 03 Dec 2026 11:58:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:33 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:49 +0100
Subject: [PATCH v3 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-meson-g12a-osd2-v3-1-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=ICZ5UED1JpM6bi5SdRZzbfLO4Wkk3f/Vgy4CP8vtQ/g=;
 b=zhSYCanqTB2hvtUm7rf2fkCB7u0GjxejA6Bz3k6xXS2Qu3XMS5iiWOzwKu/VOiBwzP4frE+cI
 40NlqrFibyFD/o4boA4gLZ8HkYdtU9vjOtkjYa65mSeIu56tG28+j6S
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115835_197370_F3447229 
X-CRM114-Status: GOOD (  10.10  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..7174093227fd 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -363,7 +363,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
