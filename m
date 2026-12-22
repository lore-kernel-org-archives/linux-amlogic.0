Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44EB606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ysqm21EN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jdNf28zT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TTxoQCRpChEwUT7drg/qtIj/Lj0YvkSdHwrOV9++pjU=; b=ysqm21ENf7cLC53xvW4MDn67QP
	7suud7o1KcSZaBMlMz5e8yKnqk0WjqTjMBZp4BAOJOHPtOheglc1IVPVFw210gSEu64hpR+6/BLfI
	ObN8e07Rg/GOpMmaagKgEwgTn3mHETo23TgLOf44rW0naxMqQBuRvRY6s+EJwsxXxkjo505dk31KY
	XIyBMB+8DMBYlEKgLdbgY0u3w82DkTC+UI1gnFjqC+LdNHwwuIiXvIsz4/wTT9QnM+x1NNcRDrYZG
	kHFV5+Wr7edxVoRiwe3gruBO1pt96nNCvMJ/Dealuy7z1e69k0G46A0Gto5ngnfp4RgBqOty9wX5H
	Mtw1Ygrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68r-0000000BR2a-0Ppt;
	Tue, 22 Dec 2026 20:07:25 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68D-0000000BQYH-3TnW
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:47 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so743575f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 12:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970004; x=1798574804; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
        b=jdNf28zTXsxl6TNyhCmAuyGLUarIiqiXF5GDb6sV6XZPcwbIlHNdl8sDdA0HnheT8P
         hNMoChFpjcB1elSdipsKsG3pAbqSKJFGoL3l5v6bdul4IUgPHEyHbmlOMTfCiUb94Cai
         WnwluZToAKN80imxKPvtitWy/mD8HG9Csd5PSB8zYn6z8oXfN4AXGSQZW9vR8I4OUv8S
         bcuPxB38lMSCZvrO94OoYLQJ4iNEDu6hvhmw5uuvYDPbou51Kw62fLlAHsRPq4QXoyLh
         eAhfy4LZg8fytn9tuC/hgr0rza+HYPnZEp1K3M3MRBIwAtAXFzG7Y/AOsO1J+MYvpTNu
         hnkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970004; x=1798574804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
        b=gkYRj2DKSPUSGZVA8iy95qAQk0xEPbMoeyxI8nQjYwramLCeYPb4U/BA1syf0mtWQK
         nPm96Pvj5LVRZl4sWyVGSsE4toylfYjX2I3QMeBTEIPaBqly14+KQ4+Smm7aAwyGDd8v
         0PEZMi58XejgCjJXu3aI5+x+P3s3z/GWJebv06MjFdHM/eQZNzk276cZHgDFGSZ9HC/J
         v+IISPdkuCTWZZSKOAKDzpLI2V4jCBgDJ92pyP1/4jrN6C3tGPeXoPH+sSxPxL1CC2Eq
         lZhz3i6b2I7z408sX4H81C9+75EDZ8JSP1LBcAVKYZZ80wSA2W4nfe6XfvgUU3iW1qCt
         ETFg==
X-Forwarded-Encrypted: i=1; AL+hErH/IVjdv6ivV04vFlCswMZlsZhr5en/X+qq5gVG1yaejETe4h3siGyDfqccpNjTq/FL6nJ5rarswzzfXvfg@lists.infradead.org
X-Gm-Message-State: AB4q+uHe35V9T9gBhZKeI3Q783VezhBINFyLb5al0EKQYBCUFK2TZQF0
	grdijJPbeMY/1dzB7ni7VS8qBRDQXeFf+/xBol7guW5K/wcMfyGywEGQPZxFeDzZADs=
