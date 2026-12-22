Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B16606A69F
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+GngQ5A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ecF/VKAJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tlFqD9BLp5rK+E+gXCd1ATLNtJgyI25zLVzbnV4amug=; b=o+GngQ5AdFKbQ4UGMB1s8Sk7dq
	cYfSqu2Zi0htm8a10goiVgTJ9i5zhaxcY5E1YuRlnWnZMCxhhLGXr5SocHCZ+xpJpFIwTuvq0cghl
	tvlSyEQAHbYwLNd/4NEKkTmb0VWqp4oIQhzCgUvMY8sb1dHcHECQkiwX0zTe+sGRVWFjNdGHDYM8y
	2sWBfZkKlZdT8E/t1H1wtVPF34bbzfdrmBuyQD0w+Bz3El5UCgxs+ueLxU1Wtn4G9OQejBqmTltQn
	BSg7FsQmuzbrZWFj2b9eSL1re1yBqOxbMiopeaqkit1N7wzynyuiCOBm3Vapcr8D3Zpge3Dd54dcl
	TGCN6heg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68C-0000000BQYY-3IJe;
	Tue, 22 Dec 2026 20:06:44 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg688-0000000BQUb-2d6W
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:43 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so889374f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 12:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797969999; x=1798574799; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
        b=ecF/VKAJQ3pV2DCpThigPopv2A2YZF91TywElBnj3WdBa8vrjFqJsemKEJq7mqr2O8
         dyer8gnUbJV71kfZB6TU809YcPsSo8ibXglXEG+ggl95Yf2PATG8OIooqgn6lpamsyb0
         KG6qEMf2f91jTQbFRbCU4V83+ns5nPIqEtPL/y8YCXD454gLyvpuxcHu4alxk1t849de
         xWIpcMrWKwMPMGe3IbIwFUxrJIz+Kmosop4GNbjWnjvs3LA00FnRpG4auUQHYal9PR9S
         phJ7JA3nnUGTwZvGggHEvgU/l/rLHuqQoy3TYZstfimhaSTsCYCIczzOEbHgb42KT4sg
         PLfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969999; x=1798574799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
        b=f0r98wBvBRln70z2LDvfm/atVrl9VfQgma4cEPGi12o8Odn1ZFuEdI36VhO7fhyrtf
         qZwjPmYCnRX223V0JKwWTrOLdy2KO3/fuODrz2YOPktmzSRb6Jp26S1stU3Ji0ecfPLq
         KFIlarYhzWjkcbenIgMire0aGnUolzN2T22DRJ38c1oOwNA8KBWIvv0hEPgYQksRn56f
         dLu+/UmrVptdKdRz04x2yyKDtkjHXNFeOgMKGq6AgTnyqp61y4059lxZGEftg48N6UcT
         xpJZyls/n7GRf5DtD5/zqhU4MW7kKGvn8cQ4NC0QfzvfaxRvxTdiwNPsyNyuS/2s0gkh
         HQ4Q==
X-Forwarded-Encrypted: i=1; AL+hErEEe2POwXjYPE2Z/mutZ4tQmYPmEt4r8Xr3NRZ9bh6QKWN0msENNsms/PASS3VX8swwPw1vZ9OBY+PPRhVW@lists.infradead.org
X-Gm-Message-State: AB4q+uHg+m1azn2ur6R1gz0vQ0NsE9ypMfg6bGkTSXUwoYXpykooEmRg
	ztVv8Iby3OCSW/arms7IDp1drOeIorrnYzJIVEZefq1GuMOGSfBNCGmVoigDFsAttIBN2ZWYxNQ
	HoqRL
X-Gm-Gg: AZFdTZfl7LKA79C7wphqXhfFdVSuodl27aeUo4FJq2VV0Z6+kTmCAkJKtGTal53My7O
	bHUdF7jOGcNmTSgDttrVyTWWstYWFAJZ/+g/jden43G1Z/rgmheO5TEzrv58HqLyh+UAEpVzdTJ
	rxH3H6/D5hkE0h3rhBba9m9FzjGeAMqtwq/HSndbcPPvikCl7njoW/dvEXaGzBH2CfwTPXrHLg1
	LFlJnm9/ouEhoaI9hZsr+1lw2G1hfCA2n9u2aKBXpFQGx0fX2BUB/JVaCnbRCwTmqh3FV8bHC4X
	Z5ww2YgcHyMpJdhDQyQBVziE/tS+eXVgd4Zysw0sJp++uYJvwseSUVmveebSMGHgBglVT84QDx+
	NmSXt9YyL0/tg+5YzYeaG2wa1wvBydXBZyaP2y0zgsdulXV7BLuFJLj8JfcQpd3rur/8rVkPbJP
	X4T2paMCHX6ue7JagSNJ9FaKhgBCYnMcUCzzJApW6UEb5PAzLhx4oqq+hMMkTL0lVXz7l5FzRyv
	25q5DhGD8jbbz6uFhcSI1PaylpJTEp2qeiSY2MWtAuhbNm+vb5m4bK6Y8ZMRi5OoFny6TTw23XY
	XJez4pBqC//DBlnjky41oPdRud3DUH69CtvN7bhBy6n+xkVWnlObbHhAwD13Zlah3vqTNZ7J
X-Received: by 2002:a05:6000:454f:b0:4f1:3c7a:5a0b with SMTP id ffacd0b85a97d-4f13c7a5b4bmr1658635f8f.41.1797969998768;
        Tue, 22 Dec 2026 12:06:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:38 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:45 +0100
Subject: [PATCH 1/8] drm/meson: only unbind components after a successful
 bind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-meson-flip-fixes-v1-1-888a015f0f3c@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=1938;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=4Sc04oI+GNC989CGilIoVpA/vSz2cex1q1pz/omoXq0=;
 b=l6BY2M+GuMXLco+lb27j+36/UqBUhZn3KxsK3Hj/raeFuontjt9NCVxN21w4heWPZWwt5doPv
 HviBpHBSwDyCTLDoAvFeKndfqW+pAoYSr+6d2X+13O4qdmNj8WFrmoJ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120640_715795_5BAB726C 
X-CRM114-Status: GOOD (  12.07  )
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

A failure before component_bind_all() leads to a WARN_ON() in
component_unbind(). If allocating priv fails, the encoder cleanup
code dereferences NULL before we even get there.

Return early in that case and only unbind components we bound.

Fixes: 6a044642988b ("drm/meson: fix unbind path if HDMI fails to bind")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index d6742e857644..ed6e45d02231 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -278,6 +278,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	const struct meson_drm_match_data *match;
 	struct meson_drm *priv;
 	struct drm_device *drm;
+	bool components_bound = false;
 	struct resource *res;
 	void __iomem *regs;
 	int ret, i;
@@ -298,8 +299,8 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv) {
-		ret = -ENOMEM;
-		goto free_drm;
+		drm_dev_put(drm);
+		return -ENOMEM;
 	}
 	drm->dev_private = priv;
 	priv->drm = drm;
@@ -411,10 +412,9 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 		ret = component_bind_all(dev, drm);
 		if (ret) {
 			dev_err(drm->dev, "Couldn't bind all components\n");
-			/* Do not try to unbind */
-			has_components = false;
 			goto exit_afbcd;
 		}
+		components_bound = true;
 	}
 
 	ret = meson_encoder_hdmi_probe(priv);
@@ -487,7 +487,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	meson_encoder_hdmi_remove(priv);
 	meson_encoder_cvbs_remove(priv);
 
-	if (has_components)
+	if (components_bound)
 		component_unbind_all(dev, drm);
 
 	return ret;

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
