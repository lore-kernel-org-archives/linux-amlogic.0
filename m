Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DC2606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 09:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dVfc4jQs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ay0hkHJn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WwCidZTlqLC0039cOochYk/LCUoGtecZOtwvcNrgjHc=; b=dVfc4jQso8F90u2Pdneg3WwFlq
	Eds2rarPx0EJP2ckpUA4M0OhXtfUPdZmV10qNFoKvrbkfkN/BB6BGBgX0S+cEyuTsKHk4jENqcBGV
	O7q0YK2lRvElRawyIwmKzx/jhmFF22teID5zNCNJ5PvgWsGGK77y0RK4sBEwfShr9I/byaTYMpuGK
	muHtRkNbvzLkjeZK3OhY8PdcgMcTb364YQFYa67ZfK18aBFU5HvRTtgLrxJEQgsBaABJl9gxBf5pb
	3Zcn6/05lib5vNkqErD4BV3PFtVA689DUxmIiDy5nBZEUjnb0CfvJP4mNm0voyu4wajW/Yt/KIih7
	l60p4reg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe84m-0000000GGm4-3i9G;
	Thu, 17 Dec 2026 09:47:04 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe84h-0000000GGkw-28tg
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 09:47:03 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so4527085e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 01:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797500817; x=1798105617; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9CLopqc41s52gluqAbhQk2Gqm6YUBbWz6Jl2MPj9Ca4=;
        b=Ay0hkHJnfAlX8tfbx5xpWSPMizbvKr2CR8Sx95+jXlx6WFrx1GhjcjQXkmp834eX1b
         jGY70ujXryynIZs/22UzQuJQEG/1Q4IfYPtShpVzsTIf1rCZ861zuWdN9uFTUdDET95X
         0IIDrdxpfGuWQBKs4tdzNYy284uLfC95pfbI3fukU3C9jNdaA+YZ0bHR9yC7rQKcMaV2
         ui4SZH0+Vl+8+Je8XE2xxzfjyZMs9dnbm5EHyXZlCbhslQPjW4GiXRP8Fl/WZtH3B8ck
         X9mj22YqUdKI9JehH3bititvkvmfFBz4SQEXv6PX2xEHxwfYTOuQlv739tnO0rWwGsNW
         Uc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500817; x=1798105617;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9CLopqc41s52gluqAbhQk2Gqm6YUBbWz6Jl2MPj9Ca4=;
        b=zEFtmPVK03Me8lSM4ZDO8jCZWKVMIaWS+SPq6zxypUUTpwhMNx2QcDo0s9SrFSyhU5
         4r7FZafETUekudSLd5pieUEMmULwK0MkGAGQUes9NoiRJMaSIiPpkpJ2vwICwwjpO4iB
         IFHRwKSdZwXliVt/+NGBYuXvNSvgLlkYAlAyAA5qyWoER8d6uxP1/p+Lp6YnF7FnAN9A
         PndeeeGpLMflQdyYBz8uTzn7DSg0zEq4ILHZWrC2Be8CAi+Lhd/c/8I3V7L9ZePwioSl
         6X/71XuUUCgeeIZFRVSC4KhIxmNQNbX6REQYZGSFw7Op8/eCRy3sxnMKQq3NgTsIPFFX
         PvWg==
X-Forwarded-Encrypted: i=1; AL+hErH5Ys24czWt2zXsm6MsG8LLlFWY+8qYUIpKgybik5clCfqIPSQgunDlf20ZhiZ9RwZRnDZVPN11Dv1EmVek@lists.infradead.org
X-Gm-Message-State: AB4q+uGvUFfMsUwvi9I1AMQYxTA+aQf4DtFjJItMXSq5AYHHMRBkRR7d
	hT0F1UKIg0jFATo85LBNghENodRpRl7vARiKuO5ijdPcA9KzFtYHb6ZydlfatMJZBBw=
X-Gm-Gg: AZFdTZfI5cqGluc+pWQR5l/kddSckZwXEEhLGTiTQI/BEUrlp8Rl0xUI4IzO8WjDNy4
	8aospuwl+Xonj1NH2i2Eyb/NNovGNgANYZFOQl7JuyvWlDXokQQKL0KQ/SuwcT6Vj+CuV98M0Hl
	mfZTY0fZ3ry8aGERPqfmtzTjk2G0XZ1xMZwPTaLFh/74Gy8uD1NqfG9sY8E+RZTIJr0lkkc7eDM
	A70Wx2pXI0MnEMzq4okbCNuNfCeedNL9FD3RAknvjo1ey7DNlQ/JpM3zLuAR96aJRBAsYnBF5Qq
	GkWP33CBbtyCteY3RA0qBXWeQ5ym3QEopfkKAU109RkkWp5sGzUyH8qzlUfeglctPIDUy+dh02I
	3gmSsoVCDlBH/QbNwcfcfiGMxGSJrOKIyEwIcwQ3NJwuyn1S/HcpPxnmEggFv6XaNC1cKOeiaS4
	+OFpZj/W+70MEA7FM1iCZxqodO2Prpl4+Ag11wDwQ37IsiyBt7hqoCXHlrjmCYFfARY/P5yJvaP
	dvsZ6dSrxRn8OHAKtH/dgJHzq/L8Dcy0zbUucU7Vb6dCyHws/g7FbtkzgyBJtxE6GOEfpesJaJR
	ylLTr7th2SGvYd2LYtMxTMdRd6QjFhR1tHQvGGG+PGYKVDM=
