Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9365D606A69E
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DPyim52p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=N4dELXNc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RKxBFalN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JHT5LkzUZjsuJ/N4AlOH5Yg6qGqDXmdbwV79DOnkrRQ=; b=DPyim52pNVMrkAd+YFN44H0s/w
	yKcfQJzd6Lp+IVUn6cff8S+Tu+IFNF050Y6zseXv3wLN/GWaIiqKdp2HgmWTMYxh/vdLQe+PK/bCV
	IVZzNejiNqqR3852980PY9ymoxyqFEcKCsQSKf5o7b5GJD+vdTW9A4TZJ8m1RoVE0ceNPosLIIrNf
	G5zink5a3ncXDLvlMYh7ZDwyQiQB1/d4j8inJON1hf01tMfC1f+h8sKMPf73ivIex/qkhCoEcETl6
	TZpFsKYIW0p6kyy7vOHWLahu+UzKLa6fYdItb5vUHuWiu1pVqjRl7O1E/tEFswB+P9a2DzMSbmA8U
	Mr3LKlog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNy-0000000Flul-0GIl;
	Thu, 03 Dec 2026 19:22:30 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNh-0000000Flag-2Euo
	for linux-amlogic@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=; b=N4dELXNcDsHWSYRsh/+T2ufDCT
	jzffczwnqDrYGY9StPtYJCEgcLDyTJ1bRzateC3sky7VuN1WEu4s5sB4qSuHT3s+aBL0EFvdDF3BI
	3sc2qIANf8JwJfEf94Uzvh5foR2fZl39oHCUc8vYNhfE2IG7rXQ0JbyhKWamGFjYSCAU0l1jDRwtq
	vLk/CwDdo5jZTci+9jP/YeQtbtJWOmNTZaGnm86I5n/I2Le/628Xz+KOFjOD9kQU956rb0PLFCVyM
	YX3lq0Epcsmsr/DmKnuJF62jFcjKoY23keqafgwnnogFeaOq2EZAcHPwQ7shy8kr70qMwTTRpBpqv
	2Ig0szeQ==;
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNd-00000008C7X-3ow9
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:12 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso165919f8f.2
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325728; x=1796930528; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
        b=RKxBFalN1RzheDOibP0gsco748XsStQXU5S4GrG1iSNVhEx94iKIIyu1FKyV2/sdod
         33ffCjIJHot1nuedC9lKHfEXurnnYTn2p+4uxSoRj1l9zJJh/LfUzq1GojXeAPGogmFW
         krcthJEXClmaRz3Kx9NsgLIto5Ljg5nI2uE496/z79VML7k1MCiHZj7Sh7an8kxbmbA5
         9ny1SGWOIN1g/OtkqjlwWpDFBzfNiuSPQ1bqTqn8UpKOsD2d9Eh+CX+sIVfkknH4uf86
         vtqdjMYkRHKrPIwFmnt3IJ1yrKOd0BTbCMpGrSv+uYtl6uqqFwOcH4Dsl8y4M4ON6Q+S
         Kl9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325728; x=1796930528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
        b=1/W3zrNBDxL2yO0NXUZwg/0e8ir176xlEVHC3aOvng7q1JTbnrFlRA9T+5IZH2LWev
         iAX05te+CmKTXUBm43uHrGYTdGCBO5xPnghupULuZNcrn/QvMgmh3fwwu5OTBeT65cHS
         JUX35fg6XsMMa3VFiImiWyMipqpNzT7shOTutOdghuctEs1qh3fUriIejZDVX+2PzaZ5
         N6A+sAzO5P9x0OMmZ/vCVj5wQwr8XiBZcNXoqyioVA6puiF6mr/MITQzv7EhV2uKepEB
         qn/7WY0cH6p3HGG5+OnnmVAfRiyIvm5m5vVuWtW/5cYANanS0OSUGjnIjKJhkeHJsI/h
         AduA==
X-Forwarded-Encrypted: i=1; AL+hErEuTO458NrN1qj+jbHL/fyCXTnGZ6pbbheUDSYy28N8aRbix0mvtMXFVODrwtIDu3KK2rFHQxOc1S4uu66l@lists.infradead.org
X-Gm-Message-State: APuU4Z8isA7lSicGFgLDjmk+pBPYcebOBY9cgG1UEEjpkQNimpvHOGny
	yPeB7zPX8HlRLdNDKM/IVIP85Xgm54O5PkFwu+aIVXSInJLdMpgYpByrxbY/YyVReoI=
X-Gm-Gg: AZFdTZfVtelS5DFo/4K9pvbDHublIUtCaKq5VWNrUwxKgN2mclc1oUIKcaEjmBfY3n5
	NSc5pOF0vx8GHR7Jgb1ZzfYiGdnFAvNqx7ovK0/2xUw6KIp6LESa3tRHG2glpi6/AVrsg0eNmGJ
	GOFR7Bzk1Ofy3B/jAW3hJRyvt5MyAc6141uO2aYRDQzSSzoQeub0PHQmxfeQ5GHfrKZnL6+Jbmf
	TP5DX1XBNYM1McIbbqRaBgQ6T2nR2x5ODK6jd19L66dA3ibBFVI+U2bAlGpKXCqZNHl2rSpolkB
	ocltVwk0BORGEl0Hb7pu92Rf+2phZUshvC5AMScVUwGbflmSzeaX9Uy/JyBnvd/bym6vTHD1kkW
	QAAQtxP8ugXO80AHO3TILEurAbNaBz0aaKy0No6iw0eMigTR3pVfBiogJmEuy2TXBZKfi7RRZCs
	zgch5ci13W1bdBIoBAAlrDDhE6oZm15DLjG5kPQerjH09frtPI8jPPi7MM8HHRj/TY2PXYxSuKO
	xXRF6xWtBLEP2SdrifSekoueUY0lx20ayMZWL3MTOeJ47LZ9OYSy8mEeBzdzDpFC5UQBKrq8xao
	jL5W19gUQnF8PVI5lPvFShBM8ARifBvui12TlcftTTyz1wlzE0o=
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4abb47b24e7mr86754161f8f.24.1796325728123;
        Thu, 03 Dec 2026 11:22:08 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:07 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:54 +0100
Subject: [PATCH v2 8/9] drm/meson: clear pending primary updates while
 disabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=1080;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=DkX+3wMHaN+dsicCYvWtRZVapel6tq9E31O19zpJzKM=;
 b=gooIzGcQepmTMWfn9pT5b4fIDqBmbRdLTd1GjTH4VuhWkp2vjjntd71FWb6/DP/LukxxlNZIw
 pEd9fUGgmSkDUskFBjwD6PMCYaXFrICzs1AxiQoCdoFbHFMXTdKTOCb
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192210_021120_8D7CE9BB 
X-CRM114-Status: UNSURE (   9.04  )
X-CRM114-Notice: Please train this message.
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

A flush with the primary plane disabled leaves its commit flag set.
When the plane is enabled again, an IRQ can consume its new register
cache before atomic_flush publishes the update.

Clear the pending flag at each vsync after handling OSD1, including
when the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..19412d0d7432 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
+	priv->viu.osd[0].commit = false;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
