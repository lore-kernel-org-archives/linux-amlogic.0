Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6643A606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ucusi6DW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WwD6tH8h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JFsDPdkIyfFylE/B/j6rodeJ1mEXpnHN2E037/Msnqw=; b=Ucusi6DWDAwOnCugfHiAKAPL6J
	kDqVVJAOJm6k/rMvoorOHc8BOJXFnkrwRuugRP8OOFp/uPDknd8c1cj/k0VhDFIgYt+Cimf4Up00e
	PdIj2f9oNSkQGZ+P+b0x6LpQ9Cw0VY+s26hGmY58sum3Sk0T6yscA75hT3/CX6Xty9adefhUXndMZ
	z3sNYUMu0PfizSiU589I7SNb9gn7JCvSCxRmqnLR9Oy7LmZT6SawAg9PUf9DYnV517EMY0lZxzMkf
	YURVXJBwhqTxUzZrqN2Km4OWmD+P4avjrIPwt7eNoD4PycyDOhDjrf2RZahH/+52QBh24O4u7EAUf
	3H0Y+xNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68V-0000000BQm1-0QUw;
	Tue, 22 Dec 2026 20:07:03 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68A-0000000BQVZ-3rcn
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:44 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso820024f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 12:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970001; x=1798574801; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
        b=WwD6tH8htADsWva122Zz4Fcr958PKH1eN0T+pTrF6jmwRhc9BdhNcM8YNTazKWOFtG
         Lv0JGehIBcbI0Ax11HLhsSds5kODjGFXLB9q1U/RHpi1ilWITGZCUfxIQfsMgGLJ8v4m
         89JLhuW+clNqcFYcUKiuZUqnG1WjpO6x+7aYL6kxQZYXKFpVnXoSKvc5+58G1pxVpJLW
         pyLtEE/nvb2EK3fcbhAIUSKinDrlc5fMjtng2CJzFMPBq/d3q9Xs3UJogFEPTm0poblf
         CMiobYpIEXtPe29plM/i98cquoCJcfO2NFVd5sjwCpzE3oKfqDQj93prfcKMTMoesXv0
         o+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970001; x=1798574801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
        b=EUahVdGW/lDxIchZQReSefWp6bCO9IAg76Mni3X8Jg4o0v2yYWDmCYrPAHCzkHrndz
         EgNmDcwLMaVP1zRtg5QZU6YyU0ANl2hZjuLT8xg0lr6Dj5BlRYDOy81s3ZJNfIcddjw8
         OENlR7ZOBoJe6chwbCMRkJWwgxgFTDQqGpk+ihL2tQ7WpYYZKZBXdtfYxziF/kb+v8ZP
         hWrahuUtPJOUOrW3E5eEnfmJRaBSy07/pe8McH7vp+WPjrlfieIDONMos45vHzkc/2HM
         bXU5DJGd/kRAg6kUGW3YrKcQKhn+Wn/SvuH0+5OpnkIswJLHz1W8wfgvEypZL6TFuY+B
         n3gw==
X-Forwarded-Encrypted: i=1; AL+hErG4bOet+/N9ALvT1Y+oOLYwNHVWiLcng8OO3mvtd9GBaX+nofPGA/N8/zGpK7poDIhanECa/r3XY7wAtPGo@lists.infradead.org
X-Gm-Message-State: AB4q+uGEiInzmdtx+qvzsjBvoewOEMAO5ixrHC3X3Jc7TEws0+bHSGi1
	gWPxo5z5YDQRYPbZc5WHbJtx5GTZtvc0p9n38SKy5jqxQdVI6Ey0MLi3rVvaSB9ovfA=