X-Received: by 2002:a05:600c:4b89:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bd9901943amr37252755e9.14.1797500817498;
        Thu, 17 Dec 2026 01:46:57 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm10971251f8f.20.2026.12.17.01.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:46:57 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 10:46:48 +0100
Subject: [PATCH] ASoC: meson: audin-fifo: use regmap on trigger to prevent
 sleeping
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-audin-use-regmap-v1-1-42ea7493f57a@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAIevI2sC/yXMwQqDMAyA4VeRnA3YwubwVcRD1kSXwao0VgbFd
 1+3Hb/D/xcwSSoGQ1MgyaGma6xwbQPhQXERVK4G3/mr865HyqwRswkmWV60ITu+EQfq50sHNdu
 SzPr+Lcfpb8v3p4T9+4Hz/AAZanfDdAAAAA==
X-Change-ID: 20261217-audin-use-regmap-d1d8adca7f50
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3213; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=weG3uvRfqSLBqP2vwfCN+gVsMJdKaS4pm2ZJ+VsJVDU=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK67v5Hgddu8PO+1i1d//BK7EPjnjVbmy77af88n6Cc
 EBV2slHHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZiI4RtGhtbZ7hvPPbhRxhSz
 iWtj+I9fF75p9p4LZ3Ex0XvIluSzw42RYZ7Iy998T17f9W9MldML7BB/XF7lkptvaGN0bN7MnJA
 EXgA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014659_580905_364B2392 
X-CRM114-Status: GOOD (  12.85  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dai_links in the gx-card are atomic which means that the DAI trigger
callback is called with the spinlock held. This means that usage of
potentially sleeping functions (e.g. mutexes) is not allowed here.

Unfortunately 'snd_soc_component_update_bits' takes the component's
io_mutex on entry. Replace it with 'regmap_update_bits'.

This is conceptually identical to the patch that has recently been
merged for AIU FIFOs [1].

[1]: https://lore.kernel.org/all/20261113-aiu-fifo-fix-sleep-on-spinlock-v2-1-f72015c933bf@baylibre.com/

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
This is a quick fixup after [1] has been merged. It is basically identical
to another fix that has recently been merged for AIU FIFOs [2].

Based on broonie/for-7.5, where [1] has been applied.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/
[2] https://lore.kernel.org/all/20261113-aiu-fifo-fix-sleep-on-spinlock-v2-1-f72015c933bf@baylibre.com/
---
 sound/soc/meson/audin-fifo.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/sound/soc/meson/audin-fifo.c b/sound/soc/meson/audin-fifo.c
index 5b254c90c710..0b02fe068c46 100644
--- a/sound/soc/meson/audin-fifo.c
+++ b/sound/soc/meson/audin-fifo.c
@@ -96,14 +96,23 @@ static int audin_fifo_dai_trigger(struct snd_pcm_substream *substream, int cmd,
 {
 	struct audin_fifo_dai_data *data = snd_soc_dai_dma_data_get_capture(dai);
 	struct snd_soc_component *component = dai->component;
+	int ret;
 
 	switch (cmd) {
 	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
-		snd_soc_component_update_bits(component, dai->driver->base + AUDIN_FIFO_CTRL,
-					      AUDIN_FIFO_CTRL_EN,
-					      AUDIN_FIFO_CTRL_EN);
+		/*
+		 * Trigger runs in atomic context: use regmap directly since
+		 * snd_soc_component_update_bits() takes the component io_mutex.
+		 */
+		ret = regmap_update_bits(component->regmap,
+					 dai->driver->base + AUDIN_FIFO_CTRL,
+					 AUDIN_FIFO_CTRL_EN, AUDIN_FIFO_CTRL_EN);
+		if (ret < 0)
+			return snd_soc_ret(component->dev, ret,
+					   "Failed to enable FIFO on trigger\n");
+
 		WRITE_ONCE(data->running, true);
 		hrtimer_start(&data->polling_timer,
 			      audin_fifo_bytes_to_ns(data, data->period_bytes),
@@ -119,8 +128,12 @@ static int audin_fifo_dai_trigger(struct snd_pcm_substream *substream, int cmd,
 		 * properly stopped in sync_stop() and shutdown() callbacks.
 		 */
 		hrtimer_try_to_cancel(&data->polling_timer);
-		snd_soc_component_update_bits(component, dai->driver->base + AUDIN_FIFO_CTRL,
-					      AUDIN_FIFO_CTRL_EN, 0);
+		ret = regmap_update_bits(component->regmap,
+					 dai->driver->base + AUDIN_FIFO_CTRL,
+					 AUDIN_FIFO_CTRL_EN, 0);
+		if (ret < 0)
+			return snd_soc_ret(component->dev, ret,
+					   "Failed to disable FIFO on trigger\n");
 		break;
 	default:
 		return -EINVAL;

---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-use-regmap-d1d8adca7f50

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
