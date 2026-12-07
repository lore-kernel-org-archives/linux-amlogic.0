Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F77606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EpyCSEVG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=e5cBCPhu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z+1NQd+i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h1RCTpGqvYvjgWO4gWG+yec2plfTBi9ZlkfP5zL7B5U=; b=EpyCSEVGtk73tjesJuYP2lSwJt
	0WEg4aSK8l8oV4JXDIofLCvYvLFRf/jVbJuI8rlA/tAiKjxIHHIZYmlQUplvrK4MFbWPd0xsdpTUR
	LKUICY7QJoVfJGZ2QTV5yro4cdH6khHDo6+rbqYsnIs8QOUqReYtRnmJocgpiG5tMm9ukpMEADFg1
	Bdrjmawnuxa0oi5nAmReroGi8nm+7jhc4pNDYf3Bk2OAwJofoSOA0/9J+vjkCUkconlvgOCE4mBUs
	uHYdlvsMp4m9yMJUb6TYSwdBgCCDI5OVNWQ4c1ziGVQOzfDIIwfjt2dcwt80AC46FbIY4a/RDbaqt
	8JxnOAsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabK2-00000006P9B-12fS;
	Mon, 07 Dec 2026 16:12:14 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJq-00000006Oht-014D
	for linux-amlogic@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:12:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=; b=e5cBCPhub+KduqZt0B2doU9IBm
	yY8N3Lb1y8RaSOT0P80hGMyZ4BSEofQorcSThRXDi1EZMGQi9p1Tij5CBj5dIHbOiHXSU7OetemVK
	WbN2CEVfDWtjHITYD32Qo6a5W/Vj1gcGdzJ1o1LEY/DJtle5YZhs5Quq+xRPOuz39nvwVZvEL8FqJ
	9+PBwAfO6sqlWxpEOZWPhoWg6K2Ohx8Vhyc5uWLetNMZj/Kgr66SZBctk5aR5A5Is6QKg2Bcpld9x
	KHsj4bhLiyyVCfXox4eWq/EJE9ujnasebGVFxrb0mJ5Sc70XAqCxnFlpiY51qIN5n4t3+1HcB3F5J
	pePovgOw==;
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJl-0000000Gafz-1JLB
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:12:00 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso39259595e9.0
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659915; x=1797264715; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
        b=Z+1NQd+ix1Cy3pjN9V4sBKNeYd+CZh6r7h7+bsal/kckBHw37xyyEuAXQtakeEvxWs
         tkqzTmAG1P1RE/bOZaVY1slaWMYKgAdHOnqOQopdTKxhrn6i25dItvwZfidQULnULuEe
         aoQTAbNWCxqr/uHiTty7FvDDTvabRl/S3YnpAyFO0BkCJbNRGsm/xEpv/JCAeoEhwMLt
         OjJtmq2ufGAzXNq0OwWjorIKI/SJ+3zkjrzyxhAq+yfEdB49qwbCpODjLggRpkg4/YBd
         3iv0OUb0Coe0kf8p0iD6a4Owh2+ZB4Ypjvbx2DB+WNKzDZV9QkAdjIQ8GYu50U2CTCAn
         5Caw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659915; x=1797264715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
        b=JfLHJFW4jRS5WGHsWbYd2t9ck9WmTL/io+UU9KcldvvBvqPW0DJFw9b1PLsrUQBjtu
         GPjK5G2Opqt+fu4+XoT//AKT255/qjGJCXdodfMKue9iWapo8IBUStF4o4GnzXVJ+AtL
         +8LFdCLHXHfL7+u7Ivg3tEV+pccTDl/KChtOzJqW19v43dOHEx8M12z394nieBbqU+9L
         jxfxTifi4rtsjV6AyYci4xl2xK+CTlXvz7pTXuiQDZk3vBfPBqpFwquRksje3JmSVJxr
         HoQJZBy3jxnurZU1Jjtvdwb1sxuRSo05SvWlSZCbNZEyg2e023wIlLRcX5cykJZwkRFg
         yA0Q==