X-Gm-Gg: AZFdTZdo7Hc1m0kX3+fGb/QcwxGNLgVp6Jv0lr2RMH+arqSpByJeAVaOASN4FeFrji8
	rQREOy9Us2tucjR6+EKhWWV/yoL2oU/VbEFq28w8JWH1GllLPhDhs7eQBdu8iPrA5E/8Zq2K+39
	mXqAPW5a0zuD8oJy5DaQDBWGJM15PYzzTsiuzgjAs/e0CMbkWrGRZfutgZASL/hmsL0mcwkOnP2
	zik+SzdNMGAyOPK7rrN8Z0sx0OCPC4EgAqAh5jQuLRAUHvJFi0CHIQzZxxXYVSwgYMvxr1xPiOG
	qaTg2cso1T0ekhfgS8+mLqYIcqgbBkUI71O2KHhz0/ZUoaypr78OyMmny+oXdS982Szu1trVUX4
	EKGJgnfw5WjP3Yd4co9e/EZPz8/qFBAUuIlkIgsGWfbw44D709nJbZ1+0bmfGmH85GByhv9dWtR
	1JXmqsR3xOwJdfXH8fGMsYJwcHZ5tKlno3XYYO6RNfHaCNsRIDvjBItgPX86+uzw9hfvXJTzb8u
	/kyjXUR4wSB8fhuz7AxnBvGQQ4njaz5czolHfmTgAw2JBO/DtLeJih7a3dSi81H+rD6f5m/30vJ
	7xRIRTQ+cP37n0m9eXyTzM0s8YvFRoe5X9tek5JTkUnt2DaMJNB+HzuRrJeDcHro3MBWPNbV4Q=
	=
X-Received: by 2002:a05:6000:2f86:b0:4ef:df65:edcd with SMTP id ffacd0b85a97d-4f00def0ed3mr5912325f8f.38.1797970000879;
        Tue, 22 Dec 2026 12:06:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:40 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:47 +0100
Subject: [PATCH 3/8] drm/meson: move the G12A RDMA reset to
 meson_rdma_setup()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-meson-flip-fixes-v1-3-888a015f0f3c@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=1557;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=RA1k4RRaUdBDs44UvkHhXYpT4Xw/z+SZqOSvEXb7QU8=;
 b=GHO0KUBndKGjy+bf2AzXvfsX+/Vc4C4cdlaijxujzYrh9g04HbJ68ZGirLcbMeT65rvO8wKHE
 c96vewFmkGbAstFcdZNjL0lEaWGS5GCdsiVXKX491yeqAYtAyaodSoT
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120642_983797_AA8CCF7A 
X-CRM114-Status: UNSURE (   9.09  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An RDMA replay can outlive the vsync IRQ. To stop it on a modeset,
we need to reset and configure the controller without allocating
the table again.

Read back RDMA_CTRL before restoring the configuration.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_rdma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/meson_rdma.c
index 130382178c63..02ab3011c568 100644
--- a/drivers/gpu/drm/meson/meson_rdma.c
+++ b/drivers/gpu/drm/meson/meson_rdma.c
@@ -35,13 +35,6 @@ int meson_rdma_init(struct meson_drm *priv)
 
 	priv->rdma.offset = 0;
 
-	writel_relaxed(RDMA_CTRL_SW_RESET,
-		       priv->io_base + _REG(RDMA_CTRL));
-	writel_relaxed(RDMA_DEFAULT_CONFIG |
-		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
-		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
-		       priv->io_base + _REG(RDMA_CTRL));
-
 	return 0;
 }
 
@@ -61,6 +54,13 @@ void meson_rdma_free(struct meson_drm *priv)
 
 void meson_rdma_setup(struct meson_drm *priv)
 {
+	writel(RDMA_CTRL_SW_RESET, priv->io_base + _REG(RDMA_CTRL));
+	readl(priv->io_base + _REG(RDMA_CTRL));
+	writel_relaxed(RDMA_DEFAULT_CONFIG |
+		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
+		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
+		       priv->io_base + _REG(RDMA_CTRL));
+
 	/* Channel 1: Write Flag, No Address Increment */
 	writel_bits_relaxed(RDMA_ACCESS_RW_FLAG_CHAN1 |
 			    RDMA_ACCESS_ADDR_INC_CHAN1,

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