X-Gm-Gg: AZFdTZdDWxD5Mu74Ms13T5qOWVrX/77jPTpPvYbCi1eA1fnpGcfMMGUHIdCzwU2zChX
	SD32LUbrVlf5syPH0xIkCwAySLqv9gIn9kShYhDvfmTsjJIlBRWGWUSfBw+/By6NMwrfqtruhDw
	6CdrXjB+WNbBbGfy/9noQON4i9fCl2dCVrN84IQb1zkogoKFdZ3YNm7gIOnoGga/vUd6A/1y1Ao
	hev0MF01/aA4JZGwPaKvdVwkORFDFjY+Tu9bFYrg+ByZRbX7XWJmUSimhvAD4S+yCbtD9olV2Wy
	85oVwsCLJqHpIZNJTLb/A8B5hSrIq9H7zcwJFm6Uj0dTPng+vL42//g/aDFeiubjYeNO6boUrfo
	8WZLki3j4JxkFgwWPjXqx8Uvbr5GwbzSt4M3Wvuhow6Nhbkw4wbJTcwDze+Uuc5dhJmJiy8fIFg
	LO2OacCb9o0YWbvVJ5JEO3ykQveyepjSYB5op8MG+coNeHHUT7U2GPtmiGU21XXRpRX6wDg15IT
	0FUjDs4Qb5eDq1AEOxGE9NfXtUk11bsHqQ68PPy4hNSIA00bz94yUl94sAc/fTU44ST9bAkqB5p
	8LNnBLir/xXB9HqlSagS2zc/or2Eg/BWjLZ6wPQgAkthvMEqmTuxFnNF9ByB4ZWLsmMjAvPPdA=
	=
X-Received: by 2002:a05:6000:45ca:b0:4ef:d1ec:db47 with SMTP id ffacd0b85a97d-4effbcbfc25mr4477939f8f.13.1797970003894;
        Tue, 22 Dec 2026 12:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:43 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:50 +0100
Subject: [PATCH 6/8] drm/meson: serialize component unbind with shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-meson-flip-fixes-v1-6-888a015f0f3c@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=2479;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=QvEqtY3Sn+7CHwtzWSvGMCf706bmPZSKOGzUgKajNNc=;
 b=8WuB0sUawEffRu8Nlaj4CWBGv+jRrCxSbWK3UKEk9VTLW29DIpbHo3sY/4qtlI2qkRtRHXrxW
 grxwb6PQVX8DhcYIydi8rtA26RKfsv+nXzm2vtbs2C+nK4znvZRXLjz
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120646_014778_6899D7E3 
X-CRM114-Status: GOOD (  10.81  )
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

Platform shutdown can read drvdata just before component unbind
drops the DRM device and releases priv. The modeset locks in
drm_atomic_helper_shutdown() cannot protect the earlier lookup.

Hold the same mutex across the lookup and shutdown, and clear
drvdata under that mutex before unbind drops the DRM device.
Set drvdata only after drm_dev_register() succeeds.

Fixes: fa0c16caf3d7 ("drm: meson_drv add shutdown function")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 910dc3b5be46..dbf5c75b5168 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -461,12 +461,11 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 
 	drm_kms_helper_poll_init(drm);
 
-	platform_set_drvdata(pdev, priv);
-
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto uninstall_irq;
 
+	platform_set_drvdata(pdev, priv);
 	drm_client_setup(drm, NULL);
 
 	return 0;
@@ -505,15 +504,21 @@ static int meson_drv_bind(struct device *dev)
 	return meson_drv_bind_master(dev, true);
 }
 
+/* Serialize shutdown with component unbind until drvdata is cleared. */
+static DEFINE_MUTEX(meson_shutdown_lock);
+
 static void meson_drv_unbind(struct device *dev)
 {
 	struct meson_drm *priv = dev_get_drvdata(dev);
 	struct drm_device *drm = priv->drm;
 
+	mutex_lock(&meson_shutdown_lock);
 	drm_dev_unregister(drm);
 	drm_kms_helper_poll_fini(drm);
 	drm_atomic_helper_shutdown(drm);
 	free_irq(priv->vsync_irq, drm);
+	dev_set_drvdata(dev, NULL);
+	mutex_unlock(&meson_shutdown_lock);
 
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
@@ -570,13 +575,15 @@ static int __maybe_unused meson_drv_pm_resume(struct device *dev)
 
 static void meson_drv_shutdown(struct platform_device *pdev)
 {
-	struct meson_drm *priv = dev_get_drvdata(&pdev->dev);
-
-	if (!priv)
-		return;
+	struct meson_drm *priv;
 
-	drm_kms_helper_poll_fini(priv->drm);
-	drm_atomic_helper_shutdown(priv->drm);
+	mutex_lock(&meson_shutdown_lock);
+	priv = platform_get_drvdata(pdev);
+	if (priv) {
+		drm_kms_helper_poll_fini(priv->drm);
+		drm_atomic_helper_shutdown(priv->drm);
+	}
+	mutex_unlock(&meson_shutdown_lock);
 }
 
 /*

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