X-Forwarded-Encrypted: i=1; AL+hErGZ4ngkEMdAMTdK4IQ0xlBW1mx8t8UFnpshsqIotJjXHFvrC57c/PB2tllJss4l5Abkh3bvZzd+qeTyfwR9@lists.infradead.org
X-Gm-Message-State: APuU4Z+PrbruO4He2vPlV1bg29LOKtN21HWv9Myu5XumDPGPyLAAPEoQ
	gG6lVx3oit6YXkIY9zd/xeffwFOPEQaO0UoGrbhe9BvlbNrz0EsLnMEjpcrXm3fzPGE=
X-Gm-Gg: AZFdTZf+GpaRgbRmtP118JV7I5WW7rkasbjwXL77fftx7evmkMXo81C587uS4GtIYg0
	1OkXgJu3/4IFd34ZaFLXMYaZh8ndICBBauqKbNWb9624mYBlAz4Ho3mmVK9hc4LADkDbA3QjvQP
	gqgrvkgYNliceGbB5h+2N4KV/8Q2B2udWreBCBr34QdvLDmNbaeqUC1ZewOfdsJoaCc1juXtriU
	ePB9TEpgrK9ZzQZYnbGOweI5WSZafp/BMsrXTF3sV8YoiEIto03QmEu7Q0Kl+qHRfCZzcGKZvaA
	CPNWMUS0hIq+u3caan8MuHSbVX6+XPr77sMy7WmuTO10rfFvualb4cWHAtBct8MMW6lt1Az3eTa
	4gsrpa8gM4P3r3JemelZnTd8v5AYWqYCy3k1yrsmKGSUh4IOVpVyeTncLy27a2CBSb5FTaWvwzm
	qUjomuMQ2wO0o1pRAEPlDQadBiit0QjzXpA71LrgbM1fuc14UCwaHqooj2ydmPnwFm+ZELZA4bs
	tgpUofhcWeftHjfg7wHElK8yQUQ4+Fa0J+/iUZsHCRTn8K8clQWFksxDnrwIIXvVPkhMKv8g1g7
	xqofHFLr+6jQRtaph8h5j2ArDy4hCn0yr4yHdIXtrY0xb9BO/wbG7aUeRw==
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr219818365e9.4.1796659914768;
        Mon, 07 Dec 2026 08:11:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:53 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:53 +0100
Subject: [PATCH v5 09/11] drm/meson: release canvas slots after stopping
 scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meson-g12a-osd2-v5-9-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=1407;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=3cnk9QgDuSF90lCJZftr/I0Mmpa23Uj4NdJfw8zpE4g=;
 b=ggHQGrX2txQPWfZ/n8VaGFQn83d+sPN0Xw9G3j+xVYNu90D2g9ohYDOEzxPkx9gGnXdNAFxCY
 u5QeTgauxtTDghkomH/if8UPSkl7zV2MUXQg0F8OEC2/QnT2rXJDBoR
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161157_266626_BF0C8B91 
X-CRM114-Status: UNSURE (   8.66  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

The vblank handler programs canvas descriptors while scanout is active.
Keep the slots reserved until shutdown has disabled the planes and
free_irq() has drained the handler.

Fixes: 66cae477c380 ("drm/meson: Use optional canvas provider")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 0f1552cd1875..8ca096d7c2b8 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -490,6 +490,11 @@ static void meson_drv_unbind(struct device *dev)
 	struct meson_drm *priv = dev_get_drvdata(dev);
 	struct drm_device *drm = priv->drm;
 
+	drm_dev_unregister(drm);
+	drm_kms_helper_poll_fini(drm);
+	drm_atomic_helper_shutdown(drm);
+	free_irq(priv->vsync_irq, drm);
+
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
@@ -497,10 +502,6 @@ static void meson_drv_unbind(struct device *dev)
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
 	}
 
-	drm_dev_unregister(drm);
-	drm_kms_helper_poll_fini(drm);
-	drm_atomic_helper_shutdown(drm);
-	free_irq(priv->vsync_irq, drm);
 	drm_dev_put(drm);
 
 	meson_encoder_dsi_remove(priv);

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
